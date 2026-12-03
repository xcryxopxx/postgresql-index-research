CREATE TABLE transactions_partitioned (
    LIKE transactions_normal
)
PARTITION BY RANGE (created_at);

CREATE TABLE transactions_2025_01
PARTITION OF transactions_partitioned
FOR VALUES FROM ('2025-01-01') TO ('2025-02-01');

CREATE TABLE transactions_2025_02
PARTITION OF transactions_partitioned
FOR VALUES FROM ('2025-02-01') TO ('2025-03-01');

CREATE TABLE transactions_2025_03
PARTITION OF transactions_partitioned
FOR VALUES FROM ('2025-03-01') TO ('2025-04-01');

CREATE TABLE transactions_2025_04
PARTITION OF transactions_partitioned
FOR VALUES FROM ('2025-04-01') TO ('2025-05-01');

CREATE TABLE transactions_2025_05
PARTITION OF transactions_partitioned
FOR VALUES FROM ('2025-05-01') TO ('2025-06-01');

CREATE TABLE transactions_2025_06
PARTITION OF transactions_partitioned
FOR VALUES FROM ('2025-06-01') TO ('2025-07-01');

CREATE TABLE transactions_2025_07
PARTITION OF transactions_partitioned
FOR VALUES FROM ('2025-07-01') TO ('2025-08-01');

CREATE TABLE transactions_2025_08
PARTITION OF transactions_partitioned
FOR VALUES FROM ('2025-08-01') TO ('2025-09-01');

CREATE TABLE transactions_2025_09
PARTITION OF transactions_partitioned
FOR VALUES FROM ('2025-09-01') TO ('2025-10-01');

CREATE TABLE transactions_2025_10
PARTITION OF transactions_partitioned
FOR VALUES FROM ('2025-10-01') TO ('2025-11-01');

CREATE TABLE transactions_2025_11
PARTITION OF transactions_partitioned
FOR VALUES FROM ('2025-11-01') TO ('2025-12-01');

CREATE TABLE transactions_2025_12
PARTITION OF transactions_partitioned
FOR VALUES FROM ('2025-12-01') TO ('2026-01-01');

INSERT INTO transactions_partitioned
SELECT * FROM transactions_normal;

ANALYZE transactions_partitioned;