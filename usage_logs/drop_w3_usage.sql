SELECT p.p_brand,
       COUNT(DISTINCT l.l_orderkey) AS order_count,
       SUM(l.l_quantity) AS total_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_brand = 'Brand#15'
GROUP BY p.p_brand;

SELECT p.p_brand,
       COUNT(DISTINCT l.l_orderkey) AS order_count,
       SUM(l.l_quantity) AS total_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_brand = 'Brand#21'
GROUP BY p.p_brand;

SELECT p.p_brand,
       COUNT(DISTINCT l.l_orderkey) AS order_count,
       SUM(l.l_quantity) AS total_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_brand = 'Brand#22'
GROUP BY p.p_brand;

SELECT p.p_brand,
       COUNT(DISTINCT l.l_orderkey) AS order_count,
       SUM(l.l_quantity) AS total_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_brand = 'Brand#23'
GROUP BY p.p_brand;

SELECT p.p_brand,
       COUNT(DISTINCT l.l_orderkey) AS order_count,
       SUM(l.l_quantity) AS total_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_brand = 'Brand#24'
GROUP BY p.p_brand;

SELECT p.p_brand,
       COUNT(DISTINCT l.l_orderkey) AS order_count,
       SUM(l.l_quantity) AS total_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_brand = 'Brand#25'
GROUP BY p.p_brand;

SELECT l.l_shipmode,
       COUNT(*) AS late_shipments,
       AVG(l.l_discount) AS avg_discount
FROM lineitem l
WHERE l.l_commitdate < l.l_receiptdate
  AND l.l_shipdate   < l.l_commitdate
  AND l.l_shipdate >= '1992-01-01'
  AND l.l_shipdate <  '1993-01-01'
GROUP BY l.l_shipmode
ORDER BY late_shipments DESC;

SELECT l.l_shipmode,
       COUNT(*) AS late_shipments,
       AVG(l.l_discount) AS avg_discount
FROM lineitem l
WHERE l.l_commitdate < l.l_receiptdate
  AND l.l_shipdate   < l.l_commitdate
  AND l.l_shipdate >= '1993-01-01'
  AND l.l_shipdate <  '1994-01-01'
GROUP BY l.l_shipmode
ORDER BY late_shipments DESC;

SELECT l.l_shipmode,
       COUNT(*) AS late_shipments,
       AVG(l.l_discount) AS avg_discount
FROM lineitem l
WHERE l.l_commitdate < l.l_receiptdate
  AND l.l_shipdate   < l.l_commitdate
  AND l.l_shipdate >= '1994-01-01'
  AND l.l_shipdate <  '1995-01-01'
GROUP BY l.l_shipmode
ORDER BY late_shipments DESC;

SELECT l.l_shipmode,
       COUNT(*) AS late_shipments,
       AVG(l.l_discount) AS avg_discount
FROM lineitem l
WHERE l.l_commitdate < l.l_receiptdate
  AND l.l_shipdate   < l.l_commitdate
  AND l.l_shipdate >= '1995-01-01'
  AND l.l_shipdate <  '1996-01-01'
GROUP BY l.l_shipmode
ORDER BY late_shipments DESC;

SELECT l.l_shipmode,
       COUNT(*) AS late_shipments,
       AVG(l.l_discount) AS avg_discount
FROM lineitem l
WHERE l.l_commitdate < l.l_receiptdate
  AND l.l_shipdate   < l.l_commitdate
  AND l.l_shipdate >= '1996-01-01'
  AND l.l_shipdate <  '1997-01-01'
GROUP BY l.l_shipmode
ORDER BY late_shipments DESC;

SELECT l.l_shipmode,
       COUNT(*) AS late_shipments,
       AVG(l.l_discount) AS avg_discount
FROM lineitem l
WHERE l.l_commitdate < l.l_receiptdate
  AND l.l_shipdate   < l.l_commitdate
  AND l.l_shipdate >= '1997-01-01'
  AND l.l_shipdate <  '1998-01-01'
GROUP BY l.l_shipmode
ORDER BY late_shipments DESC;

SELECT l.l_shipmode,
       COUNT(*) AS late_shipments,
       AVG(l.l_discount) AS avg_discount
FROM lineitem l
WHERE l.l_commitdate < l.l_receiptdate
  AND l.l_shipdate   < l.l_commitdate
  AND l.l_shipdate >= '1998-01-01'
  AND l.l_shipdate <  '1999-01-01'
GROUP BY l.l_shipmode
ORDER BY late_shipments DESC;

SELECT o.o_orderkey,
       o.o_orderdate,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM orders o
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
GROUP BY o.o_orderkey, o.o_orderdate
ORDER BY revenue DESC
LIMIT 20;

SELECT o.o_orderpriority,
       AVG(t.line_count) AS avg_line_count
FROM orders o
JOIN (
    SELECT l_orderkey, COUNT(*) AS line_count
    FROM lineitem
    GROUP BY l_orderkey
) t ON o.o_orderkey = t.l_orderkey
GROUP BY o.o_orderpriority
ORDER BY avg_line_count DESC;

SELECT c.c_custkey, c.c_name, c.c_mktsegment
FROM customer c
LEFT JOIN orders o ON c.c_custkey = o.o_custkey
WHERE o.o_orderkey IS NULL
ORDER BY c.c_custkey;

SELECT n.n_name,
       COUNT(*) AS supplier_count
FROM nation n
JOIN supplier s ON n.n_nationkey = s.s_nationkey
GROUP BY n.n_name
ORDER BY supplier_count DESC, n.n_name;

SELECT l.l_returnflag,
       SUM(l.l_extendedprice) AS gross_value,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS net_value
FROM lineitem l
GROUP BY l.l_returnflag
ORDER BY net_value DESC;

SELECT r.r_name,
       AVG(c.c_acctbal) AS avg_acctbal
FROM region r
JOIN nation n   ON r.r_regionkey = n.n_regionkey
JOIN customer c ON n.n_nationkey = c.c_nationkey
GROUP BY r.r_name
ORDER BY avg_acctbal DESC;

SELECT p.p_size,
       MIN(ps.ps_supplycost) AS min_supplycost,
       AVG(ps.ps_supplycost) AS avg_supplycost
FROM part p
JOIN partsupp ps ON p.p_partkey = ps.ps_partkey
GROUP BY p.p_size
ORDER BY p.p_size;

SELECT l.l_linestatus,
       COUNT(*) AS line_count,
       SUM(l.l_quantity) AS total_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM lineitem l
GROUP BY l.l_linestatus
ORDER BY revenue DESC;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1001;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1002;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1003;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1004;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1005;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1006;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1007;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1008;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1009;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1010;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1011;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1012;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1013;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1014;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1015;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1016;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1017;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1018;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1019;

