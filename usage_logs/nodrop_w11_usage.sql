UPDATE customer
SET c_acctbal = c_acctbal + 30.00
WHERE c_custkey = 1016;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 20.00
WHERE o_orderkey = 5016;

COMMIT;

BEGIN;

UPDATE customer
SET c_acctbal = c_acctbal + 31.00
WHERE c_custkey = 1017;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 21.00
WHERE o_orderkey = 5017;

COMMIT;

BEGIN;

UPDATE customer
SET c_acctbal = c_acctbal + 32.00
WHERE c_custkey = 1018;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 22.00
WHERE o_orderkey = 5018;

COMMIT;

BEGIN;

UPDATE customer
SET c_acctbal = c_acctbal + 33.00
WHERE c_custkey = 1019;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 23.00
WHERE o_orderkey = 5019;

COMMIT;

BEGIN;

UPDATE customer
SET c_acctbal = c_acctbal + 34.00
WHERE c_custkey = 1020;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 24.00
WHERE o_orderkey = 5020;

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

