BEGIN;

COMMIT;

BEGIN;

COMMIT;

BEGIN;

COMMIT;

BEGIN;

COMMIT;

BEGIN;

COMMIT;

BEGIN;

COMMIT;

BEGIN;

COMMIT;

BEGIN;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300002, 1002, 'O', 132.00, CURRENT_DATE,
    '2-HIGH', 'Clerk#000000101', 1, 'transaction order 22');

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300003, 1003, 'O', 144.00, CURRENT_DATE,
    '3-MEDIUM', 'Clerk#000000102', 2, 'transaction order 23');

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300004, 1004, 'O', 156.00, CURRENT_DATE,
    '4-NOT SPECIFIED', 'Clerk#000000103', 0, 'transaction order 24');

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300005, 1005, 'O', 168.00, CURRENT_DATE,
    '5-LOW', 'Clerk#000000104', 1, 'transaction order 25');

COMMIT;

BEGIN;

