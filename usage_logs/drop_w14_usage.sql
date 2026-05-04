UPDATE supplier
SET s_acctbal = s_acctbal + 16.00
WHERE s_suppkey = 207;

COMMIT;

BEGIN;

UPDATE partsupp
SET ps_availqty = ps_availqty - 9,
    ps_supplycost = ps_supplycost + 7.75
WHERE ps_partkey = 3008
  AND ps_suppkey = 208;

UPDATE supplier
SET s_acctbal = s_acctbal + 17.00
WHERE s_suppkey = 208;

COMMIT;

BEGIN;

UPDATE partsupp
SET ps_availqty = ps_availqty - 10,
    ps_supplycost = ps_supplycost + 8.75
WHERE ps_partkey = 3009
  AND ps_suppkey = 209;

UPDATE supplier
SET s_acctbal = s_acctbal + 18.00
WHERE s_suppkey = 209;

COMMIT;

BEGIN;

UPDATE partsupp
SET ps_availqty = ps_availqty - 11,
    ps_supplycost = ps_supplycost + 9.75
WHERE ps_partkey = 3010
  AND ps_suppkey = 210;

UPDATE supplier
SET s_acctbal = s_acctbal + 19.00
WHERE s_suppkey = 210;

COMMIT;

BEGIN;

UPDATE orders
SET o_totalprice = o_totalprice + 90.00
WHERE o_orderkey = 9300001;

COMMIT;

BEGIN;

UPDATE orders
SET o_totalprice = o_totalprice + 100.00
WHERE o_orderkey = 9300002;

COMMIT;

BEGIN;

UPDATE orders
SET o_totalprice = o_totalprice + 110.00
WHERE o_orderkey = 9300003;

COMMIT;

BEGIN;

UPDATE orders
SET o_totalprice = o_totalprice + 120.00
WHERE o_orderkey = 9300004;

COMMIT;

BEGIN;

UPDATE orders
SET o_totalprice = o_totalprice + 130.00
WHERE o_orderkey = 9300005;

COMMIT;

BEGIN;

UPDATE orders
SET o_totalprice = o_totalprice + 140.00
WHERE o_orderkey = 9300006;

COMMIT;

BEGIN;

