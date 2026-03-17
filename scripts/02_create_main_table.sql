CREATE TABLE t1 (
    operation_date timestamp NOT NULL,
    id bigint NOT NULL,
    amount numeric(12,2) NOT NULL,
    state int NOT NULL DEFAULT 0,
    operation_guid uuid NOT NULL,
    message jsonb NOT NULL,

    client_id int GENERATED ALWAYS AS ((message->>'client_id')::int) STORED,
    operation_type text GENERATED ALWAYS AS (message->>'operation_type') STORED
)
PARTITION BY RANGE (operation_date);

-- уникальный индекс включает колонку партиции
CREATE UNIQUE INDEX idx_operation_guid
ON t1(operation_guid, operation_date);

CREATE INDEX idx_state_id
ON t1(state,id);

CREATE INDEX idx_client
ON t1(client_id);