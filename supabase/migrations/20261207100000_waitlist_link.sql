-- The "plek vrij" notification opens that lesson in the Rooster (/?sessie=…&datum=…), so the
-- customer sees at once which lesson it is about and can book it. Same function otherwise.
create or replace function public.notify_waitlist(p_session text, p_date date) returns void
language plpgsql security definer set search_path = public as $$
declare
  waiting uuid[];
begin
  if public.lesson_available(p_session, p_date) <= 0 then return; end if;
  if (select (p_date + start_time) <= (now() at time zone 'Europe/Amsterdam') from public.sessions where id = p_session) then return; end if;
  select array_agg(user_id) into waiting from public.waitlist where session_id = p_session and date = p_date;
  if waiting is null then return; end if;
  perform public.push_to(waiting, 'Er is een plek vrij',
    public.lesson_label(p_session, p_date) || ' · tik hier om de les in te plannen',
    jsonb_build_object('url', '/?sessie=' || p_session || '&datum=' || p_date::text));
  update public.waitlist set notified_at = now() where session_id = p_session and date = p_date;
end;
$$;
revoke execute on function public.notify_waitlist(text, date) from public, anon, authenticated;
