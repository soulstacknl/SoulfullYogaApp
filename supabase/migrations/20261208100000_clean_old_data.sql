-- Keep the database small: lessons and chat messages older than one year are removed every night.
--
-- Lessons: everything about a lesson date more than a year ago (reservations, requests,
-- cancellations, attendance, confirmations, reminders, capacity changes, private lessons and
-- closures that ended). Strip events (strippen erbij / eraf) stay: they are part of the
-- administration. Chat: text messages older than a year. Messages with a file are removed by
-- the Edge Function clean-chat-files, because Supabase only deletes stored files through the
-- Storage API; it deletes the file first and then the message.

-- Removing an old cancellation must not give the strip back: refund_late_cancel skips rows
-- deleted by clean_old_data (which sets app.cleanup for its own transaction).
create or replace function public.refund_late_cancel() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if old.charged and coalesce(current_setting('app.cleanup', true), '') <> 'on' then
    update public.profiles set strippen = strippen + 1 where id = old.user_id;
  end if;
  return old;
end;
$$;

create function public.clean_old_data() returns void
language plpgsql security definer set search_path = public as $$
declare
  cutoff date := ((now() at time zone 'Europe/Amsterdam') - interval '1 year')::date;
begin
  perform set_config('app.cleanup', 'on', true);
  delete from public.attendance_records where date < cutoff;
  delete from public.attendance_drafts where date < cutoff;
  delete from public.confirmations where date < cutoff;
  delete from public.bookings where date < cutoff;
  delete from public.requests where date < cutoff;
  delete from public.cancellations where date < cutoff;
  delete from public.lesson_reminders where date < cutoff;
  delete from public.capacity_overrides where date < cutoff;
  delete from public.waitlist where date < cutoff;
  delete from public.private_lessons where date < cutoff;
  delete from public.closures where to_date < cutoff;
  delete from public.messages where file_path is null and created_at < now() - interval '1 year';
  perform set_config('app.cleanup', 'off', true);
end;
$$;
revoke execute on function public.clean_old_data() from public, anon, authenticated;

-- The file function reads and deletes old messages with the service role.
grant select, delete on public.messages to service_role;

select cron.schedule('clean-old-data', '20 3 * * *', 'select public.clean_old_data()');
select cron.schedule('clean-chat-files', '25 3 * * *', $$
  select net.http_post(
    url := 'https://wqvtjchmoapkiypaqcee.supabase.co/functions/v1/clean-chat-files',
    body := '{}'::jsonb,
    headers := '{"Content-Type": "application/json"}'::jsonb
  )
$$);
