CREATE TABLE regions (
    region_id NUMBER PRIMARY KEY,
    region_name VARCHAR2(50),
    country VARCHAR2(50)
);

CREATE TABLE customers (
    customer_id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    email VARCHAR2(100),
    region_id NUMBER,
    CONSTRAINT customer_region_fk FOREIGN KEY (region_id) REFERENCES regions(region_id) ON DELETE CASCADE
);

CREATE TABLE order_status (
    status_id NUMBER PRIMARY KEY,
    status_name VARCHAR2(50)
);

CREATE TABLE orders (
    order_id NUMBER PRIMARY KEY,
    customer_id NUMBER,
    order_date DATE,
    status_id NUMBER,
    CONSTRAINT orders_customer_fk FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
    CONSTRAINT orders_status_fk FOREIGN KEY (status_id) REFERENCES order_status(status_id) ON DELETE CASCADE
);

CREATE TABLE categories (
    category_id NUMBER PRIMARY KEY,
    category_name VARCHAR2(100)
);

CREATE TABLE locations (
    location_id NUMBER PRIMARY KEY,
    city VARCHAR2(100),
    country VARCHAR2(50)
);

CREATE TABLE suppliers (
    supplier_id NUMBER PRIMARY KEY,
    supplier_name VARCHAR2(100),
    location_id NUMBER,
    CONSTRAINT supplier_location_fk FOREIGN KEY (location_id) REFERENCES locations(location_id) ON DELETE CASCADE
);

CREATE TABLE products (
    product_id NUMBER PRIMARY KEY,
    product_name VARCHAR2(100),
    category_id NUMBER,
    supplier_id NUMBER,
    CONSTRAINT product_category_fk FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE CASCADE,
    CONSTRAINT product_supplier_fk FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id) ON DELETE CASCADE
);


CREATE TABLE order_items (
    order_item_id NUMBER PRIMARY KEY,
    order_id NUMBER,
    product_id NUMBER,
    quantity NUMBER,
    unit_price NUMBER(10,2),
    CONSTRAINT item_order_fk FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT item_product_fk FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);


CREATE TABLE shipping (
    shipping_id NUMBER PRIMARY KEY,
    order_id NUMBER,
    carrier_name VARCHAR2(100),
    tracking_number VARCHAR2(100),
    shipped_date DATE,
    delivery_date DATE,
    CONSTRAINT shipping_order_fk FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);

-- regions (6 rows)
INSERT INTO regions VALUES (1, 'North America', 'USA');
INSERT INTO regions VALUES (2, 'Europe', 'Germany');
INSERT INTO regions VALUES (3, 'Asia Pacific', 'India');
INSERT INTO regions VALUES (4, 'Latin America', 'Brazil');
INSERT INTO regions VALUES (5, 'Middle East', 'UAE');
INSERT INTO regions VALUES (6, 'Oceania', 'Australia');

-- customers (25 rows)
INSERT INTO customers VALUES (1, 'Alice Johnson', 'alice.johnson@example.com', 6);
INSERT INTO customers VALUES (2, 'Bob Smith', 'bob.smith@example.com', 1);
INSERT INTO customers VALUES (3, 'Carla Gomez', 'carla.gomez@example.com', 1);
INSERT INTO customers VALUES (4, 'david lee', NULL, 6);
INSERT INTO customers VALUES (5, 'Emma Brown', 'emma.brown@example.com', 3);
INSERT INTO customers VALUES (6, 'Farhan Ali', 'farhan.ali@example.com', 2);
INSERT INTO customers VALUES (7, NULL, 'grace.kim@example.com', 2);
INSERT INTO customers VALUES (8, 'Hiro Tanaka', 'hiro.tanaka@example.com', 2);
INSERT INTO customers VALUES (9, 'Isabel Cruz', 'isabel.cruz@example.com', NULL);
INSERT INTO customers VALUES (10, 'Jack Wilson', 'jack.wilson@example.com', 1);
INSERT INTO customers VALUES (11, 'Kavya Rao', 'kavya.rao@example.com', 6);
INSERT INTO customers VALUES (12, 'Liam OBrien', NULL, 6);
INSERT INTO customers VALUES (13, 'Maria Silva', 'maria.silva@example.com', 5);
INSERT INTO customers VALUES (14, 'Noah Davis', 'noah.davis@example.com', 1);
INSERT INTO customers VALUES (15, NULL, 'olivia.martin@example.com', 5);
INSERT INTO customers VALUES (16, 'Priya Nair', 'priya.nair@example.com', 4);
INSERT INTO customers VALUES (17, 'Quentin Blake', 'quentin.blake@example.com', 1);
INSERT INTO customers VALUES (18, 'Rahul Verma', 'rahul.verma@example.com', 1);
INSERT INTO customers VALUES (19, 'Sara Khan', 'sara.khan@example.com', NULL);
INSERT INTO customers VALUES (20, 'Tom Hardy', 'tom.hardy@example.com', 2);
INSERT INTO customers VALUES (21, 'Uma Iyer', 'uma.iyer@example.com', 2);
INSERT INTO customers VALUES (22, NULL, 'victor.hugo@example.com', 5);
INSERT INTO customers VALUES (23, 'Wendy Chen', 'wendy.chen@example.com', 5);
INSERT INTO customers VALUES (24, 'Xavier Lopez', 'xavier.lopez@example.com', 1);
INSERT INTO customers VALUES (25, 'Yara Haddad', 'yara.haddad@example.com', 5);

-- order_status (5 rows)
INSERT INTO order_status VALUES (1, 'Pending');
INSERT INTO order_status VALUES (2, 'Processing');
INSERT INTO order_status VALUES (3, 'Shipped');
INSERT INTO order_status VALUES (4, 'Delivered');
INSERT INTO order_status VALUES (5, 'Cancelled');

-- categories (6 rows)
INSERT INTO categories VALUES (1, 'Electronics');
INSERT INTO categories VALUES (2, 'Furniture');
INSERT INTO categories VALUES (3, 'Clothing');
INSERT INTO categories VALUES (4, 'Grocery');
INSERT INTO categories VALUES (5, 'Toys');
INSERT INTO categories VALUES (6, 'Books');

-- locations (8 rows)
INSERT INTO locations VALUES (1, 'Austin', 'USA');
INSERT INTO locations VALUES (2, 'Berlin', 'Germany');
INSERT INTO locations VALUES (3, 'Mumbai', 'India');
INSERT INTO locations VALUES (4, 'Shenzhen', 'China');
INSERT INTO locations VALUES (5, 'Sao Paulo', 'Brazil');
INSERT INTO locations VALUES (6, 'Dubai', 'UAE');
INSERT INTO locations VALUES (7, 'Sydney', 'Australia');
INSERT INTO locations VALUES (8, 'Toronto', NULL);

-- suppliers (10 rows)
INSERT INTO suppliers VALUES (1, 'TechSource Ltd', 4);
INSERT INTO suppliers VALUES (2, 'EuroFurnish GmbH', 2);
INSERT INTO suppliers VALUES (3, 'Textile Hub', 3);
INSERT INTO suppliers VALUES (4, 'FreshFarms Inc', 1);
INSERT INTO suppliers VALUES (5, 'ToyWorld Co', 4);
INSERT INTO suppliers VALUES (6, 'BookBarn', 8);
INSERT INTO suppliers VALUES (7, 'Andes Traders', 5);
INSERT INTO suppliers VALUES (8, 'Gulf Supplies', 6);
INSERT INTO suppliers VALUES (9, 'Outback Goods', 7);
INSERT INTO suppliers VALUES (10, 'Unknown Vendor', NULL);

-- products (20 rows)
INSERT INTO products VALUES (1, 'Laptop', 1, 1);
INSERT INTO products VALUES (2, 'Smartphone', 1, 1);
INSERT INTO products VALUES (3, 'Headphones', 1, NULL);
INSERT INTO products VALUES (4, 'Office Chair', 2, 2);
INSERT INTO products VALUES (5, 'Dining Table', 2, 2);
INSERT INTO products VALUES (6, 'T-Shirt', 3, 3);
INSERT INTO products VALUES (7, 'Jeans', 3, 3);
INSERT INTO products VALUES (8, 'Jacket', 3, 9);
INSERT INTO products VALUES (9, 'Rice 5kg', 4, 4);
INSERT INTO products VALUES (10, 'Olive Oil', 4, 7);
INSERT INTO products VALUES (11, 'Lego Set', 5, 5);
INSERT INTO products VALUES (12, 'Puzzle', 5, 5);
INSERT INTO products VALUES (13, 'Doll House', 5, 8);
INSERT INTO products VALUES (14, 'Novel', 6, 6);
INSERT INTO products VALUES (15, 'Cookbook', 6, 6);
INSERT INTO products VALUES (16, 'Textbook', 6, 6);
INSERT INTO products VALUES (17, 'Monitor', 1, 1);
INSERT INTO products VALUES (18, 'Bookshelf', 2, 2);
INSERT INTO products VALUES (19, 'Coffee Beans', 4, 7);
INSERT INTO products VALUES (20, 'Mystery Gadget', 1, 10);

-- orders (40 rows)
INSERT INTO orders VALUES (1, 21, DATE '2025-04-16', 4);
INSERT INTO orders VALUES (2, 8, DATE '2025-10-11', 4);
INSERT INTO orders VALUES (3, 9, DATE '2025-08-22', 4);
INSERT INTO orders VALUES (4, 6, DATE '2025-01-08', 5);
INSERT INTO orders VALUES (5, 9, DATE '2025-08-09', 3);
INSERT INTO orders VALUES (6, 25, DATE '2025-12-31', 2);
INSERT INTO orders VALUES (7, 3, DATE '2025-01-01', 1);
INSERT INTO orders VALUES (8, 12, DATE '2025-07-18', 1);
INSERT INTO orders VALUES (9, 9, DATE '2025-06-30', 4);
INSERT INTO orders VALUES (10, 15, DATE '2025-01-27', 4);
INSERT INTO orders VALUES (11, 13, DATE '2025-10-06', NULL);
INSERT INTO orders VALUES (12, 10, DATE '2025-02-14', 4);
INSERT INTO orders VALUES (13, 12, DATE '2025-11-22', 4);
INSERT INTO orders VALUES (14, 23, DATE '2025-10-27', 2);
INSERT INTO orders VALUES (15, 22, DATE '2025-02-09', 1);
INSERT INTO orders VALUES (16, 10, DATE '2025-05-01', 5);
INSERT INTO orders VALUES (17, 8, DATE '2025-02-14', 5);
INSERT INTO orders VALUES (18, 9, DATE '2025-02-25', 4);
INSERT INTO orders VALUES (19, 12, DATE '2025-08-25', 4);
INSERT INTO orders VALUES (20, 12, DATE '2025-03-29', 3);
INSERT INTO orders VALUES (21, 9, DATE '2025-04-22', 4);
INSERT INTO orders VALUES (22, 21, DATE '2025-02-10', 4);
INSERT INTO orders VALUES (23, 24, DATE '2025-04-02', 4);
INSERT INTO orders VALUES (24, 15, DATE '2025-05-10', 2);
INSERT INTO orders VALUES (25, 21, DATE '2025-07-18', 3);
INSERT INTO orders VALUES (26, 22, DATE '2025-10-17', 2);
INSERT INTO orders VALUES (27, 25, DATE '2025-06-20', 5);
INSERT INTO orders VALUES (28, 2, DATE '2025-02-02', 2);
INSERT INTO orders VALUES (29, 9, DATE '2025-06-15', 4);
INSERT INTO orders VALUES (30, 19, DATE '2025-02-07', 2);
INSERT INTO orders VALUES (31, 21, DATE '2025-06-15', 2);
INSERT INTO orders VALUES (32, 21, DATE '2025-09-17', 4);
INSERT INTO orders VALUES (33, 9, DATE '2025-08-27', 2);
INSERT INTO orders VALUES (34, 24, DATE '2025-03-17', 2);
INSERT INTO orders VALUES (35, 9, DATE '2025-10-19', 4);
INSERT INTO orders VALUES (36, 19, DATE '2025-10-31', 4);
INSERT INTO orders VALUES (37, 8, DATE '2025-07-28', 3);
INSERT INTO orders VALUES (38, 16, DATE '2025-03-16', 4);
INSERT INTO orders VALUES (39, 2, DATE '2025-02-20', 5);
INSERT INTO orders VALUES (40, 21, DATE '2025-03-02', 2);

-- order_items (50 rows)
INSERT INTO order_items VALUES (1, 1, 14, 25, 99.97);
INSERT INTO order_items VALUES (2, 2, 20, 15, 796.03);
INSERT INTO order_items VALUES (3, 3, 1, 50, 1082.48);
INSERT INTO order_items VALUES (4, 3, 18, 10, 1154.06);
INSERT INTO order_items VALUES (5, 4, 4, 11, 654.97);
INSERT INTO order_items VALUES (6, 5, 1, 10, 1457.97);
INSERT INTO order_items VALUES (7, 6, 17, 2, 1306.43);
INSERT INTO order_items VALUES (8, 7, 17, 25, 302.37);
INSERT INTO order_items VALUES (9, 8, 6, NULL, 1430.48);
INSERT INTO order_items VALUES (10, 9, 1, 25, NULL);
INSERT INTO order_items VALUES (11, 9, 1, 2, 1394.0);
INSERT INTO order_items VALUES (12, 10, 8, 1, 365.1);
INSERT INTO order_items VALUES (13, 11, 3, 2, 1099.2);
INSERT INTO order_items VALUES (14, 11, 3, 20, 1149.92);
INSERT INTO order_items VALUES (15, 12, 16, 10, 251.86);
INSERT INTO order_items VALUES (16, 13, 20, 11, 1446.72);
INSERT INTO order_items VALUES (17, 13, 18, 5, 1070.86);
INSERT INTO order_items VALUES (18, 14, 12, 15, 1349.92);
INSERT INTO order_items VALUES (19, 15, 4, 5, 340.92);
INSERT INTO order_items VALUES (20, 16, 1, 25, 833.11);
INSERT INTO order_items VALUES (21, 17, 8, 1, 111.13);
INSERT INTO order_items VALUES (22, 17, 2, 5, 105.76);
INSERT INTO order_items VALUES (23, 18, 11, 2, 773.66);
INSERT INTO order_items VALUES (24, 19, 16, 5, 811.15);
INSERT INTO order_items VALUES (25, 20, 19, 25, 711.64);
INSERT INTO order_items VALUES (26, 20, 16, 12, 289.66);
INSERT INTO order_items VALUES (27, 21, 14, 11, 638.25);
INSERT INTO order_items VALUES (28, 22, 2, 50, 981.92);
INSERT INTO order_items VALUES (29, 23, 4, 1, 606.92);
INSERT INTO order_items VALUES (30, 23, 11, 2, 376.74);
INSERT INTO order_items VALUES (31, 24, 18, 15, 214.57);
INSERT INTO order_items VALUES (32, 25, 9, 15, 378.46);
INSERT INTO order_items VALUES (33, 26, 15, 20, 151.37);
INSERT INTO order_items VALUES (34, 27, 18, 1, 1453.65);
INSERT INTO order_items VALUES (35, 27, 8, 3, 612.59);
INSERT INTO order_items VALUES (36, 28, 7, 12, 1354.15);
INSERT INTO order_items VALUES (37, 29, 13, 1, 1478.04);
INSERT INTO order_items VALUES (38, 30, 15, 10, 637.4);
INSERT INTO order_items VALUES (39, 31, 18, 50, 1079.02);
INSERT INTO order_items VALUES (40, 31, 5, 5, 448.58);
INSERT INTO order_items VALUES (41, 32, 19, 20, 96.13);
INSERT INTO order_items VALUES (42, 33, 2, 1, 878.35);
INSERT INTO order_items VALUES (43, 34, 17, 3, 90.03);
INSERT INTO order_items VALUES (44, 34, 17, 2, 1277.76);
INSERT INTO order_items VALUES (45, 35, 20, 2, 1014.44);
INSERT INTO order_items VALUES (46, 36, 13, 2, 1412.69);
INSERT INTO order_items VALUES (47, 37, 8, 25, 893.81);
INSERT INTO order_items VALUES (48, 37, 20, 2, 631.74);
INSERT INTO order_items VALUES (49, 38, 19, 20, 477.97);
INSERT INTO order_items VALUES (50, 38, 9, 5, 1006.24);

-- shipping (28 rows)
INSERT INTO shipping VALUES (1, 1, 'Maersk', 'TRK100037', DATE '2025-04-17', DATE '2025-04-21');
INSERT INTO shipping VALUES (2, 3, 'Maersk', 'TRK100074', DATE '2025-08-22', DATE '2025-08-28');
INSERT INTO shipping VALUES (3, 4, NULL, 'TRK100111', DATE '2025-01-09', DATE '2025-01-17');
INSERT INTO shipping VALUES (4, 5, 'DHL', 'TRK100148', DATE '2025-08-09', DATE '2025-08-14');
INSERT INTO shipping VALUES (5, 6, 'Maersk', 'TRK100185', DATE '2025-12-31', NULL);
INSERT INTO shipping VALUES (6, 7, 'UPS', 'TRK100222', DATE '2025-01-01', DATE '2025-01-06');
INSERT INTO shipping VALUES (7, 8, 'UPS', NULL, DATE '2025-07-20', DATE '2025-07-23');
INSERT INTO shipping VALUES (8, 9, 'UPS', 'TRK100296', DATE '2025-06-30', DATE '2025-07-09');
INSERT INTO shipping VALUES (9, 10, NULL, 'TRK100333', DATE '2025-01-29', DATE '2025-02-04');
INSERT INTO shipping VALUES (10, 12, 'BlueDart', 'TRK100370', DATE '2025-02-14', DATE '2025-02-17');
INSERT INTO shipping VALUES (11, 14, 'DHL', 'TRK100407', DATE '2025-10-28', DATE '2025-10-29');
INSERT INTO shipping VALUES (12, 15, 'UPS', 'TRK100444', DATE '2025-02-10', NULL);
INSERT INTO shipping VALUES (13, 17, 'BlueDart', 'TRK100481', DATE '2025-02-14', DATE '2025-02-17');
INSERT INTO shipping VALUES (14, 18, 'BlueDart', 'TRK100518', DATE '2025-02-27', DATE '2025-02-28');
INSERT INTO shipping VALUES (15, 19, 'DHL', NULL, DATE '2025-08-27', DATE '2025-08-27');
INSERT INTO shipping VALUES (16, 20, 'FedEx', 'TRK100592', DATE '2025-03-29', DATE '2025-04-01');
INSERT INTO shipping VALUES (17, 21, NULL, 'TRK100629', DATE '2025-04-24', DATE '2025-04-24');
INSERT INTO shipping VALUES (18, 22, 'FedEx', 'TRK100666', DATE '2025-02-12', DATE '2025-02-15');
INSERT INTO shipping VALUES (19, 24, 'DHL', 'TRK100703', DATE '2025-05-11', DATE '2025-05-14');
INSERT INTO shipping VALUES (20, 26, 'DHL', 'TRK100740', DATE '2025-10-18', NULL);
INSERT INTO shipping VALUES (21, 28, 'FedEx', 'TRK100777', DATE '2025-02-03', DATE '2025-02-07');
INSERT INTO shipping VALUES (22, 30, 'UPS', 'TRK100814', DATE '2025-02-09', DATE '2025-02-10');
INSERT INTO shipping VALUES (23, 32, 'Maersk', 'TRK100851', DATE '2025-09-19', DATE '2025-09-24');
INSERT INTO shipping VALUES (24, 34, 'FedEx', 'TRK100888', DATE '2025-03-19', DATE '2025-03-21');
INSERT INTO shipping VALUES (25, 36, 'BlueDart', 'TRK100925', DATE '2025-10-31', DATE '2025-11-04');
INSERT INTO shipping VALUES (26, 37, 'UPS', 'TRK100962', NULL, NULL);
INSERT INTO shipping VALUES (27, 38, 'FedEx', 'TRK100999', DATE '2025-03-17', DATE '2025-03-25');
INSERT INTO shipping VALUES (28, 40, 'DHL', 'TRK101036', DATE '2025-03-03', DATE '2025-03-06');

COMMIT;




CREATE TABLE rpt_global_sales_fulfillment AS
WITH sales_transform AS (
    SELECT 
        od.order_id || '-' || oi.order_item_id as transaction_id,
        NVL(UPPER(cu.name), 'UNKNOWN') as customer_name,
        re.region_name as customer_region,
        TO_NUMBER(TO_CHAR(od.order_date, 'YYYYMMDD')) as order_date_key,
        ct.category_name as product_category,
        lo.country as supplier_country,
        os.status_name as order_status,
        CAST(CASE 
            WHEN oi.quantity > 10 THEN (oi.quantity * oi.unit_price) * 0.95
            ELSE (oi.quantity * oi.unit_price)
        END AS NUMBER(12,2)) as total_revenue,
        NVL(sh.carrier_name, 'PENDING ASSIGNMENT') as shipping_carrier,
        CASE 
            WHEN (trunc(sh.delivery_date) - trunc(od.order_date)) <= 5 THEN TRUE 
            ELSE FALSE 
        END AS delivery_sla_met
    FROM orders od
    INNER JOIN order_items oi
        ON od.order_id = oi.order_id
    LEFT JOIN customers cu
        ON od.customer_id = cu.customer_id
    LEFT JOIN regions re
        ON cu.region_id = re.region_id
    LEFT JOIN products pd
        ON oi.product_id = pd.product_id
    LEFT JOIN categories ct
        ON pd.category_id = ct.category_id
    LEFT JOIN suppliers sup
        ON pd.supplier_id = sup.supplier_id
    LEFT JOIN locations lo
        ON sup.location_id = lo.location_id
    LEFT JOIN order_status os
        ON od.status_id = os.status_id
    LEFT JOIN shipping sh
        ON od.order_id = sh.order_id
)
SELECT * FROM sales_transform;




desc rpt_global_sales_fulfillment;
SELECT * FROM rpt_global_sales_fulfillment;

 

