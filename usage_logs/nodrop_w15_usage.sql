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

