UPDATE partsupp
SET ps_availqty = ps_availqty + 11,
    ps_supplycost = ps_supplycost + 2.50
WHERE ps_partkey = 3002
  AND ps_suppkey = 202;

UPDATE partsupp
SET ps_availqty = ps_availqty + 12,
    ps_supplycost = ps_supplycost + 3.50
WHERE ps_partkey = 3003
  AND ps_suppkey = 203;

UPDATE partsupp
SET ps_availqty = ps_availqty + 13,
    ps_supplycost = ps_supplycost + 4.50
WHERE ps_partkey = 3004
  AND ps_suppkey = 204;

UPDATE partsupp
SET ps_availqty = ps_availqty + 14,
    ps_supplycost = ps_supplycost + 5.50
WHERE ps_partkey = 3005
  AND ps_suppkey = 205;

UPDATE partsupp
SET ps_availqty = ps_availqty + 15,
    ps_supplycost = ps_supplycost + 6.50
WHERE ps_partkey = 3006
  AND ps_suppkey = 206;

UPDATE partsupp
SET ps_availqty = ps_availqty + 16,
    ps_supplycost = ps_supplycost + 7.50
WHERE ps_partkey = 3007
  AND ps_suppkey = 207;

DELETE FROM customer
WHERE c_custkey = 2000001;

DELETE FROM customer
WHERE c_custkey = 2000002;

DELETE FROM orders
WHERE o_orderkey = 9100001;

DELETE FROM orders
WHERE o_orderkey = 9100002;

DELETE FROM lineitem
WHERE l_orderkey = 9200001 AND l_linenumber = 1;

DELETE FROM lineitem
WHERE l_orderkey = 9200002 AND l_linenumber = 1;

DELETE FROM partsupp
WHERE ps_partkey = 3001 AND ps_suppkey = 201;

DELETE FROM partsupp
WHERE ps_partkey = 3002 AND ps_suppkey = 202;

