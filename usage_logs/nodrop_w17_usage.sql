UPDATE customer
SET c_acctbal = c_acctbal + 25.00,
    c_mktsegment = 'BUILDING'
WHERE c_custkey = 1001;

UPDATE customer
SET c_acctbal = c_acctbal + 26.00,
    c_mktsegment = 'FURNITURE'
WHERE c_custkey = 1002;

UPDATE customer
SET c_acctbal = c_acctbal + 27.00,
    c_mktsegment = 'HOUSEHOLD'
WHERE c_custkey = 1003;

UPDATE customer
SET c_acctbal = c_acctbal + 28.00,
    c_mktsegment = 'MACHINERY'
WHERE c_custkey = 1004;

UPDATE customer
SET c_acctbal = c_acctbal + 29.00,
    c_mktsegment = 'AUTOMOBILE'
WHERE c_custkey = 1005;

UPDATE customer
SET c_acctbal = c_acctbal + 30.00,
    c_mktsegment = 'BUILDING'
WHERE c_custkey = 1006;

UPDATE customer
SET c_acctbal = c_acctbal + 31.00,
    c_mktsegment = 'FURNITURE'
WHERE c_custkey = 1007;

UPDATE customer
SET c_acctbal = c_acctbal + 32.00,
    c_mktsegment = 'HOUSEHOLD'
WHERE c_custkey = 1008;

UPDATE customer
SET c_acctbal = c_acctbal + 33.00,
    c_mktsegment = 'MACHINERY'
WHERE c_custkey = 1009;

UPDATE customer
SET c_acctbal = c_acctbal + 34.00,
    c_mktsegment = 'AUTOMOBILE'
WHERE c_custkey = 1010;

UPDATE customer
SET c_acctbal = c_acctbal + 35.00,
    c_mktsegment = 'BUILDING'
WHERE c_custkey = 1011;

UPDATE customer
SET c_acctbal = c_acctbal + 36.00,
    c_mktsegment = 'FURNITURE'
WHERE c_custkey = 1012;

UPDATE customer
SET c_acctbal = c_acctbal + 37.00,
    c_mktsegment = 'HOUSEHOLD'
WHERE c_custkey = 1013;

UPDATE customer
SET c_acctbal = c_acctbal + 38.00,
    c_mktsegment = 'MACHINERY'
WHERE c_custkey = 1014;

UPDATE customer
SET c_acctbal = c_acctbal + 39.00,
    c_mktsegment = 'AUTOMOBILE'
WHERE c_custkey = 1015;

UPDATE orders
SET o_orderstatus = 'O',
    o_orderpriority = '1-URGENT'
WHERE o_orderkey = 5001;

UPDATE orders
SET o_orderstatus = 'F',
    o_orderpriority = '2-HIGH'
WHERE o_orderkey = 5002;

UPDATE orders
SET o_orderstatus = 'P',
    o_orderpriority = '3-MEDIUM'
WHERE o_orderkey = 5003;

UPDATE orders
SET o_orderstatus = 'O',
    o_orderpriority = '4-NOT SPECIFIED'
WHERE o_orderkey = 5004;

UPDATE orders
SET o_orderstatus = 'F',
    o_orderpriority = '5-LOW'
WHERE o_orderkey = 5005;

UPDATE orders
SET o_orderstatus = 'P',
    o_orderpriority = '1-URGENT'
WHERE o_orderkey = 5006;

UPDATE orders
SET o_orderstatus = 'O',
    o_orderpriority = '2-HIGH'
WHERE o_orderkey = 5007;

UPDATE orders
SET o_orderstatus = 'F',
    o_orderpriority = '3-MEDIUM'
WHERE o_orderkey = 5008;

UPDATE orders
SET o_orderstatus = 'P',
    o_orderpriority = '4-NOT SPECIFIED'
WHERE o_orderkey = 5009;

UPDATE orders
SET o_orderstatus = 'O',
    o_orderpriority = '5-LOW'
WHERE o_orderkey = 5010;

UPDATE partsupp
SET ps_availqty = ps_availqty + 10,
    ps_supplycost = ps_supplycost + 1.50
WHERE ps_partkey = 3001
  AND ps_suppkey = 201;

