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

