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

