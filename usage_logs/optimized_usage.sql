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

