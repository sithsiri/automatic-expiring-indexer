COMMIT;

BEGIN;

COMMIT;

BEGIN;

COMMIT;

BEGIN;

UPDATE partsupp
SET ps_availqty = ps_availqty - 2,
    ps_supplycost = ps_supplycost + 0.75
WHERE ps_partkey = 3001
  AND ps_suppkey = 201;

UPDATE supplier
SET s_acctbal = s_acctbal + 10.00
WHERE s_suppkey = 201;

COMMIT;

BEGIN;

UPDATE partsupp
SET ps_availqty = ps_availqty - 3,
    ps_supplycost = ps_supplycost + 1.75
WHERE ps_partkey = 3002
  AND ps_suppkey = 202;

UPDATE supplier
SET s_acctbal = s_acctbal + 11.00
WHERE s_suppkey = 202;

COMMIT;

BEGIN;

UPDATE partsupp
SET ps_availqty = ps_availqty - 4,
    ps_supplycost = ps_supplycost + 2.75
WHERE ps_partkey = 3003
  AND ps_suppkey = 203;

UPDATE supplier
SET s_acctbal = s_acctbal + 12.00
WHERE s_suppkey = 203;

COMMIT;

BEGIN;

UPDATE partsupp
SET ps_availqty = ps_availqty - 5,
    ps_supplycost = ps_supplycost + 3.75
WHERE ps_partkey = 3004
  AND ps_suppkey = 204;

UPDATE supplier
SET s_acctbal = s_acctbal + 13.00
WHERE s_suppkey = 204;

COMMIT;

BEGIN;

UPDATE partsupp
SET ps_availqty = ps_availqty - 6,
    ps_supplycost = ps_supplycost + 4.75
WHERE ps_partkey = 3005
  AND ps_suppkey = 205;

UPDATE supplier
SET s_acctbal = s_acctbal + 14.00
WHERE s_suppkey = 205;

COMMIT;

BEGIN;

UPDATE partsupp
SET ps_availqty = ps_availqty - 7,
    ps_supplycost = ps_supplycost + 5.75
WHERE ps_partkey = 3006
  AND ps_suppkey = 206;

UPDATE supplier
SET s_acctbal = s_acctbal + 15.00
WHERE s_suppkey = 206;

COMMIT;

BEGIN;

UPDATE partsupp
SET ps_availqty = ps_availqty - 8,
    ps_supplycost = ps_supplycost + 6.75
WHERE ps_partkey = 3007
  AND ps_suppkey = 207;

