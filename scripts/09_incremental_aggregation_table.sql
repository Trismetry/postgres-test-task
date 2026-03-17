CREATE TABLE client_operation_totals (
    client_id int,
    operation_type text,
    total_amount numeric,
    PRIMARY KEY(client_id,operation_type)
);