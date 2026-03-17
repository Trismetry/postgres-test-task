SELECT cron.schedule(
'update_state_job',
'*/3 * * * * *',
$$SELECT update_state();$$
);