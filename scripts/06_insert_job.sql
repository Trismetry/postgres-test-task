SELECT cron.schedule(
'insert_operation_job',
'*/5 * * * * *',
$$SELECT insert_operation();$$
);