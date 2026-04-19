-- Recent representative workload sample.
-- Replace/append with latest captured queries from your generator logs.

-- Analytical patterns
SELECT n.n_name, SUM(l.l_extendedprice * (1 - l.l_discount)) AS revenue
FROM customer c
JOIN orders o   ON c.c_custkey = o.o_custkey
JOIN lineitem l ON o.o_orderkey = l.l_orderkey
JOIN nation n   ON c.c_nationkey = n.n_nationkey
WHERE o.o_orderdate >= '1996-01-01'
  AND o.o_orderdate <  '1997-01-01'
GROUP BY n.n_name
ORDER BY revenue DESC;

-- Read-heavy point lookup
SELECT c_custkey, c_name, c_acctbal
FROM customer
WHERE c_mktsegment = 'AUTOMOBILE'
ORDER BY c_acctbal DESC, c_custkey;

-- Write-heavy updates/inserts
UPDATE customer
SET c_acctbal = c_acctbal + 25.00,
    c_mktsegment = 'BUILDING'
WHERE c_custkey = 1001;

INSERT INTO orders (
    o_orderkey, o_custkey, o_orderstatus, o_totalprice, o_orderdate,
    o_orderpriority, o_clerk, o_shippriority, o_comment
) VALUES (
    9999901, 1001, 'O', 120.00, CURRENT_DATE,
    '1-URGENT', 'Clerk#009999901', 0, 'usage sample'
);
