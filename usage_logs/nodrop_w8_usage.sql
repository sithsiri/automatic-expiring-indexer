INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300006, 1006, 'O', 180.00, CURRENT_DATE,
    '1-URGENT', 'Clerk#000000105', 2, 'transaction order 26');

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300007, 1007, 'O', 192.00, CURRENT_DATE,
    '2-HIGH', 'Clerk#000000106', 0, 'transaction order 27');

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300008, 1008, 'O', 204.00, CURRENT_DATE,
    '3-MEDIUM', 'Clerk#000000107', 1, 'transaction order 28');

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300009, 1009, 'O', 216.00, CURRENT_DATE,
    '4-NOT SPECIFIED', 'Clerk#000000108', 2, 'transaction order 29');

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300010, 1010, 'O', 228.00, CURRENT_DATE,
    '5-LOW', 'Clerk#000000109', 0, 'transaction order 30');

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300011, 1011, 'O', 240.00, CURRENT_DATE,
    '1-URGENT', 'Clerk#000000110', 1, 'transaction order 31');

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300012, 1012, 'O', 252.00, CURRENT_DATE,
    '2-HIGH', 'Clerk#000000111', 2, 'transaction order 32');

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300013, 1013, 'O', 264.00, CURRENT_DATE,
    '3-MEDIUM', 'Clerk#000000112', 0, 'transaction order 33');

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300014, 1014, 'O', 276.00, CURRENT_DATE,
    '4-NOT SPECIFIED', 'Clerk#000000113', 1, 'transaction order 34');

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300015, 1015, 'O', 288.00, CURRENT_DATE,
    '5-LOW', 'Clerk#000000114', 2, 'transaction order 35');

COMMIT;

BEGIN;

