SELECT cron.alter_job(
  job_id := 2,
  schedule := '0 11 15,30 * *',
  command := $$ SELECT net.http_post(
    url := 'https://yyntswapsjtksjqdvabf.supabase.co/functions/v1/cron-process-monitoring',
    headers := '{"Content-Type": "application/json"}'::jsonb,
    body := '{"scope": "users"}'::jsonb
  ) $$
);