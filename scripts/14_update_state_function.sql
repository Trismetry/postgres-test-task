CREATE OR REPLACE FUNCTION update_state()
RETURNS void
LANGUAGE SQL
AS
$$
UPDATE t1
SET state=1
WHERE state=0
AND (
    (extract(second from now())::int % 2 = 0 AND id % 2 = 0)
 OR (extract(second from now())::int % 2 = 1 AND id % 2 = 1)
);
$$;