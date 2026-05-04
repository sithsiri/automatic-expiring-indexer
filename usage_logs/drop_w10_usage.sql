UPDATE customer
SET c_acctbal = c_acctbal + 20.00
WHERE c_custkey = 1006;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 10.00
WHERE o_orderkey = 5006;

COMMIT;

BEGIN;

UPDATE customer
SET c_acctbal = c_acctbal + 21.00
WHERE c_custkey = 1007;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 11.00
WHERE o_orderkey = 5007;

COMMIT;

BEGIN;

UPDATE customer
SET c_acctbal = c_acctbal + 22.00
WHERE c_custkey = 1008;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 12.00
WHERE o_orderkey = 5008;

COMMIT;

BEGIN;

UPDATE customer
SET c_acctbal = c_acctbal + 23.00
WHERE c_custkey = 1009;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 13.00
WHERE o_orderkey = 5009;

COMMIT;

BEGIN;

UPDATE customer
SET c_acctbal = c_acctbal + 24.00
WHERE c_custkey = 1010;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 14.00
WHERE o_orderkey = 5010;

COMMIT;

BEGIN;

UPDATE customer
SET c_acctbal = c_acctbal + 25.00
WHERE c_custkey = 1011;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 15.00
WHERE o_orderkey = 5011;

COMMIT;

BEGIN;

UPDATE customer
SET c_acctbal = c_acctbal + 26.00
WHERE c_custkey = 1012;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 16.00
WHERE o_orderkey = 5012;

COMMIT;

BEGIN;

UPDATE customer
SET c_acctbal = c_acctbal + 27.00
WHERE c_custkey = 1013;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 17.00
WHERE o_orderkey = 5013;

COMMIT;

BEGIN;

UPDATE customer
SET c_acctbal = c_acctbal + 28.00
WHERE c_custkey = 1014;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 18.00
WHERE o_orderkey = 5014;

COMMIT;

BEGIN;

UPDATE customer
SET c_acctbal = c_acctbal + 29.00
WHERE c_custkey = 1015;

UPDATE orders
SET o_orderstatus = 'F',
    o_totalprice = o_totalprice + 19.00
WHERE o_orderkey = 5015;

COMMIT;

BEGIN;

