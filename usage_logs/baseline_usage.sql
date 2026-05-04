SELECT n.n_name, SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM customer c
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
JOIN nation n   ON c.c_nationkey = n.n_nationkey
WHERE o.o_orderdate >= '1992-01-01'
  AND o.o_orderdate <  '1993-01-01'
GROUP BY n.n_name
ORDER BY revenue DESC;

SELECT n.n_name, SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM customer c
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
JOIN nation n   ON c.c_nationkey = n.n_nationkey
WHERE o.o_orderdate >= '1993-01-01'
  AND o.o_orderdate <  '1994-01-01'
GROUP BY n.n_name
ORDER BY revenue DESC;

SELECT n.n_name, SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM customer c
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
JOIN nation n   ON c.c_nationkey = n.n_nationkey
WHERE o.o_orderdate >= '1994-01-01'
  AND o.o_orderdate <  '1995-01-01'
GROUP BY n.n_name
ORDER BY revenue DESC;

SELECT n.n_name, SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM customer c
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
JOIN nation n   ON c.c_nationkey = n.n_nationkey
WHERE o.o_orderdate >= '1995-01-01'
  AND o.o_orderdate <  '1996-01-01'
GROUP BY n.n_name
ORDER BY revenue DESC;

SELECT n.n_name, SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM customer c
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
JOIN nation n   ON c.c_nationkey = n.n_nationkey
WHERE o.o_orderdate >= '1996-01-01'
  AND o.o_orderdate <  '1997-01-01'
GROUP BY n.n_name
ORDER BY revenue DESC;

SELECT r.r_name, SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM region r
JOIN nation n   ON r.r_regionkey = n.n_regionkey
JOIN customer c ON n.n_nationkey = c.c_nationkey
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1992-01-01'
  AND o.o_orderdate <  '1993-01-01'
GROUP BY r.r_name
ORDER BY revenue DESC;

SELECT r.r_name, SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM region r
JOIN nation n   ON r.r_regionkey = n.n_regionkey
JOIN customer c ON n.n_nationkey = c.c_nationkey
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1993-01-01'
  AND o.o_orderdate <  '1994-01-01'
GROUP BY r.r_name
ORDER BY revenue DESC;

SELECT r.r_name, SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM region r
JOIN nation n   ON r.r_regionkey = n.n_regionkey
JOIN customer c ON n.n_nationkey = c.c_nationkey
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1994-01-01'
  AND o.o_orderdate <  '1995-01-01'
GROUP BY r.r_name
ORDER BY revenue DESC;

SELECT r.r_name, SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM region r
JOIN nation n   ON r.r_regionkey = n.n_regionkey
JOIN customer c ON n.n_nationkey = c.c_nationkey
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1995-01-01'
  AND o.o_orderdate <  '1996-01-01'
GROUP BY r.r_name
ORDER BY revenue DESC;

SELECT r.r_name, SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM region r
JOIN nation n   ON r.r_regionkey = n.n_regionkey
JOIN customer c ON n.n_nationkey = c.c_nationkey
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1996-01-01'
  AND o.o_orderdate <  '1997-01-01'
GROUP BY r.r_name
ORDER BY revenue DESC;

SELECT c.c_mktsegment, n.n_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM customer c
JOIN nation n   ON c.c_nationkey = n.n_nationkey
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE c.c_mktsegment = 'AUTOMOBILE'
GROUP BY c.c_mktsegment, n.n_name
ORDER BY revenue DESC;

SELECT c.c_mktsegment, n.n_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM customer c
JOIN nation n   ON c.c_nationkey = n.n_nationkey
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE c.c_mktsegment = 'BUILDING'
GROUP BY c.c_mktsegment, n.n_name
ORDER BY revenue DESC;

SELECT c.c_mktsegment, n.n_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM customer c
JOIN nation n   ON c.c_nationkey = n.n_nationkey
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE c.c_mktsegment = 'FURNITURE'
GROUP BY c.c_mktsegment, n.n_name
ORDER BY revenue DESC;

SELECT c.c_mktsegment, n.n_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM customer c
JOIN nation n   ON c.c_nationkey = n.n_nationkey
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE c.c_mktsegment = 'HOUSEHOLD'
GROUP BY c.c_mktsegment, n.n_name
ORDER BY revenue DESC;

SELECT c.c_mktsegment, n.n_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM customer c
JOIN nation n   ON c.c_nationkey = n.n_nationkey
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE c.c_mktsegment = 'MACHINERY'
GROUP BY c.c_mktsegment, n.n_name
ORDER BY revenue DESC;

SELECT MONTH(o.o_orderdate) AS order_month,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM orders o
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1992-01-01'
  AND o.o_orderdate <  '1993-01-01'
GROUP BY MONTH(o.o_orderdate)
ORDER BY order_month;

SELECT MONTH(o.o_orderdate) AS order_month,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM orders o
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1993-01-01'
  AND o.o_orderdate <  '1994-01-01'
GROUP BY MONTH(o.o_orderdate)
ORDER BY order_month;

SELECT MONTH(o.o_orderdate) AS order_month,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM orders o
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1994-01-01'
  AND o.o_orderdate <  '1995-01-01'
GROUP BY MONTH(o.o_orderdate)
ORDER BY order_month;

SELECT MONTH(o.o_orderdate) AS order_month,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM orders o
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1995-01-01'
  AND o.o_orderdate <  '1996-01-01'
GROUP BY MONTH(o.o_orderdate)
ORDER BY order_month;

SELECT MONTH(o.o_orderdate) AS order_month,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM orders o
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1996-01-01'
  AND o.o_orderdate <  '1997-01-01'
GROUP BY MONTH(o.o_orderdate)
ORDER BY order_month;

SELECT MONTH(o.o_orderdate) AS order_month,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM orders o
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1997-01-01'
  AND o.o_orderdate <  '1998-01-01'
GROUP BY MONTH(o.o_orderdate)
ORDER BY order_month;

SELECT MONTH(o.o_orderdate) AS order_month,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM orders o
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1998-01-01'
  AND o.o_orderdate <  '1999-01-01'
GROUP BY MONTH(o.o_orderdate)
ORDER BY order_month;

SELECT QUARTER(o.o_orderdate) AS qtr,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM orders o
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1992-01-01'
  AND o.o_orderdate <  '1993-01-01'
GROUP BY QUARTER(o.o_orderdate)
ORDER BY qtr;

SELECT QUARTER(o.o_orderdate) AS qtr,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM orders o
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1993-01-01'
  AND o.o_orderdate <  '1994-01-01'
GROUP BY QUARTER(o.o_orderdate)
ORDER BY qtr;

SELECT QUARTER(o.o_orderdate) AS qtr,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM orders o
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1994-01-01'
  AND o.o_orderdate <  '1995-01-01'
GROUP BY QUARTER(o.o_orderdate)
ORDER BY qtr;

SELECT QUARTER(o.o_orderdate) AS qtr,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM orders o
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1995-01-01'
  AND o.o_orderdate <  '1996-01-01'
GROUP BY QUARTER(o.o_orderdate)
ORDER BY qtr;

SELECT QUARTER(o.o_orderdate) AS qtr,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM orders o
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1996-01-01'
  AND o.o_orderdate <  '1997-01-01'
GROUP BY QUARTER(o.o_orderdate)
ORDER BY qtr;

SELECT QUARTER(o.o_orderdate) AS qtr,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM orders o
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1997-01-01'
  AND o.o_orderdate <  '1998-01-01'
GROUP BY QUARTER(o.o_orderdate)
ORDER BY qtr;

SELECT QUARTER(o.o_orderdate) AS qtr,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM orders o
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1998-01-01'
  AND o.o_orderdate <  '1999-01-01'
GROUP BY QUARTER(o.o_orderdate)
ORDER BY qtr;

SELECT l.l_shipmode,
       COUNT(*) AS shipment_count,
       AVG(l.l_discount) AS avg_discount,
       AVG(l.l_tax) AS avg_tax,
       SUM(l.l_extendedprice) AS gross_value
FROM lineitem l
WHERE l.l_shipmode = 'AIR'
GROUP BY l.l_shipmode;

SELECT l.l_shipmode,
       COUNT(*) AS shipment_count,
       AVG(l.l_discount) AS avg_discount,
       AVG(l.l_tax) AS avg_tax,
       SUM(l.l_extendedprice) AS gross_value
FROM lineitem l
WHERE l.l_shipmode = 'AIR REG'
GROUP BY l.l_shipmode;

SELECT l.l_shipmode,
       COUNT(*) AS shipment_count,
       AVG(l.l_discount) AS avg_discount,
       AVG(l.l_tax) AS avg_tax,
       SUM(l.l_extendedprice) AS gross_value
FROM lineitem l
WHERE l.l_shipmode = 'MAIL'
GROUP BY l.l_shipmode;

SELECT l.l_shipmode,
       COUNT(*) AS shipment_count,
       AVG(l.l_discount) AS avg_discount,
       AVG(l.l_tax) AS avg_tax,
       SUM(l.l_extendedprice) AS gross_value
FROM lineitem l
WHERE l.l_shipmode = 'RAIL'
GROUP BY l.l_shipmode;

SELECT l.l_shipmode,
       COUNT(*) AS shipment_count,
       AVG(l.l_discount) AS avg_discount,
       AVG(l.l_tax) AS avg_tax,
       SUM(l.l_extendedprice) AS gross_value
FROM lineitem l
WHERE l.l_shipmode = 'SHIP'
GROUP BY l.l_shipmode;

SELECT l.l_shipmode,
       COUNT(*) AS shipment_count,
       AVG(l.l_discount) AS avg_discount,
       AVG(l.l_tax) AS avg_tax,
       SUM(l.l_extendedprice) AS gross_value
FROM lineitem l
WHERE l.l_shipmode = 'TRUCK'
GROUP BY l.l_shipmode;

SELECT l.l_shipmode,
       COUNT(*) AS shipment_count,
       AVG(l.l_discount) AS avg_discount,
       AVG(l.l_tax) AS avg_tax,
       SUM(l.l_extendedprice) AS gross_value
FROM lineitem l
WHERE l.l_shipmode = 'FOB'
GROUP BY l.l_shipmode;

SELECT c.c_mktsegment,
       COUNT(DISTINCT o.o_orderkey) AS order_count,
       AVG(o.o_totalprice) AS avg_order_value,
       MAX(o.o_totalprice) AS max_order_value
FROM customer c
JOIN orders o ON c.c_custkey = o.o_custkey
WHERE c.c_mktsegment = 'AUTOMOBILE'
GROUP BY c.c_mktsegment;

SELECT c.c_mktsegment,
       COUNT(DISTINCT o.o_orderkey) AS order_count,
       AVG(o.o_totalprice) AS avg_order_value,
       MAX(o.o_totalprice) AS max_order_value
FROM customer c
JOIN orders o ON c.c_custkey = o.o_custkey
WHERE c.c_mktsegment = 'BUILDING'
GROUP BY c.c_mktsegment;

SELECT c.c_mktsegment,
       COUNT(DISTINCT o.o_orderkey) AS order_count,
       AVG(o.o_totalprice) AS avg_order_value,
       MAX(o.o_totalprice) AS max_order_value
FROM customer c
JOIN orders o ON c.c_custkey = o.o_custkey
WHERE c.c_mktsegment = 'FURNITURE'
GROUP BY c.c_mktsegment;

SELECT c.c_mktsegment,
       COUNT(DISTINCT o.o_orderkey) AS order_count,
       AVG(o.o_totalprice) AS avg_order_value,
       MAX(o.o_totalprice) AS max_order_value
FROM customer c
JOIN orders o ON c.c_custkey = o.o_custkey
WHERE c.c_mktsegment = 'HOUSEHOLD'
GROUP BY c.c_mktsegment;

SELECT c.c_mktsegment,
       COUNT(DISTINCT o.o_orderkey) AS order_count,
       AVG(o.o_totalprice) AS avg_order_value,
       MAX(o.o_totalprice) AS max_order_value
FROM customer c
JOIN orders o ON c.c_custkey = o.o_custkey
WHERE c.c_mktsegment = 'MACHINERY'
GROUP BY c.c_mktsegment;

SELECT c.c_custkey, c.c_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM customer c
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1992-01-01'
  AND o.o_orderdate <  '1993-01-01'
GROUP BY c.c_custkey, c.c_name
ORDER BY revenue DESC
LIMIT 15;

SELECT c.c_custkey, c.c_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM customer c
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1993-01-01'
  AND o.o_orderdate <  '1994-01-01'
GROUP BY c.c_custkey, c.c_name
ORDER BY revenue DESC
LIMIT 15;

SELECT c.c_custkey, c.c_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM customer c
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1994-01-01'
  AND o.o_orderdate <  '1995-01-01'
GROUP BY c.c_custkey, c.c_name
ORDER BY revenue DESC
LIMIT 15;

SELECT c.c_custkey, c.c_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM customer c
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1995-01-01'
  AND o.o_orderdate <  '1996-01-01'
GROUP BY c.c_custkey, c.c_name
ORDER BY revenue DESC
LIMIT 15;

SELECT c.c_custkey, c.c_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM customer c
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1996-01-01'
  AND o.o_orderdate <  '1997-01-01'
GROUP BY c.c_custkey, c.c_name
ORDER BY revenue DESC
LIMIT 15;

SELECT c.c_custkey, c.c_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM customer c
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1997-01-01'
  AND o.o_orderdate <  '1998-01-01'
GROUP BY c.c_custkey, c.c_name
ORDER BY revenue DESC
LIMIT 15;

SELECT c.c_custkey, c.c_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM customer c
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
WHERE o.o_orderdate >= '1998-01-01'
  AND o.o_orderdate <  '1999-01-01'
GROUP BY c.c_custkey, c.c_name
ORDER BY revenue DESC
LIMIT 15;

SELECT s.s_suppkey, s.s_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM supplier s
JOIN lineitem l ON s.s_suppkey = l.l_suppkey
JOIN orders o   ON l.l_orderkey = o.o_orderkey
WHERE o.o_orderdate >= '1992-01-01'
  AND o.o_orderdate <  '1993-01-01'
GROUP BY s.s_suppkey, s.s_name
ORDER BY revenue DESC
LIMIT 10;

SELECT s.s_suppkey, s.s_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM supplier s
JOIN lineitem l ON s.s_suppkey = l.l_suppkey
JOIN orders o   ON l.l_orderkey = o.o_orderkey
WHERE o.o_orderdate >= '1993-01-01'
  AND o.o_orderdate <  '1994-01-01'
GROUP BY s.s_suppkey, s.s_name
ORDER BY revenue DESC
LIMIT 10;

SELECT s.s_suppkey, s.s_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM supplier s
JOIN lineitem l ON s.s_suppkey = l.l_suppkey
JOIN orders o   ON l.l_orderkey = o.o_orderkey
WHERE o.o_orderdate >= '1994-01-01'
  AND o.o_orderdate <  '1995-01-01'
GROUP BY s.s_suppkey, s.s_name
ORDER BY revenue DESC
LIMIT 10;

SELECT s.s_suppkey, s.s_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM supplier s
JOIN lineitem l ON s.s_suppkey = l.l_suppkey
JOIN orders o   ON l.l_orderkey = o.o_orderkey
WHERE o.o_orderdate >= '1995-01-01'
  AND o.o_orderdate <  '1996-01-01'
GROUP BY s.s_suppkey, s.s_name
ORDER BY revenue DESC
LIMIT 10;

SELECT s.s_suppkey, s.s_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM supplier s
JOIN lineitem l ON s.s_suppkey = l.l_suppkey
JOIN orders o   ON l.l_orderkey = o.o_orderkey
WHERE o.o_orderdate >= '1996-01-01'
  AND o.o_orderdate <  '1997-01-01'
GROUP BY s.s_suppkey, s.s_name
ORDER BY revenue DESC
LIMIT 10;

SELECT s.s_suppkey, s.s_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM supplier s
JOIN lineitem l ON s.s_suppkey = l.l_suppkey
JOIN orders o   ON l.l_orderkey = o.o_orderkey
WHERE o.o_orderdate >= '1997-01-01'
  AND o.o_orderdate <  '1998-01-01'
GROUP BY s.s_suppkey, s.s_name
ORDER BY revenue DESC
LIMIT 10;

SELECT s.s_suppkey, s.s_name,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM supplier s
JOIN lineitem l ON s.s_suppkey = l.l_suppkey
JOIN orders o   ON l.l_orderkey = o.o_orderkey
WHERE o.o_orderdate >= '1998-01-01'
  AND o.o_orderdate <  '1999-01-01'
GROUP BY s.s_suppkey, s.s_name
ORDER BY revenue DESC
LIMIT 10;

SELECT p.p_container,
       COUNT(*) AS supply_links,
       AVG(ps.ps_supplycost) AS avg_supplycost,
       MIN(ps.ps_supplycost) AS min_supplycost,
       MAX(ps.ps_supplycost) AS max_supplycost
FROM part p
JOIN partsupp ps ON p.p_partkey = ps.ps_partkey
WHERE p.p_container = 'SM BOX'
GROUP BY p.p_container;

SELECT p.p_container,
       COUNT(*) AS supply_links,
       AVG(ps.ps_supplycost) AS avg_supplycost,
       MIN(ps.ps_supplycost) AS min_supplycost,
       MAX(ps.ps_supplycost) AS max_supplycost
FROM part p
JOIN partsupp ps ON p.p_partkey = ps.ps_partkey
WHERE p.p_container = 'SM CASE'
GROUP BY p.p_container;

SELECT p.p_container,
       COUNT(*) AS supply_links,
       AVG(ps.ps_supplycost) AS avg_supplycost,
       MIN(ps.ps_supplycost) AS min_supplycost,
       MAX(ps.ps_supplycost) AS max_supplycost
FROM part p
JOIN partsupp ps ON p.p_partkey = ps.ps_partkey
WHERE p.p_container = 'SM PACK'
GROUP BY p.p_container;

SELECT p.p_container,
       COUNT(*) AS supply_links,
       AVG(ps.ps_supplycost) AS avg_supplycost,
       MIN(ps.ps_supplycost) AS min_supplycost,
       MAX(ps.ps_supplycost) AS max_supplycost
FROM part p
JOIN partsupp ps ON p.p_partkey = ps.ps_partkey
WHERE p.p_container = 'SM PKG'
GROUP BY p.p_container;

SELECT p.p_container,
       COUNT(*) AS supply_links,
       AVG(ps.ps_supplycost) AS avg_supplycost,
       MIN(ps.ps_supplycost) AS min_supplycost,
       MAX(ps.ps_supplycost) AS max_supplycost
FROM part p
JOIN partsupp ps ON p.p_partkey = ps.ps_partkey
WHERE p.p_container = 'MED BAG'
GROUP BY p.p_container;

SELECT p.p_container,
       COUNT(*) AS supply_links,
       AVG(ps.ps_supplycost) AS avg_supplycost,
       MIN(ps.ps_supplycost) AS min_supplycost,
       MAX(ps.ps_supplycost) AS max_supplycost
FROM part p
JOIN partsupp ps ON p.p_partkey = ps.ps_partkey
WHERE p.p_container = 'MED BOX'
GROUP BY p.p_container;

SELECT p.p_container,
       COUNT(*) AS supply_links,
       AVG(ps.ps_supplycost) AS avg_supplycost,
       MIN(ps.ps_supplycost) AS min_supplycost,
       MAX(ps.ps_supplycost) AS max_supplycost
FROM part p
JOIN partsupp ps ON p.p_partkey = ps.ps_partkey
WHERE p.p_container = 'MED PKG'
GROUP BY p.p_container;

SELECT p.p_container,
       COUNT(*) AS supply_links,
       AVG(ps.ps_supplycost) AS avg_supplycost,
       MIN(ps.ps_supplycost) AS min_supplycost,
       MAX(ps.ps_supplycost) AS max_supplycost
FROM part p
JOIN partsupp ps ON p.p_partkey = ps.ps_partkey
WHERE p.p_container = 'LG BOX'
GROUP BY p.p_container;

SELECT p.p_container,
       COUNT(*) AS supply_links,
       AVG(ps.ps_supplycost) AS avg_supplycost,
       MIN(ps.ps_supplycost) AS min_supplycost,
       MAX(ps.ps_supplycost) AS max_supplycost
FROM part p
JOIN partsupp ps ON p.p_partkey = ps.ps_partkey
WHERE p.p_container = 'LG CASE'
GROUP BY p.p_container;

SELECT p.p_container,
       COUNT(*) AS supply_links,
       AVG(ps.ps_supplycost) AS avg_supplycost,
       MIN(ps.ps_supplycost) AS min_supplycost,
       MAX(ps.ps_supplycost) AS max_supplycost
FROM part p
JOIN partsupp ps ON p.p_partkey = ps.ps_partkey
WHERE p.p_container = 'LG PACK'
GROUP BY p.p_container;

SELECT p.p_type,
       COUNT(*) AS line_count,
       AVG(l.l_quantity) AS avg_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_type = 'STANDARD ANODIZED TIN'
GROUP BY p.p_type;

SELECT p.p_type,
       COUNT(*) AS line_count,
       AVG(l.l_quantity) AS avg_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_type = 'SMALL PLATED COPPER'
GROUP BY p.p_type;

SELECT p.p_type,
       COUNT(*) AS line_count,
       AVG(l.l_quantity) AS avg_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_type = 'MEDIUM POLISHED BRASS'
GROUP BY p.p_type;

SELECT p.p_type,
       COUNT(*) AS line_count,
       AVG(l.l_quantity) AS avg_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_type = 'LARGE BRUSHED STEEL'
GROUP BY p.p_type;

SELECT p.p_type,
       COUNT(*) AS line_count,
       AVG(l.l_quantity) AS avg_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_type = 'ECONOMY ANODIZED NICKEL'
GROUP BY p.p_type;

SELECT p.p_type,
       COUNT(*) AS line_count,
       AVG(l.l_quantity) AS avg_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_type = 'PROMO POLISHED COPPER'
GROUP BY p.p_type;

SELECT p.p_type,
       COUNT(*) AS line_count,
       AVG(l.l_quantity) AS avg_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_type = 'STANDARD BURNISHED TIN'
GROUP BY p.p_type;

SELECT p.p_type,
       COUNT(*) AS line_count,
       AVG(l.l_quantity) AS avg_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_type = 'SMALL BRUSHED BRASS'
GROUP BY p.p_type;

SELECT p.p_type,
       COUNT(*) AS line_count,
       AVG(l.l_quantity) AS avg_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_type = 'MEDIUM ANODIZED NICKEL'
GROUP BY p.p_type;

SELECT p.p_type,
       COUNT(*) AS line_count,
       AVG(l.l_quantity) AS avg_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_type = 'LARGE POLISHED COPPER'
GROUP BY p.p_type;

SELECT p.p_brand,
       COUNT(DISTINCT l.l_orderkey) AS order_count,
       SUM(l.l_quantity) AS total_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_brand = 'Brand#11'
GROUP BY p.p_brand;

SELECT p.p_brand,
       COUNT(DISTINCT l.l_orderkey) AS order_count,
       SUM(l.l_quantity) AS total_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_brand = 'Brand#12'
GROUP BY p.p_brand;

SELECT p.p_brand,
       COUNT(DISTINCT l.l_orderkey) AS order_count,
       SUM(l.l_quantity) AS total_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_brand = 'Brand#13'
GROUP BY p.p_brand;

SELECT p.p_brand,
       COUNT(DISTINCT l.l_orderkey) AS order_count,
       SUM(l.l_quantity) AS total_qty,
       SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM part p
JOIN lineitem l ON p.p_partkey = l.l_partkey
WHERE p.p_brand = 'Brand#14'
GROUP BY p.p_brand;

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

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1020;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1021;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1022;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1023;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1024;

SELECT c_custkey, c_name, c_address, c_phone, c_acctbal, c_mktsegment
FROM customer
WHERE c_custkey = 1025;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5001;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5002;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5003;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5004;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5005;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5006;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5007;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5008;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5009;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5010;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5011;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5012;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5013;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5014;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5015;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5016;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5017;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5018;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5019;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5020;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5021;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5022;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5023;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5024;

SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate, o_orderpriority
FROM orders
WHERE o_orderkey = 5025;

SELECT s_suppkey, s_name, s_address, s_phone, s_acctbal
FROM supplier
WHERE s_suppkey = 201;

SELECT s_suppkey, s_name, s_address, s_phone, s_acctbal
FROM supplier
WHERE s_suppkey = 202;

SELECT s_suppkey, s_name, s_address, s_phone, s_acctbal
FROM supplier
WHERE s_suppkey = 203;

SELECT s_suppkey, s_name, s_address, s_phone, s_acctbal
FROM supplier
WHERE s_suppkey = 204;

SELECT s_suppkey, s_name, s_address, s_phone, s_acctbal
FROM supplier
WHERE s_suppkey = 205;

SELECT s_suppkey, s_name, s_address, s_phone, s_acctbal
FROM supplier
WHERE s_suppkey = 206;

SELECT s_suppkey, s_name, s_address, s_phone, s_acctbal
FROM supplier
WHERE s_suppkey = 207;

SELECT s_suppkey, s_name, s_address, s_phone, s_acctbal
FROM supplier
WHERE s_suppkey = 208;

SELECT s_suppkey, s_name, s_address, s_phone, s_acctbal
FROM supplier
WHERE s_suppkey = 209;

SELECT s_suppkey, s_name, s_address, s_phone, s_acctbal
FROM supplier
WHERE s_suppkey = 210;

SELECT p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice
FROM part
WHERE p_partkey = 3001;

SELECT p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice
FROM part
WHERE p_partkey = 3002;

SELECT p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice
FROM part
WHERE p_partkey = 3003;

SELECT p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice
FROM part
WHERE p_partkey = 3004;

SELECT p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice
FROM part
WHERE p_partkey = 3005;

SELECT p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice
FROM part
WHERE p_partkey = 3006;

SELECT p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice
FROM part
WHERE p_partkey = 3007;

SELECT p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice
FROM part
WHERE p_partkey = 3008;

SELECT p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice
FROM part
WHERE p_partkey = 3009;

SELECT p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice
FROM part
WHERE p_partkey = 3010;

SELECT c.c_custkey, c.c_name, n.n_name
FROM customer c
JOIN nation n ON c.c_nationkey = n.n_nationkey
WHERE n.n_name = 'BRAZIL'
ORDER BY c.c_name;

SELECT c.c_custkey, c.c_name, n.n_name
FROM customer c
JOIN nation n ON c.c_nationkey = n.n_nationkey
WHERE n.n_name = 'CANADA'
ORDER BY c.c_name;

SELECT c.c_custkey, c.c_name, n.n_name
FROM customer c
JOIN nation n ON c.c_nationkey = n.n_nationkey
WHERE n.n_name = 'FRANCE'
ORDER BY c.c_name;

SELECT c.c_custkey, c.c_name, n.n_name
FROM customer c
JOIN nation n ON c.c_nationkey = n.n_nationkey
WHERE n.n_name = 'JAPAN'
ORDER BY c.c_name;

SELECT c.c_custkey, c.c_name, n.n_name
FROM customer c
JOIN nation n ON c.c_nationkey = n.n_nationkey
WHERE n.n_name = 'UNITED STATES'
ORDER BY c.c_name;

SELECT s.s_suppkey, s.s_name, r.r_name
FROM supplier s
JOIN nation n ON s.s_nationkey = n.n_nationkey
JOIN region r ON n.n_regionkey = r.r_regionkey
WHERE r.r_name = 'AFRICA'
ORDER BY s.s_name;

SELECT s.s_suppkey, s.s_name, r.r_name
FROM supplier s
JOIN nation n ON s.s_nationkey = n.n_nationkey
JOIN region r ON n.n_regionkey = r.r_regionkey
WHERE r.r_name = 'AMERICA'
ORDER BY s.s_name;

SELECT s.s_suppkey, s.s_name, r.r_name
FROM supplier s
JOIN nation n ON s.s_nationkey = n.n_nationkey
JOIN region r ON n.n_regionkey = r.r_regionkey
WHERE r.r_name = 'ASIA'
ORDER BY s.s_name;

SELECT s.s_suppkey, s.s_name, r.r_name
FROM supplier s
JOIN nation n ON s.s_nationkey = n.n_nationkey
JOIN region r ON n.n_regionkey = r.r_regionkey
WHERE r.r_name = 'EUROPE'
ORDER BY s.s_name;

SELECT s.s_suppkey, s.s_name, r.r_name
FROM supplier s
JOIN nation n ON s.s_nationkey = n.n_nationkey
JOIN region r ON n.n_regionkey = r.r_regionkey
WHERE r.r_name = 'MIDDLE EAST'
ORDER BY s.s_name;

SELECT COUNT(*) AS line_count
FROM lineitem
WHERE l_shipmode = 'AIR';

SELECT COUNT(*) AS line_count
FROM lineitem
WHERE l_shipmode = 'AIR REG';

SELECT COUNT(*) AS line_count
FROM lineitem
WHERE l_shipmode = 'MAIL';

SELECT COUNT(*) AS line_count
FROM lineitem
WHERE l_shipmode = 'RAIL';

SELECT COUNT(*) AS line_count
FROM lineitem
WHERE l_shipmode = 'SHIP';

SELECT COUNT(*) AS line_count
FROM lineitem
WHERE l_shipmode = 'TRUCK';

SELECT COUNT(*) AS line_count
FROM lineitem
WHERE l_shipmode = 'FOB';

SELECT c_custkey, c_name, c_acctbal
FROM customer
WHERE c_mktsegment = 'AUTOMOBILE'
ORDER BY c_acctbal DESC, c_custkey;

SELECT c_custkey, c_name, c_acctbal
FROM customer
WHERE c_mktsegment = 'BUILDING'
ORDER BY c_acctbal DESC, c_custkey;

SELECT c_custkey, c_name, c_acctbal
FROM customer
WHERE c_mktsegment = 'FURNITURE'
ORDER BY c_acctbal DESC, c_custkey;

SELECT c_custkey, c_name, c_acctbal
FROM customer
WHERE c_mktsegment = 'HOUSEHOLD'
ORDER BY c_acctbal DESC, c_custkey;

SELECT c_custkey, c_name, c_acctbal
FROM customer
WHERE c_mktsegment = 'MACHINERY'
ORDER BY c_acctbal DESC, c_custkey;

SELECT o_orderkey, o_orderdate, o_totalprice
FROM orders
WHERE o_custkey = 1001
ORDER BY o_orderdate DESC;

SELECT l_linenumber, l_partkey, l_suppkey, l_quantity, l_extendedprice
FROM lineitem
WHERE l_orderkey = 5001
ORDER BY l_linenumber;

SELECT ps_suppkey, ps_availqty, ps_supplycost
FROM partsupp
WHERE ps_partkey = 3001
ORDER BY ps_supplycost;

SELECT p_partkey, p_name, p_brand, p_retailprice
FROM part
WHERE p_container = 'SM BOX'
ORDER BY p_retailprice DESC;

SELECT p_partkey, p_name, p_size, p_retailprice
FROM part
WHERE p_type = 'PROMO POLISHED COPPER'
ORDER BY p_size, p_partkey;

SELECT o_orderkey, o_custkey, o_totalprice
FROM orders
WHERE o_orderpriority = '1-URGENT'
ORDER BY o_totalprice DESC;

SELECT c_custkey, c_name, c_acctbal
FROM customer
WHERE c_acctbal < 0
ORDER BY c_acctbal;

SELECT l_orderkey, l_linenumber, l_returnflag, l_linestatus
FROM lineitem
WHERE l_returnflag <> 'N'
ORDER BY l_orderkey, l_linenumber;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000001, 'Customer#3000001', '500 Transaction Ave', 1, '444-2000', 0.00, 'AUTOMOBILE', 'transaction insert 1');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000002, 'Customer#3000002', '501 Transaction Ave', 2, '444-2001', 0.00, 'BUILDING', 'transaction insert 2');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000003, 'Customer#3000003', '502 Transaction Ave', 3, '444-2002', 0.00, 'FURNITURE', 'transaction insert 3');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000004, 'Customer#3000004', '503 Transaction Ave', 4, '444-2003', 0.00, 'HOUSEHOLD', 'transaction insert 4');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000005, 'Customer#3000005', '504 Transaction Ave', 5, '444-2004', 0.00, 'MACHINERY', 'transaction insert 5');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000006, 'Customer#3000006', '505 Transaction Ave', 6, '444-2005', 0.00, 'AUTOMOBILE', 'transaction insert 6');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000007, 'Customer#3000007', '506 Transaction Ave', 7, '444-2006', 0.00, 'BUILDING', 'transaction insert 7');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000008, 'Customer#3000008', '507 Transaction Ave', 8, '444-2007', 0.00, 'FURNITURE', 'transaction insert 8');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000009, 'Customer#3000009', '508 Transaction Ave', 9, '444-2008', 0.00, 'HOUSEHOLD', 'transaction insert 9');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000010, 'Customer#3000010', '509 Transaction Ave', 10, '444-2009', 0.00, 'MACHINERY', 'transaction insert 10');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000011, 'Customer#3000011', '510 Transaction Ave', 11, '444-2010', 0.00, 'AUTOMOBILE', 'transaction insert 11');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000012, 'Customer#3000012', '511 Transaction Ave', 12, '444-2011', 0.00, 'BUILDING', 'transaction insert 12');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000013, 'Customer#3000013', '512 Transaction Ave', 13, '444-2012', 0.00, 'FURNITURE', 'transaction insert 13');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000014, 'Customer#3000014', '513 Transaction Ave', 14, '444-2013', 0.00, 'HOUSEHOLD', 'transaction insert 14');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000015, 'Customer#3000015', '514 Transaction Ave', 15, '444-2014', 0.00, 'MACHINERY', 'transaction insert 15');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000016, 'Customer#3000016', '515 Transaction Ave', 16, '444-2015', 0.00, 'AUTOMOBILE', 'transaction insert 16');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000017, 'Customer#3000017', '516 Transaction Ave', 17, '444-2016', 0.00, 'BUILDING', 'transaction insert 17');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000018, 'Customer#3000018', '517 Transaction Ave', 18, '444-2017', 0.00, 'FURNITURE', 'transaction insert 18');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000019, 'Customer#3000019', '518 Transaction Ave', 19, '444-2018', 0.00, 'HOUSEHOLD', 'transaction insert 19');

COMMIT;

BEGIN;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    3000020, 'Customer#3000020', '519 Transaction Ave', 20, '444-2019', 0.00, 'MACHINERY', 'transaction insert 20');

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

INSERT INTO supplier (
    s_suppkey, s_name, s_address, s_nationkey, s_phone, s_acctbal, s_comment
) VALUES (
    600001, 'Supplier#600001', '700 Supplier Rd', 1, '333-3000', 500.00, 'transaction supplier 61');

INSERT INTO part (
    p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice, p_comment
) VALUES (
    500001, 'Part#500001', 'Manufacturer#1', 'Brand#11', 'STANDARD ANODIZED TIN', 1, 'SM BOX', 75.00, 'transaction part 61');

INSERT INTO partsupp (
    ps_partkey, ps_suppkey, ps_availqty, ps_supplycost, ps_comment
) VALUES (
    500001, 600001, 100, 40.00, 'transaction partsupp 61');

COMMIT;

BEGIN;

INSERT INTO supplier (
    s_suppkey, s_name, s_address, s_nationkey, s_phone, s_acctbal, s_comment
) VALUES (
    600002, 'Supplier#600002', '701 Supplier Rd', 2, '333-3001', 520.00, 'transaction supplier 62');

INSERT INTO part (
    p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice, p_comment
) VALUES (
    500002, 'Part#500002', 'Manufacturer#1', 'Brand#12', 'SMALL PLATED COPPER', 2, 'SM CASE', 80.00, 'transaction part 62');

INSERT INTO partsupp (
    ps_partkey, ps_suppkey, ps_availqty, ps_supplycost, ps_comment
) VALUES (
    500002, 600002, 110, 42.00, 'transaction partsupp 62');

COMMIT;

BEGIN;

INSERT INTO supplier (
    s_suppkey, s_name, s_address, s_nationkey, s_phone, s_acctbal, s_comment
) VALUES (
    600003, 'Supplier#600003', '702 Supplier Rd', 3, '333-3002', 540.00, 'transaction supplier 63');

INSERT INTO part (
    p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice, p_comment
) VALUES (
    500003, 'Part#500003', 'Manufacturer#1', 'Brand#13', 'MEDIUM POLISHED BRASS', 3, 'SM PACK', 85.00, 'transaction part 63');

INSERT INTO partsupp (
    ps_partkey, ps_suppkey, ps_availqty, ps_supplycost, ps_comment
) VALUES (
    500003, 600003, 120, 44.00, 'transaction partsupp 63');

COMMIT;

BEGIN;

INSERT INTO supplier (
    s_suppkey, s_name, s_address, s_nationkey, s_phone, s_acctbal, s_comment
) VALUES (
    600004, 'Supplier#600004', '703 Supplier Rd', 4, '333-3003', 560.00, 'transaction supplier 64');

INSERT INTO part (
    p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice, p_comment
) VALUES (
    500004, 'Part#500004', 'Manufacturer#1', 'Brand#14', 'LARGE BRUSHED STEEL', 4, 'SM PKG', 90.00, 'transaction part 64');

INSERT INTO partsupp (
    ps_partkey, ps_suppkey, ps_availqty, ps_supplycost, ps_comment
) VALUES (
    500004, 600004, 130, 46.00, 'transaction partsupp 64');

COMMIT;

BEGIN;

INSERT INTO supplier (
    s_suppkey, s_name, s_address, s_nationkey, s_phone, s_acctbal, s_comment
) VALUES (
    600005, 'Supplier#600005', '704 Supplier Rd', 5, '333-3004', 580.00, 'transaction supplier 65');

INSERT INTO part (
    p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice, p_comment
) VALUES (
    500005, 'Part#500005', 'Manufacturer#1', 'Brand#15', 'ECONOMY ANODIZED NICKEL', 5, 'MED BAG', 95.00, 'transaction part 65');

INSERT INTO partsupp (
    ps_partkey, ps_suppkey, ps_availqty, ps_supplycost, ps_comment
) VALUES (
    500005, 600005, 140, 48.00, 'transaction partsupp 65');

COMMIT;

BEGIN;

INSERT INTO supplier (
    s_suppkey, s_name, s_address, s_nationkey, s_phone, s_acctbal, s_comment
) VALUES (
    600006, 'Supplier#600006', '705 Supplier Rd', 6, '333-3005', 600.00, 'transaction supplier 66');

INSERT INTO part (
    p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice, p_comment
) VALUES (
    500006, 'Part#500006', 'Manufacturer#1', 'Brand#21', 'PROMO POLISHED COPPER', 6, 'MED BOX', 100.00, 'transaction part 66');

INSERT INTO partsupp (
    ps_partkey, ps_suppkey, ps_availqty, ps_supplycost, ps_comment
) VALUES (
    500006, 600006, 150, 50.00, 'transaction partsupp 66');

COMMIT;

BEGIN;

INSERT INTO supplier (
    s_suppkey, s_name, s_address, s_nationkey, s_phone, s_acctbal, s_comment
) VALUES (
    600007, 'Supplier#600007', '706 Supplier Rd', 7, '333-3006', 620.00, 'transaction supplier 67');

INSERT INTO part (
    p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice, p_comment
) VALUES (
    500007, 'Part#500007', 'Manufacturer#1', 'Brand#22', 'STANDARD BURNISHED TIN', 7, 'MED PKG', 105.00, 'transaction part 67');

INSERT INTO partsupp (
    ps_partkey, ps_suppkey, ps_availqty, ps_supplycost, ps_comment
) VALUES (
    500007, 600007, 160, 52.00, 'transaction partsupp 67');

COMMIT;

BEGIN;

INSERT INTO supplier (
    s_suppkey, s_name, s_address, s_nationkey, s_phone, s_acctbal, s_comment
) VALUES (
    600008, 'Supplier#600008', '707 Supplier Rd', 8, '333-3007', 640.00, 'transaction supplier 68');

INSERT INTO part (
    p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice, p_comment
) VALUES (
    500008, 'Part#500008', 'Manufacturer#1', 'Brand#23', 'SMALL BRUSHED BRASS', 8, 'LG BOX', 110.00, 'transaction part 68');

INSERT INTO partsupp (
    ps_partkey, ps_suppkey, ps_availqty, ps_supplycost, ps_comment
) VALUES (
    500008, 600008, 170, 54.00, 'transaction partsupp 68');

COMMIT;

BEGIN;

INSERT INTO supplier (
    s_suppkey, s_name, s_address, s_nationkey, s_phone, s_acctbal, s_comment
) VALUES (
    600009, 'Supplier#600009', '708 Supplier Rd', 9, '333-3008', 660.00, 'transaction supplier 69');

INSERT INTO part (
    p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice, p_comment
) VALUES (
    500009, 'Part#500009', 'Manufacturer#1', 'Brand#24', 'MEDIUM ANODIZED NICKEL', 9, 'LG CASE', 115.00, 'transaction part 69');

INSERT INTO partsupp (
    ps_partkey, ps_suppkey, ps_availqty, ps_supplycost, ps_comment
) VALUES (
    500009, 600009, 180, 56.00, 'transaction partsupp 69');

COMMIT;

BEGIN;

INSERT INTO supplier (
    s_suppkey, s_name, s_address, s_nationkey, s_phone, s_acctbal, s_comment
) VALUES (
    600010, 'Supplier#600010', '709 Supplier Rd', 10, '333-3009', 680.00, 'transaction supplier 70');

INSERT INTO part (
    p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice, p_comment
) VALUES (
    500010, 'Part#500010', 'Manufacturer#1', 'Brand#25', 'LARGE POLISHED COPPER', 10, 'LG PACK', 120.00, 'transaction part 70');

INSERT INTO partsupp (
    ps_partkey, ps_suppkey, ps_availqty, ps_supplycost, ps_comment
) VALUES (
    500010, 600010, 190, 58.00, 'transaction partsupp 70');

COMMIT;

BEGIN;

INSERT INTO supplier (
    s_suppkey, s_name, s_address, s_nationkey, s_phone, s_acctbal, s_comment
) VALUES (
    600011, 'Supplier#600011', '710 Supplier Rd', 11, '333-3010', 700.00, 'transaction supplier 71');

INSERT INTO part (
    p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice, p_comment
) VALUES (
    500011, 'Part#500011', 'Manufacturer#1', 'Brand#31', 'STANDARD ANODIZED TIN', 11, 'SM BOX', 125.00, 'transaction part 71');

INSERT INTO partsupp (
    ps_partkey, ps_suppkey, ps_availqty, ps_supplycost, ps_comment
) VALUES (
    500011, 600011, 200, 60.00, 'transaction partsupp 71');

COMMIT;

BEGIN;

INSERT INTO supplier (
    s_suppkey, s_name, s_address, s_nationkey, s_phone, s_acctbal, s_comment
) VALUES (
    600012, 'Supplier#600012', '711 Supplier Rd', 12, '333-3011', 720.00, 'transaction supplier 72');

INSERT INTO part (
    p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice, p_comment
) VALUES (
    500012, 'Part#500012', 'Manufacturer#1', 'Brand#32', 'SMALL PLATED COPPER', 12, 'SM CASE', 130.00, 'transaction part 72');

INSERT INTO partsupp (
    ps_partkey, ps_suppkey, ps_availqty, ps_supplycost, ps_comment
) VALUES (
    500012, 600012, 210, 62.00, 'transaction partsupp 72');

COMMIT;

BEGIN;

INSERT INTO supplier (
    s_suppkey, s_name, s_address, s_nationkey, s_phone, s_acctbal, s_comment
) VALUES (
    600013, 'Supplier#600013', '712 Supplier Rd', 13, '333-3012', 740.00, 'transaction supplier 73');

INSERT INTO part (
    p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice, p_comment
) VALUES (
    500013, 'Part#500013', 'Manufacturer#1', 'Brand#33', 'MEDIUM POLISHED BRASS', 13, 'SM PACK', 135.00, 'transaction part 73');

INSERT INTO partsupp (
    ps_partkey, ps_suppkey, ps_availqty, ps_supplycost, ps_comment
) VALUES (
    500013, 600013, 220, 64.00, 'transaction partsupp 73');

COMMIT;

BEGIN;

INSERT INTO supplier (
    s_suppkey, s_name, s_address, s_nationkey, s_phone, s_acctbal, s_comment
) VALUES (
    600014, 'Supplier#600014', '713 Supplier Rd', 14, '333-3013', 760.00, 'transaction supplier 74');

INSERT INTO part (
    p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice, p_comment
) VALUES (
    500014, 'Part#500014', 'Manufacturer#1', 'Brand#34', 'LARGE BRUSHED STEEL', 14, 'SM PKG', 140.00, 'transaction part 74');

INSERT INTO partsupp (
    ps_partkey, ps_suppkey, ps_availqty, ps_supplycost, ps_comment
) VALUES (
    500014, 600014, 230, 66.00, 'transaction partsupp 74');

COMMIT;

BEGIN;

INSERT INTO supplier (
    s_suppkey, s_name, s_address, s_nationkey, s_phone, s_acctbal, s_comment
) VALUES (
    600015, 'Supplier#600015', '714 Supplier Rd', 15, '333-3014', 780.00, 'transaction supplier 75');

INSERT INTO part (
    p_partkey, p_name, p_mfgr, p_brand, p_type, p_size, p_container, p_retailprice, p_comment
) VALUES (
    500015, 'Part#500015', 'Manufacturer#1', 'Brand#35', 'ECONOMY ANODIZED NICKEL', 15, 'MED BAG', 145.00, 'transaction part 75');

INSERT INTO partsupp (
    ps_partkey, ps_suppkey, ps_availqty, ps_supplycost, ps_comment
) VALUES (
    500015, 600015, 240, 68.00, 'transaction partsupp 75');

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

UPDATE orders
SET o_totalprice = o_totalprice + 150.00
WHERE o_orderkey = 9300007;

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9400001, 2001, 'O', 125.00, CURRENT_DATE,
    '1-URGENT', 'Clerk#000000001', 0, 'temporary order 93');

DELETE FROM orders
WHERE o_orderkey = 9400001;

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9400002, 2002, 'O', 140.00, CURRENT_DATE,
    '1-URGENT', 'Clerk#000000002', 0, 'temporary order 94');

DELETE FROM orders
WHERE o_orderkey = 9400002;

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9400003, 2003, 'O', 155.00, CURRENT_DATE,
    '1-URGENT', 'Clerk#000000003', 0, 'temporary order 95');

DELETE FROM orders
WHERE o_orderkey = 9400003;

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9400004, 2004, 'O', 170.00, CURRENT_DATE,
    '1-URGENT', 'Clerk#000000004', 0, 'temporary order 96');

DELETE FROM orders
WHERE o_orderkey = 9400004;

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9400005, 2005, 'O', 185.00, CURRENT_DATE,
    '1-URGENT', 'Clerk#000000005', 0, 'temporary order 97');

DELETE FROM orders
WHERE o_orderkey = 9400005;

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9400006, 2006, 'O', 200.00, CURRENT_DATE,
    '1-URGENT', 'Clerk#000000006', 0, 'temporary order 98');

DELETE FROM orders
WHERE o_orderkey = 9400006;

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9400007, 2007, 'O', 215.00, CURRENT_DATE,
    '1-URGENT', 'Clerk#000000007', 0, 'temporary order 99');

DELETE FROM orders
WHERE o_orderkey = 9400007;

COMMIT;

BEGIN;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9400008, 2008, 'O', 230.00, CURRENT_DATE,
    '1-URGENT', 'Clerk#000000008', 0, 'temporary order 100');

DELETE FROM orders
WHERE o_orderkey = 9400008;

COMMIT;

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000001, 'Customer#2000001', '100 Example Street', 1, '555-1000', 100.00, 'AUTOMOBILE', 'generated write-only query 1');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000002, 'Customer#2000002', '101 Example Street', 2, '555-1001', 101.00, 'BUILDING', 'generated write-only query 2');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000003, 'Customer#2000003', '102 Example Street', 3, '555-1002', 102.00, 'FURNITURE', 'generated write-only query 3');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000004, 'Customer#2000004', '103 Example Street', 4, '555-1003', 103.00, 'HOUSEHOLD', 'generated write-only query 4');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000005, 'Customer#2000005', '104 Example Street', 5, '555-1004', 104.00, 'MACHINERY', 'generated write-only query 5');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000006, 'Customer#2000006', '105 Example Street', 6, '555-1005', 105.00, 'AUTOMOBILE', 'generated write-only query 6');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000007, 'Customer#2000007', '106 Example Street', 7, '555-1006', 106.00, 'BUILDING', 'generated write-only query 7');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000008, 'Customer#2000008', '107 Example Street', 8, '555-1007', 107.00, 'FURNITURE', 'generated write-only query 8');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000009, 'Customer#2000009', '108 Example Street', 9, '555-1008', 108.00, 'HOUSEHOLD', 'generated write-only query 9');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000010, 'Customer#2000010', '109 Example Street', 10, '555-1009', 109.00, 'MACHINERY', 'generated write-only query 10');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000011, 'Customer#2000011', '110 Example Street', 11, '555-1010', 110.00, 'AUTOMOBILE', 'generated write-only query 11');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000012, 'Customer#2000012', '111 Example Street', 12, '555-1011', 111.00, 'BUILDING', 'generated write-only query 12');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000013, 'Customer#2000013', '112 Example Street', 13, '555-1012', 112.00, 'FURNITURE', 'generated write-only query 13');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000014, 'Customer#2000014', '113 Example Street', 14, '555-1013', 113.00, 'HOUSEHOLD', 'generated write-only query 14');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000015, 'Customer#2000015', '114 Example Street', 15, '555-1014', 114.00, 'MACHINERY', 'generated write-only query 15');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000016, 'Customer#2000016', '115 Example Street', 16, '555-1015', 115.00, 'AUTOMOBILE', 'generated write-only query 16');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000017, 'Customer#2000017', '116 Example Street', 17, '555-1016', 116.00, 'BUILDING', 'generated write-only query 17');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000018, 'Customer#2000018', '117 Example Street', 18, '555-1017', 117.00, 'FURNITURE', 'generated write-only query 18');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000019, 'Customer#2000019', '118 Example Street', 19, '555-1018', 118.00, 'HOUSEHOLD', 'generated write-only query 19');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000020, 'Customer#2000020', '119 Example Street', 20, '555-1019', 119.00, 'MACHINERY', 'generated write-only query 20');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000021, 'Customer#2000021', '120 Example Street', 21, '555-1020', 120.00, 'AUTOMOBILE', 'generated write-only query 21');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000022, 'Customer#2000022', '121 Example Street', 22, '555-1021', 121.00, 'BUILDING', 'generated write-only query 22');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000023, 'Customer#2000023', '122 Example Street', 23, '555-1022', 122.00, 'FURNITURE', 'generated write-only query 23');

INSERT INTO customer (
    c_custkey, c_name, c_address, c_nationkey, c_phone, c_acctbal, c_mktsegment, c_comment
) VALUES (
    2000024, 'Customer#2000024', '123 Example Street', 24, '555-1023', 123.00, 'HOUSEHOLD', 'generated write-only query 24');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100001, 1001, 'O', 500.00, DATE '1998-02-01',
    '1-URGENT', 'Clerk#000000001', 0, 'generated order insert 26');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100002, 1002, 'O', 525.00, DATE '1998-02-02',
    '2-HIGH', 'Clerk#000000002', 1, 'generated order insert 27');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100003, 1003, 'O', 550.00, DATE '1998-02-03',
    '3-MEDIUM', 'Clerk#000000003', 2, 'generated order insert 28');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100004, 1004, 'O', 575.00, DATE '1998-02-04',
    '4-NOT SPECIFIED', 'Clerk#000000004', 0, 'generated order insert 29');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100005, 1005, 'O', 600.00, DATE '1998-02-05',
    '5-LOW', 'Clerk#000000005', 1, 'generated order insert 30');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100006, 1006, 'O', 625.00, DATE '1998-02-06',
    '1-URGENT', 'Clerk#000000006', 2, 'generated order insert 31');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100007, 1007, 'O', 650.00, DATE '1998-02-07',
    '2-HIGH', 'Clerk#000000007', 0, 'generated order insert 32');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100008, 1008, 'O', 675.00, DATE '1998-02-08',
    '3-MEDIUM', 'Clerk#000000008', 1, 'generated order insert 33');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100009, 1009, 'O', 700.00, DATE '1998-02-09',
    '4-NOT SPECIFIED', 'Clerk#000000009', 2, 'generated order insert 34');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100010, 1010, 'O', 725.00, DATE '1998-02-10',
    '5-LOW', 'Clerk#000000010', 0, 'generated order insert 35');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100011, 1011, 'O', 750.00, DATE '1998-02-11',
    '1-URGENT', 'Clerk#000000011', 1, 'generated order insert 36');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100012, 1012, 'O', 775.00, DATE '1998-02-12',
    '2-HIGH', 'Clerk#000000012', 2, 'generated order insert 37');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100013, 1013, 'O', 800.00, DATE '1998-02-13',
    '3-MEDIUM', 'Clerk#000000013', 0, 'generated order insert 38');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100014, 1014, 'O', 825.00, DATE '1998-02-14',
    '4-NOT SPECIFIED', 'Clerk#000000014', 1, 'generated order insert 39');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100015, 1015, 'O', 850.00, DATE '1998-02-15',
    '5-LOW', 'Clerk#000000015', 2, 'generated order insert 40');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100016, 1016, 'O', 875.00, DATE '1998-02-16',
    '1-URGENT', 'Clerk#000000016', 0, 'generated order insert 41');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100017, 1017, 'O', 900.00, DATE '1998-02-17',
    '2-HIGH', 'Clerk#000000017', 1, 'generated order insert 42');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100018, 1018, 'O', 925.00, DATE '1998-02-18',
    '3-MEDIUM', 'Clerk#000000018', 2, 'generated order insert 43');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100019, 1019, 'O', 950.00, DATE '1998-02-19',
    '4-NOT SPECIFIED', 'Clerk#000000019', 0, 'generated order insert 44');

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9100020, 1020, 'O', 975.00, DATE '1998-02-20',
    '5-LOW', 'Clerk#000000020', 1, 'generated order insert 45');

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

