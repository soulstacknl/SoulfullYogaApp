// Removes chat messages with a file (photo, video, pdf…) that are more than a year old: first
// the file from the private 'chat' bucket, then the message. Supabase only deletes stored files
// through the Storage API, so the database (clean_old_data) leaves these messages to this
// function. Called every night by pg_cron (job clean-chat-files). It takes no input and only
// removes what is older than a year, so calling it more often does no harm.
// SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY are provided by Supabase.
import { createClient } from 'npm:@supabase/supabase-js@2';

Deno.serve(async (req) => {
  if (req.method !== 'POST') return new Response('Ongeldig verzoek', { status: 400 });

  const db = createClient(Deno.env.get('SUPABASE_URL')!, Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!);
  const cutoff = new Date();
  cutoff.setFullYear(cutoff.getFullYear() - 1);

  let removed = 0;
  // In batches, so a large backlog is handled in one run.
  for (;;) {
    const { data, error } = await db
      .from('messages')
      .select('id, file_path')
      .not('file_path', 'is', null)
      .lt('created_at', cutoff.toISOString())
      .limit(500);
    if (error) return new Response(error.message, { status: 500 });
    if (!data?.length) break;

    const { error: storageError } = await db.storage.from('chat').remove(data.map((m) => m.file_path as string));
    if (storageError) return new Response(storageError.message, { status: 500 });
    const { error: deleteError } = await db.from('messages').delete().in('id', data.map((m) => m.id));
    if (deleteError) return new Response(deleteError.message, { status: 500 });
    removed += data.length;
  }
  return new Response(`${removed} oude chatbestanden verwijderd`, { status: 200 });
});
