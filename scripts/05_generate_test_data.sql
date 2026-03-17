INSERT INTO t1
SELECT
    now() - (random()*120)::int * interval '1 day',
    (random()*1000)::int,
    (random()*10000)::numeric(12,2),
    (random()*2)::int,
    gen_random_uuid(),
    jsonb_build_object(
        'account_number',(random()*1000000)::int,
        'client_id',(random()*1000)::int,
        'operation_type',
        CASE WHEN random()>0.5 THEN 'online' ELSE 'offline' END
    )
FROM generate_series(1,100000);