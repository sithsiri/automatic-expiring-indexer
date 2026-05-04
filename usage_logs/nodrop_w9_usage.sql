INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300016, 1016, 'O', 300.00, CURRENT_DATE,
    '1-URGENT', 'Clerk#000000115', 0, 'transaction order 36');

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300017, 1017, 'O', 312.00, CURRENT_DATE,
    '2-HIGH', 'Clerk#000000116', 1, 'transaction order 37');

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300018, 1018, 'O', 324.00, CURRENT_DATE,
    '3-MEDIUM', 'Clerk#000000117', 2, 'transaction order 38');

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300019, 1019, 'O', 336.00, CURRENT_DATE,
    '4-NOT SPECIFIED', 'Clerk#000000118', 0, 'transaction order 39');

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9300020, 1020, 'O', 348.00, CURRENT_DATE,
    '5-LOW', 'Clerk#000000119', 1, 'transaction order 40');

COMMIT;

BEGIN;

UPDATE customer
SET c_acctbal = c_acctbal + 15.00
WHERE c_custkey = 1001;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 5.00
WHERE o_orderkey = 5001;

COMMIT;

BEGIN;

UPDATE customer
SET c_acctbal = c_acctbal + 16.00
WHERE c_custkey = 1002;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 6.00
WHERE o_orderkey = 5002;

COMMIT;

BEGIN;

UPDATE customer
SET c_acctbal = c_acctbal + 17.00
WHERE c_custkey = 1003;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 7.00
WHERE o_orderkey = 5003;

COMMIT;

BEGIN;

UPDATE customer
SET c_acctbal = c_acctbal + 18.00
WHERE c_custkey = 1004;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 8.00
WHERE o_orderkey = 5004;

COMMIT;

BEGIN;

UPDATE customer
SET c_acctbal = c_acctbal + 19.00
WHERE c_custkey = 1005;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 9.00
WHERE o_orderkey = 5005;

COMMIT;

BEGIN;

