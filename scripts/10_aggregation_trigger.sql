CREATE OR REPLACE FUNCTION update_totals()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
IF NEW.state=1 AND OLD.state=0 THEN
    INSERT INTO client_operation_totals (client_id, operation_type, total_amount)
    VALUES (NEW.client_id, NEW.operation_type, NEW.amount)
    ON CONFLICT (client_id, operation_type)
    DO UPDATE
    SET total_amount = client_operation_totals.total_amount + EXCLUDED.total_amount;
END IF;
RETURN NEW;
END;
$$;

CREATE TRIGGER trg_update_totals
AFTER UPDATE ON t1
FOR EACH ROW
EXECUTE FUNCTION update_totals();