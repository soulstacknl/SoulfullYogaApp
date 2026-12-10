-- Negative strips: a customer with a strippenkaart who has 0 strips still pays one strip for a
-- lesson (attendance confirmed) or a late cancellation, so the balance goes below zero (−1, −2…).
-- A new card is added on top, so it pays off the minus first (admin_activate_card adds p_size).
-- Customers without a card (strippen null) are unchanged: their lesson stays 'open'.
-- Lessons already marked 'open' (with 0 strips, before this change) stay as they are.

alter table public.profiles drop constraint if exists profiles_strippen_check;
alter table public.roster_entries drop constraint if exists roster_entries_strips_check;

-- Late cancellation: one strip for everyone with a card, also at 0.
create or replace function public.charge_late_cancel() returns trigger
language plpgsql security definer set search_path = public as $$
declare
  starts timestamptz;
begin
  if new.cancelled_by <> 'klant' then return new; end if;
  -- Already cancelled: the insert will be skipped or fail, so charge nothing.
  if exists (select 1 from public.cancellations c
             where c.session_id = new.session_id and c.date = new.date and c.user_id = new.user_id) then
    return new;
  end if;
  select (new.date + s.start_time) at time zone 'Europe/Amsterdam' into starts
  from public.sessions s where s.id = new.session_id;
  new.late := now() > starts - interval '24 hours';
  if new.late then
    update public.profiles set strippen = strippen - 1 where id = new.user_id and strippen is not null;
    new.charged := found;
  end if;
  return new;
end;
$$;

-- Attendance: the app decides per person ('strip' for everyone with a card); no floor at 0.
create or replace function public.confirm_attendance(p_session text, p_date date, p_records jsonb) returns void
language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin() then raise exception 'Alleen de beheerder kan presentie bevestigen'; end if;
  insert into public.confirmations (session_id, date, confirmed_by) values (p_session, p_date, auth.uid());
  insert into public.attendance_records (session_id, date, attendee_id, user_id, name, uses_app, walk_in, planned, present, charge)
  select p_session, p_date, r.attendee_id, r.user_id, r.name, r.uses_app, coalesce(r.walk_in, false), r.planned, r.present, r.charge
  from jsonb_to_recordset(p_records) as r(attendee_id text, user_id uuid, name text, uses_app boolean, walk_in boolean, planned boolean, present boolean, charge text);
  update public.profiles p set strippen = coalesce(p.strippen, 0) - 1
  from public.attendance_records a
  where a.session_id = p_session and a.date = p_date and a.charge = 'strip' and a.user_id = p.id;
  update public.roster_entries e set strips = e.strips - 1
  from public.attendance_records a
  where a.session_id = p_session and a.date = p_date and a.charge = 'strip' and not a.uses_app and a.attendee_id = e.id::text;
end;
$$;

-- Admin correction: adding strips to a negative balance must not jump to 0 first.
create or replace function public.admin_adjust_strips(p_id uuid, p_delta integer) returns integer
language plpgsql security definer set search_path = public as $$
declare
  before integer;
  result integer;
begin
  if not public.is_admin() then raise exception 'Alleen de beheerder kan strippen aanpassen'; end if;
  select coalesce(strippen, 0) into before from public.profiles where id = p_id;
  update public.profiles set strippen = coalesce(strippen, 0) + p_delta,
    strips_valid_until = case when p_delta > 0
      then greatest(coalesce(strips_valid_until, public.card_valid_until()), public.card_valid_until())
      else strips_valid_until end
  where id = p_id returning strippen into result;
  if result is not null and result <> before then
    insert into public.strip_events (user_id, card, kind, delta, balance) values (p_id, 'groep', 'aanpassing', result - before, result);
  end if;
  return result;
end;
$$;
