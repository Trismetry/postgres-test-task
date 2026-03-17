CREATE OR REPLACE FUNCTION insert_operation()
RETURNS void
LANGUAGE SQL
AS $$
INSERT INTO t1 (operation_date,id,amount,state,operation_guid,message)
SELECT
    now(),
    (random()*1000)::int,
    (random()*10000)::numeric,
    0,
    gen_random_uuid(),
    jsonb_build_object(
        'account_number',(random()*100000)::int,
        'client_id',(random()*1000)::int,
        'operation_type',
        CASE WHEN random()>0.5 THEN 'online' ELSE 'offline' END
    );
$$;