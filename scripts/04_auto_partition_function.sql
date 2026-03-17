CREATE OR REPLACE FUNCTION trg_create_partition()
RETURNS trigger
LANGUAGE plpgsql
AS $$
DECLARE
    start_date date;
    end_date date;
    partition_name text;
BEGIN
    start_date := date_trunc('month', NEW.operation_date);
    end_date := start_date + interval '1 month';
    partition_name := 't1_' || to_char(start_date,'YYYY_MM');

    IF NOT EXISTS (SELECT 1 FROM pg_class WHERE relname = partition_name) THEN
        EXECUTE format(
            'CREATE TABLE %I PARTITION OF t1
             FOR VALUES FROM (%L) TO (%L)',
            partition_name,
            start_date,
            end_date
        );
    END IF;

    RETURN NEW;  
END;
$$;

CREATE TRIGGER trg_auto_partition
BEFORE INSERT ON t1
FOR EACH ROW
EXECUTE FUNCTION trg_create_partition();