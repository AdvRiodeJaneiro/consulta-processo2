SELECT cron.schedule(
  'monitoramento-admins-3-dias',
  '0 11 */3 * *',
  $$ SELECT net.http_post(
    url := 'https://yyntswapsjtksjqdvabf.supabase.co/functions/v1/cron-process-monitoring',
    headers := '{"Content-Type": "application/json"}'::jsonb,
    body := '{"scope": "admins"}'::jsonb
  ) $$
);