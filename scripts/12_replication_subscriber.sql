-- базова таблиця для партицій
CREATE TABLE IF NOT EXISTS public.t1 (
    id uuid NOT NULL,
    operation_date date NOT NULL
) PARTITION BY RANGE (operation_date);

-- партиції для потрібних місяців
CREATE TABLE IF NOT EXISTS public.t1_2025_01
PARTITION OF public.t1
FOR VALUES FROM ('2025-01-01') TO ('2025-02-01');

CREATE TABLE IF NOT EXISTS public.t1_2025_02
PARTITION OF public.t1
FOR VALUES FROM ('2025-02-01') TO ('2025-03-01');

CREATE TABLE IF NOT EXISTS public.t1_2025_03
PARTITION OF public.t1
FOR VALUES FROM ('2025-03-01') TO ('2025-04-01');

CREATE TABLE IF NOT EXISTS public.t1_2025_04
PARTITION OF public.t1
FOR VALUES FROM ('2025-04-01') TO ('2025-05-01');

-- створення підписки без копіювання історичних даних
CREATE SUBSCRIPTION t1_subscription
CONNECTION 'host=publisher port=5432 dbname=testdb user=rep password=rep'
PUBLICATION t1_publication
WITH (copy_data = false);