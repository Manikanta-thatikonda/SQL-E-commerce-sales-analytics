-- ==============================================================
-- E-COMMERCE SALES ANALYTICS - SQL MINI PROJECT
-- Original project created as a reference-style SQL practice project
-- Database: E_Commerce_Sales
-- ==============================================================

-- ==============================================================
-- SETUP: Create and load the project database
-- Run this complete file in MySQL Workbench / DBeaver.
-- It creates the database, tables, sample data, and practice questions.
-- ==============================================================

CREATE DATABASE IF NOT EXISTS E_Commerce_Sales;
USE E_Commerce_Sales;

-- ==============================================================
-- SCHEMA
-- ==============================================================

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    city VARCHAR(80),
    join_date DATE
) ENGINE=INNODB DEFAULT CHARSET=UTF8MB4;

CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(120) NOT NULL,
    category VARCHAR(80) NOT NULL,
    price DECIMAL(10,2) NOT NULL
) ENGINE=INNODB DEFAULT CHARSET=UTF8MB4;

CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_status VARCHAR(30) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
) ENGINE=INNODB DEFAULT CHARSET=UTF8MB4;

CREATE TABLE IF NOT EXISTS order_items (
    item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=INNODB DEFAULT CHARSET=UTF8MB4;

CREATE TABLE IF NOT EXISTS payments (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(40),
    payment_status VARCHAR(30),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
) ENGINE=INNODB DEFAULT CHARSET=UTF8MB4;

CREATE TABLE IF NOT EXISTS reviews (
    review_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    rating INT NOT NULL,
    review_text VARCHAR(255),
    review_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=INNODB DEFAULT CHARSET=UTF8MB4;

-- ==============================================================
-- DATA: CUSTOMERS
-- ==============================================================
INSERT INTO customers VALUES (1, 'Arjun_1', 'arjun_1@example.com', 'Hyderabad', '2024-10-08');
INSERT INTO customers VALUES (2, 'Manoj_2', 'manoj_2@example.com', 'Mumbai', '2024-05-22');
INSERT INTO customers VALUES (3, 'Arjun_3', 'arjun_3@example.com', 'Visakhapatnam', '2024-03-30');
INSERT INTO customers VALUES (4, 'Neha_4', 'neha_4@example.com', 'Kolkata', '2024-02-02');
INSERT INTO customers VALUES (5, 'Aarav_5', 'aarav_5@example.com', 'Bengaluru', '2024-08-11');
INSERT INTO customers VALUES (6, 'Manoj_6', 'manoj_6@example.com', 'Visakhapatnam', '2025-09-08');
INSERT INTO customers VALUES (7, 'Aarav_7', 'aarav_7@example.com', 'Visakhapatnam', '2024-07-22');
INSERT INTO customers VALUES (8, 'Pooja_8', 'pooja_8@example.com', 'Kolkata', '2024-08-13');
INSERT INTO customers VALUES (9, 'Sneha_9', 'sneha_9@example.com', 'Coimbatore', '2024-10-11');
INSERT INTO customers VALUES (10, 'Aarav_10', 'aarav_10@example.com', 'Chennai', '2025-03-08');
INSERT INTO customers VALUES (11, 'Ananya_11', 'ananya_11@example.com', 'Pune', '2024-06-08');
INSERT INTO customers VALUES (12, 'Rohit_12', 'rohit_12@example.com', 'Delhi', '2024-04-14');
INSERT INTO customers VALUES (13, 'Aditya_13', 'aditya_13@example.com', 'Kolkata', '2024-04-09');
INSERT INTO customers VALUES (14, 'Diya_14', 'diya_14@example.com', 'Delhi', '2025-09-10');
INSERT INTO customers VALUES (15, 'Vikram_15', 'vikram_15@example.com', 'Hyderabad', '2025-04-15');
INSERT INTO customers VALUES (16, 'Pooja_16', 'pooja_16@example.com', 'Bengaluru', '2025-01-22');
INSERT INTO customers VALUES (17, 'Aditya_17', 'aditya_17@example.com', 'Visakhapatnam', '2024-10-27');
INSERT INTO customers VALUES (18, 'Riya_18', 'riya_18@example.com', 'Delhi', '2025-08-14');
INSERT INTO customers VALUES (19, 'Rohit_19', 'rohit_19@example.com', 'Bengaluru', '2024-02-16');
INSERT INTO customers VALUES (20, 'Manoj_20', 'manoj_20@example.com', 'Pune', '2024-03-22');
INSERT INTO customers VALUES (21, 'Manoj_21', 'manoj_21@example.com', 'Bengaluru', '2025-01-24');
INSERT INTO customers VALUES (22, 'Vikram_22', 'vikram_22@example.com', 'Vijayawada', '2025-10-12');
INSERT INTO customers VALUES (23, 'Diya_23', 'diya_23@example.com', 'Chennai', '2025-01-14');
INSERT INTO customers VALUES (24, 'Diya_24', 'diya_24@example.com', 'Mumbai', '2024-09-30');
INSERT INTO customers VALUES (25, 'Aditya_25', 'aditya_25@example.com', 'Coimbatore', '2025-10-12');
INSERT INTO customers VALUES (26, 'Kiran_26', 'kiran_26@example.com', 'Visakhapatnam', '2024-09-07');
INSERT INTO customers VALUES (27, 'Kiran_27', 'kiran_27@example.com', 'Vijayawada', '2025-01-23');
INSERT INTO customers VALUES (28, 'Vikram_28', 'vikram_28@example.com', 'Visakhapatnam', '2024-08-12');
INSERT INTO customers VALUES (29, 'Ananya_29', 'ananya_29@example.com', 'Hyderabad', '2024-08-22');
INSERT INTO customers VALUES (30, 'Vivaan_30', 'vivaan_30@example.com', 'Delhi', '2025-02-14');
INSERT INTO customers VALUES (31, 'Vikram_31', 'vikram_31@example.com', 'Bengaluru', '2024-08-04');
INSERT INTO customers VALUES (32, 'Neha_32', 'neha_32@example.com', 'Delhi', '2024-08-05');
INSERT INTO customers VALUES (33, 'Meera_33', 'meera_33@example.com', 'Kolkata', '2025-04-14');
INSERT INTO customers VALUES (34, 'Rahul_34', 'rahul_34@example.com', 'Pune', '2024-05-22');
INSERT INTO customers VALUES (35, 'Manoj_35', 'manoj_35@example.com', 'Visakhapatnam', '2025-07-05');
INSERT INTO customers VALUES (36, 'Vikram_36', 'vikram_36@example.com', 'Coimbatore', '2025-03-14');
INSERT INTO customers VALUES (37, 'Neha_37', 'neha_37@example.com', 'Kolkata', '2025-01-05');
INSERT INTO customers VALUES (38, 'Manoj_38', 'manoj_38@example.com', 'Chennai', '2025-06-05');
INSERT INTO customers VALUES (39, 'Meera_39', 'meera_39@example.com', 'Bengaluru', '2024-02-18');
INSERT INTO customers VALUES (40, 'Arjun_40', 'arjun_40@example.com', 'Chennai', '2025-10-04');
INSERT INTO customers VALUES (41, 'Kiran_41', 'kiran_41@example.com', 'Kolkata', '2025-09-02');
INSERT INTO customers VALUES (42, 'Aditya_42', 'aditya_42@example.com', 'Kolkata', '2025-01-25');
INSERT INTO customers VALUES (43, 'Riya_43', 'riya_43@example.com', 'Vijayawada', '2025-06-25');
INSERT INTO customers VALUES (44, 'Vikram_44', 'vikram_44@example.com', 'Visakhapatnam', '2024-01-12');
INSERT INTO customers VALUES (45, 'Arjun_45', 'arjun_45@example.com', 'Visakhapatnam', '2024-09-30');
INSERT INTO customers VALUES (46, 'Ananya_46', 'ananya_46@example.com', 'Bengaluru', '2024-10-27');
INSERT INTO customers VALUES (47, 'Priya_47', 'priya_47@example.com', 'Chennai', '2025-04-09');
INSERT INTO customers VALUES (48, 'Aarav_48', 'aarav_48@example.com', 'Pune', '2025-05-27');
INSERT INTO customers VALUES (49, 'Kiran_49', 'kiran_49@example.com', 'Visakhapatnam', '2024-04-18');
INSERT INTO customers VALUES (50, 'Sanjay_50', 'sanjay_50@example.com', 'Visakhapatnam', '2025-09-15');

-- ==============================================================
-- DATA: PRODUCTS
-- ==============================================================
INSERT INTO products VALUES (1, 'Wireless Headphones', 'Electronics', 2499.00);
INSERT INTO products VALUES (2, 'Bluetooth Speaker', 'Electronics', 1899.00);
INSERT INTO products VALUES (3, 'Smart Watch', 'Electronics', 3299.00);
INSERT INTO products VALUES (4, 'USB-C Fast Charger', 'Electronics', 999.00);
INSERT INTO products VALUES (5, 'Laptop Backpack', 'Fashion', 1599.00);
INSERT INTO products VALUES (6, 'Running Shoes', 'Sports', 2799.00);
INSERT INTO products VALUES (7, 'Cotton T-Shirt', 'Fashion', 699.00);
INSERT INTO products VALUES (8, 'Denim Jeans', 'Fashion', 1799.00);
INSERT INTO products VALUES (9, 'Coffee Maker', 'Home', 3499.00);
INSERT INTO products VALUES (10, 'Table Lamp', 'Home', 1299.00);
INSERT INTO products VALUES (11, 'Air Fryer', 'Home', 4999.00);
INSERT INTO products VALUES (12, 'Face Wash', 'Beauty', 499.00);
INSERT INTO products VALUES (13, 'Sunscreen', 'Beauty', 699.00);
INSERT INTO products VALUES (14, 'Yoga Mat', 'Sports', 899.00);
INSERT INTO products VALUES (15, 'Dumbbell Set', 'Sports', 2199.00);
INSERT INTO products VALUES (16, 'Mechanical Keyboard', 'Electronics', 4499.00);
INSERT INTO products VALUES (17, 'Gaming Mouse', 'Electronics', 1499.00);
INSERT INTO products VALUES (18, 'Hoodie', 'Fashion', 1999.00);
INSERT INTO products VALUES (19, 'Water Bottle', 'Sports', 799.00);
INSERT INTO products VALUES (20, 'Bedsheet Set', 'Home', 1599.00);

-- ==============================================================
-- DATA: ORDERS
-- ==============================================================
INSERT INTO orders VALUES (1, 13, '2025-03-20', 'Delivered');
INSERT INTO orders VALUES (2, 8, '2025-07-05', 'Delivered');
INSERT INTO orders VALUES (3, 5, '2025-09-30', 'Delivered');
INSERT INTO orders VALUES (4, 46, '2025-06-09', 'Shipped');
INSERT INTO orders VALUES (5, 36, '2025-04-28', 'Cancelled');
INSERT INTO orders VALUES (6, 5, '2025-01-17', 'Delivered');
INSERT INTO orders VALUES (7, 9, '2025-10-20', 'Cancelled');
INSERT INTO orders VALUES (8, 23, '2025-08-05', 'Shipped');
INSERT INTO orders VALUES (9, 13, '2025-04-08', 'Cancelled');
INSERT INTO orders VALUES (10, 29, '2025-10-09', 'Delivered');
INSERT INTO orders VALUES (11, 27, '2025-09-06', 'Shipped');
INSERT INTO orders VALUES (12, 25, '2025-05-16', 'Shipped');
INSERT INTO orders VALUES (13, 4, '2025-10-24', 'Cancelled');
INSERT INTO orders VALUES (14, 31, '2025-09-15', 'Cancelled');
INSERT INTO orders VALUES (15, 5, '2025-11-01', 'Delivered');
INSERT INTO orders VALUES (16, 16, '2025-05-16', 'Shipped');
INSERT INTO orders VALUES (17, 30, '2025-11-15', 'Cancelled');
INSERT INTO orders VALUES (18, 17, '2025-03-09', 'Delivered');
INSERT INTO orders VALUES (19, 1, '2025-12-08', 'Cancelled');
INSERT INTO orders VALUES (20, 18, '2025-05-25', 'Cancelled');
INSERT INTO orders VALUES (21, 32, '2025-05-09', 'Delivered');
INSERT INTO orders VALUES (22, 36, '2025-12-28', 'Shipped');
INSERT INTO orders VALUES (23, 28, '2025-03-07', 'Delivered');
INSERT INTO orders VALUES (24, 11, '2025-04-01', 'Shipped');
INSERT INTO orders VALUES (25, 18, '2025-03-23', 'Delivered');
INSERT INTO orders VALUES (26, 22, '2025-05-23', 'Delivered');
INSERT INTO orders VALUES (27, 7, '2025-11-02', 'Shipped');
INSERT INTO orders VALUES (28, 17, '2025-01-23', 'Shipped');
INSERT INTO orders VALUES (29, 5, '2025-12-07', 'Delivered');
INSERT INTO orders VALUES (30, 37, '2025-06-04', 'Shipped');
INSERT INTO orders VALUES (31, 29, '2025-12-12', 'Delivered');
INSERT INTO orders VALUES (32, 30, '2025-08-01', 'Cancelled');
INSERT INTO orders VALUES (33, 10, '2025-12-02', 'Delivered');
INSERT INTO orders VALUES (34, 4, '2025-10-13', 'Delivered');
INSERT INTO orders VALUES (35, 21, '2025-08-15', 'Cancelled');
INSERT INTO orders VALUES (36, 41, '2025-05-22', 'Cancelled');
INSERT INTO orders VALUES (37, 18, '2025-06-21', 'Delivered');
INSERT INTO orders VALUES (38, 49, '2025-10-22', 'Shipped');
INSERT INTO orders VALUES (39, 15, '2025-09-07', 'Delivered');
INSERT INTO orders VALUES (40, 2, '2025-07-21', 'Cancelled');
INSERT INTO orders VALUES (41, 14, '2025-08-21', 'Delivered');
INSERT INTO orders VALUES (42, 15, '2025-11-29', 'Delivered');
INSERT INTO orders VALUES (43, 39, '2025-02-28', 'Delivered');
INSERT INTO orders VALUES (44, 38, '2025-12-20', 'Delivered');
INSERT INTO orders VALUES (45, 23, '2025-09-30', 'Shipped');
INSERT INTO orders VALUES (46, 41, '2025-08-24', 'Delivered');
INSERT INTO orders VALUES (47, 6, '2025-05-23', 'Shipped');
INSERT INTO orders VALUES (48, 2, '2025-09-11', 'Delivered');
INSERT INTO orders VALUES (49, 39, '2025-12-26', 'Delivered');
INSERT INTO orders VALUES (50, 2, '2025-02-17', 'Delivered');
INSERT INTO orders VALUES (51, 23, '2025-08-06', 'Cancelled');
INSERT INTO orders VALUES (52, 47, '2025-04-09', 'Delivered');
INSERT INTO orders VALUES (53, 39, '2025-05-25', 'Delivered');
INSERT INTO orders VALUES (54, 3, '2025-01-28', 'Cancelled');
INSERT INTO orders VALUES (55, 31, '2025-08-14', 'Delivered');
INSERT INTO orders VALUES (56, 41, '2025-12-18', 'Delivered');
INSERT INTO orders VALUES (57, 39, '2025-11-13', 'Delivered');
INSERT INTO orders VALUES (58, 17, '2025-12-05', 'Delivered');
INSERT INTO orders VALUES (59, 19, '2025-01-17', 'Delivered');
INSERT INTO orders VALUES (60, 8, '2025-10-06', 'Delivered');
INSERT INTO orders VALUES (61, 32, '2025-08-13', 'Delivered');
INSERT INTO orders VALUES (62, 34, '2025-11-30', 'Shipped');
INSERT INTO orders VALUES (63, 22, '2025-06-14', 'Delivered');
INSERT INTO orders VALUES (64, 21, '2025-05-10', 'Delivered');
INSERT INTO orders VALUES (65, 27, '2025-01-28', 'Delivered');
INSERT INTO orders VALUES (66, 8, '2025-08-25', 'Delivered');
INSERT INTO orders VALUES (67, 22, '2025-09-17', 'Delivered');
INSERT INTO orders VALUES (68, 10, '2025-08-17', 'Cancelled');
INSERT INTO orders VALUES (69, 13, '2025-12-24', 'Delivered');
INSERT INTO orders VALUES (70, 7, '2025-09-27', 'Shipped');
INSERT INTO orders VALUES (71, 17, '2025-06-23', 'Cancelled');
INSERT INTO orders VALUES (72, 3, '2025-11-13', 'Delivered');
INSERT INTO orders VALUES (73, 11, '2025-12-22', 'Delivered');
INSERT INTO orders VALUES (74, 27, '2025-10-17', 'Delivered');
INSERT INTO orders VALUES (75, 32, '2025-10-26', 'Delivered');
INSERT INTO orders VALUES (76, 44, '2025-10-07', 'Delivered');
INSERT INTO orders VALUES (77, 13, '2025-07-16', 'Shipped');
INSERT INTO orders VALUES (78, 19, '2025-12-25', 'Delivered');
INSERT INTO orders VALUES (79, 48, '2025-09-12', 'Delivered');
INSERT INTO orders VALUES (80, 44, '2025-12-04', 'Delivered');
INSERT INTO orders VALUES (81, 11, '2025-05-12', 'Shipped');
INSERT INTO orders VALUES (82, 24, '2025-02-16', 'Shipped');
INSERT INTO orders VALUES (83, 44, '2025-12-11', 'Delivered');
INSERT INTO orders VALUES (84, 8, '2025-03-13', 'Delivered');
INSERT INTO orders VALUES (85, 43, '2025-12-23', 'Cancelled');
INSERT INTO orders VALUES (86, 18, '2025-01-17', 'Delivered');
INSERT INTO orders VALUES (87, 35, '2025-11-27', 'Delivered');
INSERT INTO orders VALUES (88, 43, '2025-04-19', 'Cancelled');
INSERT INTO orders VALUES (89, 37, '2025-04-16', 'Delivered');
INSERT INTO orders VALUES (90, 38, '2025-06-15', 'Delivered');
INSERT INTO orders VALUES (91, 48, '2025-02-02', 'Shipped');
INSERT INTO orders VALUES (92, 3, '2025-12-04', 'Cancelled');
INSERT INTO orders VALUES (93, 32, '2025-12-31', 'Shipped');
INSERT INTO orders VALUES (94, 9, '2025-05-21', 'Cancelled');
INSERT INTO orders VALUES (95, 28, '2025-02-20', 'Delivered');
INSERT INTO orders VALUES (96, 6, '2025-02-13', 'Delivered');
INSERT INTO orders VALUES (97, 39, '2025-06-09', 'Delivered');
INSERT INTO orders VALUES (98, 36, '2025-07-08', 'Delivered');
INSERT INTO orders VALUES (99, 39, '2025-12-03', 'Delivered');
INSERT INTO orders VALUES (100, 12, '2025-03-15', 'Cancelled');
INSERT INTO orders VALUES (101, 30, '2025-06-24', 'Delivered');
INSERT INTO orders VALUES (102, 43, '2025-08-06', 'Shipped');
INSERT INTO orders VALUES (103, 32, '2025-09-27', 'Delivered');
INSERT INTO orders VALUES (104, 19, '2025-06-17', 'Delivered');
INSERT INTO orders VALUES (105, 36, '2025-12-09', 'Delivered');
INSERT INTO orders VALUES (106, 28, '2025-10-21', 'Shipped');
INSERT INTO orders VALUES (107, 28, '2025-02-24', 'Delivered');
INSERT INTO orders VALUES (108, 41, '2025-02-28', 'Cancelled');
INSERT INTO orders VALUES (109, 12, '2025-11-05', 'Delivered');
INSERT INTO orders VALUES (110, 29, '2025-02-04', 'Shipped');
INSERT INTO orders VALUES (111, 30, '2025-08-20', 'Delivered');
INSERT INTO orders VALUES (112, 39, '2025-09-17', 'Shipped');
INSERT INTO orders VALUES (113, 39, '2025-09-01', 'Cancelled');
INSERT INTO orders VALUES (114, 46, '2025-02-13', 'Cancelled');
INSERT INTO orders VALUES (115, 24, '2025-07-10', 'Delivered');
INSERT INTO orders VALUES (116, 10, '2025-06-20', 'Delivered');
INSERT INTO orders VALUES (117, 42, '2025-12-10', 'Shipped');
INSERT INTO orders VALUES (118, 10, '2025-02-09', 'Delivered');
INSERT INTO orders VALUES (119, 10, '2025-03-25', 'Delivered');
INSERT INTO orders VALUES (120, 44, '2025-10-20', 'Shipped');

-- ==============================================================
-- DATA: ORDER ITEMS
-- ==============================================================
INSERT INTO order_items VALUES (1, 1, 18, 3, 1999.00);
INSERT INTO order_items VALUES (2, 2, 2, 1, 1614.15);
INSERT INTO order_items VALUES (3, 3, 16, 3, 4499.00);
INSERT INTO order_items VALUES (4, 4, 12, 2, 499.00);
INSERT INTO order_items VALUES (5, 4, 15, 1, 2199.00);
INSERT INTO order_items VALUES (6, 4, 17, 1, 1424.05);
INSERT INTO order_items VALUES (7, 5, 1, 1, 2499.00);
INSERT INTO order_items VALUES (8, 6, 17, 1, 1424.05);
INSERT INTO order_items VALUES (9, 7, 8, 2, 1799.00);
INSERT INTO order_items VALUES (10, 7, 16, 1, 4499.00);
INSERT INTO order_items VALUES (11, 8, 2, 1, 1709.10);
INSERT INTO order_items VALUES (12, 8, 4, 3, 949.05);
INSERT INTO order_items VALUES (13, 9, 5, 1, 1519.05);
INSERT INTO order_items VALUES (14, 9, 14, 2, 899.00);
INSERT INTO order_items VALUES (15, 10, 18, 1, 1999.00);
INSERT INTO order_items VALUES (16, 11, 13, 1, 699.00);
INSERT INTO order_items VALUES (17, 12, 14, 3, 809.10);
INSERT INTO order_items VALUES (18, 12, 18, 1, 1999.00);
INSERT INTO order_items VALUES (19, 13, 11, 1, 4999.00);
INSERT INTO order_items VALUES (20, 14, 2, 3, 1899.00);
INSERT INTO order_items VALUES (21, 15, 8, 3, 1799.00);
INSERT INTO order_items VALUES (22, 15, 13, 1, 594.15);
INSERT INTO order_items VALUES (23, 15, 4, 3, 949.05);
INSERT INTO order_items VALUES (24, 16, 10, 2, 1234.05);
INSERT INTO order_items VALUES (25, 17, 3, 3, 3299.00);
INSERT INTO order_items VALUES (26, 18, 8, 2, 1709.05);
INSERT INTO order_items VALUES (27, 19, 4, 2, 999.00);
INSERT INTO order_items VALUES (28, 19, 5, 1, 1359.15);
INSERT INTO order_items VALUES (29, 20, 11, 1, 4749.05);
INSERT INTO order_items VALUES (30, 21, 14, 2, 899.00);
INSERT INTO order_items VALUES (31, 22, 1, 3, 2499.00);
INSERT INTO order_items VALUES (32, 22, 4, 3, 999.00);
INSERT INTO order_items VALUES (33, 22, 3, 2, 2804.15);
INSERT INTO order_items VALUES (34, 23, 12, 2, 499.00);
INSERT INTO order_items VALUES (35, 23, 2, 3, 1899.00);
INSERT INTO order_items VALUES (36, 24, 6, 3, 2659.05);
INSERT INTO order_items VALUES (37, 25, 2, 1, 1899.00);
INSERT INTO order_items VALUES (38, 25, 16, 2, 4274.05);
INSERT INTO order_items VALUES (39, 26, 12, 2, 424.15);
INSERT INTO order_items VALUES (40, 26, 17, 2, 1499.00);
INSERT INTO order_items VALUES (41, 27, 11, 3, 4249.15);
INSERT INTO order_items VALUES (42, 27, 14, 1, 809.10);
INSERT INTO order_items VALUES (43, 28, 17, 3, 1499.00);
INSERT INTO order_items VALUES (44, 29, 11, 3, 4749.05);
INSERT INTO order_items VALUES (45, 29, 4, 2, 899.10);
INSERT INTO order_items VALUES (46, 29, 10, 3, 1299.00);
INSERT INTO order_items VALUES (47, 30, 1, 1, 2249.10);
INSERT INTO order_items VALUES (48, 30, 10, 3, 1104.15);
INSERT INTO order_items VALUES (49, 30, 19, 3, 759.05);
INSERT INTO order_items VALUES (50, 31, 16, 2, 3824.15);
INSERT INTO order_items VALUES (51, 31, 6, 3, 2659.05);
INSERT INTO order_items VALUES (52, 31, 3, 1, 3299.00);
INSERT INTO order_items VALUES (53, 32, 13, 2, 629.10);
INSERT INTO order_items VALUES (54, 33, 14, 1, 899.00);
INSERT INTO order_items VALUES (55, 34, 15, 1, 1979.10);
INSERT INTO order_items VALUES (56, 35, 17, 2, 1499.00);
INSERT INTO order_items VALUES (57, 35, 14, 3, 809.10);
INSERT INTO order_items VALUES (58, 35, 18, 2, 1899.05);
INSERT INTO order_items VALUES (59, 36, 8, 2, 1799.00);
INSERT INTO order_items VALUES (60, 36, 9, 3, 3324.05);
INSERT INTO order_items VALUES (61, 37, 3, 1, 2969.10);
INSERT INTO order_items VALUES (62, 37, 5, 3, 1599.00);
INSERT INTO order_items VALUES (63, 37, 19, 2, 719.10);
INSERT INTO order_items VALUES (64, 38, 1, 2, 2249.10);
INSERT INTO order_items VALUES (65, 38, 12, 2, 424.15);
INSERT INTO order_items VALUES (66, 39, 14, 1, 809.10);
INSERT INTO order_items VALUES (67, 39, 16, 1, 4049.10);
INSERT INTO order_items VALUES (68, 40, 1, 1, 2249.10);
INSERT INTO order_items VALUES (69, 40, 3, 1, 3299.00);
INSERT INTO order_items VALUES (70, 40, 14, 2, 809.10);
INSERT INTO order_items VALUES (71, 41, 13, 2, 664.05);
INSERT INTO order_items VALUES (72, 41, 9, 2, 3499.00);
INSERT INTO order_items VALUES (73, 42, 2, 1, 1899.00);
INSERT INTO order_items VALUES (74, 42, 1, 1, 2499.00);
INSERT INTO order_items VALUES (75, 42, 8, 2, 1709.05);
INSERT INTO order_items VALUES (76, 43, 4, 1, 949.05);
INSERT INTO order_items VALUES (77, 43, 19, 2, 719.10);
INSERT INTO order_items VALUES (78, 44, 10, 3, 1104.15);
INSERT INTO order_items VALUES (79, 45, 12, 3, 474.05);
INSERT INTO order_items VALUES (80, 45, 3, 1, 2969.10);
INSERT INTO order_items VALUES (81, 45, 17, 2, 1499.00);
INSERT INTO order_items VALUES (82, 46, 6, 3, 2659.05);
INSERT INTO order_items VALUES (83, 46, 17, 3, 1349.10);
INSERT INTO order_items VALUES (84, 47, 15, 3, 1869.15);
INSERT INTO order_items VALUES (85, 48, 16, 1, 4274.05);
INSERT INTO order_items VALUES (86, 49, 1, 1, 2499.00);
INSERT INTO order_items VALUES (87, 49, 17, 2, 1274.15);
INSERT INTO order_items VALUES (88, 49, 7, 3, 629.10);
INSERT INTO order_items VALUES (89, 50, 13, 3, 699.00);
INSERT INTO order_items VALUES (90, 51, 12, 2, 474.05);
INSERT INTO order_items VALUES (91, 51, 15, 2, 2199.00);
INSERT INTO order_items VALUES (92, 52, 18, 3, 1999.00);
INSERT INTO order_items VALUES (93, 53, 10, 1, 1234.05);
INSERT INTO order_items VALUES (94, 54, 5, 1, 1599.00);
INSERT INTO order_items VALUES (95, 54, 16, 3, 4274.05);
INSERT INTO order_items VALUES (96, 55, 2, 2, 1709.10);
INSERT INTO order_items VALUES (97, 56, 5, 3, 1519.05);
INSERT INTO order_items VALUES (98, 57, 13, 2, 594.15);
INSERT INTO order_items VALUES (99, 57, 15, 2, 1869.15);
INSERT INTO order_items VALUES (100, 57, 19, 3, 799.00);
INSERT INTO order_items VALUES (101, 58, 8, 1, 1529.15);
INSERT INTO order_items VALUES (102, 59, 10, 1, 1299.00);
INSERT INTO order_items VALUES (103, 59, 15, 3, 1869.15);
INSERT INTO order_items VALUES (104, 60, 5, 1, 1599.00);
INSERT INTO order_items VALUES (105, 60, 9, 3, 3324.05);
INSERT INTO order_items VALUES (106, 60, 20, 3, 1439.10);
INSERT INTO order_items VALUES (107, 61, 2, 3, 1804.05);
INSERT INTO order_items VALUES (108, 61, 14, 3, 764.15);
INSERT INTO order_items VALUES (109, 61, 11, 3, 4749.05);
INSERT INTO order_items VALUES (110, 62, 6, 2, 2519.10);
INSERT INTO order_items VALUES (111, 62, 19, 1, 719.10);
INSERT INTO order_items VALUES (112, 63, 11, 2, 4499.10);
INSERT INTO order_items VALUES (113, 64, 13, 3, 699.00);
INSERT INTO order_items VALUES (114, 65, 12, 1, 499.00);
INSERT INTO order_items VALUES (115, 65, 16, 3, 4049.10);
INSERT INTO order_items VALUES (116, 65, 15, 1, 2199.00);
INSERT INTO order_items VALUES (117, 66, 5, 3, 1519.05);
INSERT INTO order_items VALUES (118, 66, 16, 2, 3824.15);
INSERT INTO order_items VALUES (119, 66, 10, 3, 1299.00);
INSERT INTO order_items VALUES (120, 67, 10, 3, 1234.05);
INSERT INTO order_items VALUES (121, 68, 12, 3, 424.15);
INSERT INTO order_items VALUES (122, 68, 11, 2, 4499.10);
INSERT INTO order_items VALUES (123, 69, 13, 1, 664.05);
INSERT INTO order_items VALUES (124, 69, 8, 3, 1619.10);
INSERT INTO order_items VALUES (125, 69, 14, 2, 899.00);
INSERT INTO order_items VALUES (126, 70, 5, 2, 1599.00);
INSERT INTO order_items VALUES (127, 71, 13, 3, 594.15);
INSERT INTO order_items VALUES (128, 71, 3, 2, 3134.05);
INSERT INTO order_items VALUES (129, 71, 11, 3, 4499.10);
INSERT INTO order_items VALUES (130, 72, 10, 1, 1299.00);
INSERT INTO order_items VALUES (131, 73, 2, 2, 1899.00);
INSERT INTO order_items VALUES (132, 74, 6, 1, 2379.15);
INSERT INTO order_items VALUES (133, 75, 15, 3, 2089.05);
INSERT INTO order_items VALUES (134, 76, 15, 2, 1869.15);
INSERT INTO order_items VALUES (135, 77, 8, 2, 1529.15);
INSERT INTO order_items VALUES (136, 78, 13, 2, 699.00);
INSERT INTO order_items VALUES (137, 79, 20, 2, 1599.00);
INSERT INTO order_items VALUES (138, 80, 4, 2, 999.00);
INSERT INTO order_items VALUES (139, 80, 2, 3, 1899.00);
INSERT INTO order_items VALUES (140, 80, 10, 2, 1299.00);
INSERT INTO order_items VALUES (141, 81, 11, 2, 4999.00);
INSERT INTO order_items VALUES (142, 81, 4, 1, 999.00);
INSERT INTO order_items VALUES (143, 82, 9, 3, 3499.00);
INSERT INTO order_items VALUES (144, 83, 13, 3, 699.00);
INSERT INTO order_items VALUES (145, 83, 12, 3, 499.00);
INSERT INTO order_items VALUES (146, 83, 4, 3, 899.10);
INSERT INTO order_items VALUES (147, 84, 10, 2, 1299.00);
INSERT INTO order_items VALUES (148, 85, 19, 2, 799.00);
INSERT INTO order_items VALUES (149, 85, 5, 2, 1359.15);
INSERT INTO order_items VALUES (150, 86, 15, 2, 2199.00);
INSERT INTO order_items VALUES (151, 87, 13, 2, 699.00);
INSERT INTO order_items VALUES (152, 88, 2, 2, 1899.00);
INSERT INTO order_items VALUES (153, 89, 7, 1, 664.05);
INSERT INTO order_items VALUES (154, 89, 19, 3, 799.00);
INSERT INTO order_items VALUES (155, 89, 20, 2, 1599.00);
INSERT INTO order_items VALUES (156, 90, 9, 1, 3499.00);
INSERT INTO order_items VALUES (157, 91, 12, 3, 499.00);
INSERT INTO order_items VALUES (158, 91, 17, 2, 1274.15);
INSERT INTO order_items VALUES (159, 92, 15, 1, 1979.10);
INSERT INTO order_items VALUES (160, 92, 1, 2, 2249.10);
INSERT INTO order_items VALUES (161, 93, 3, 2, 2804.15);
INSERT INTO order_items VALUES (162, 94, 19, 2, 679.15);
INSERT INTO order_items VALUES (163, 94, 18, 3, 1899.05);
INSERT INTO order_items VALUES (164, 94, 11, 2, 4249.15);
INSERT INTO order_items VALUES (165, 95, 18, 2, 1999.00);
INSERT INTO order_items VALUES (166, 95, 7, 3, 699.00);
INSERT INTO order_items VALUES (167, 95, 14, 2, 899.00);
INSERT INTO order_items VALUES (168, 96, 4, 1, 849.15);
INSERT INTO order_items VALUES (169, 96, 12, 3, 499.00);
INSERT INTO order_items VALUES (170, 97, 19, 3, 799.00);
INSERT INTO order_items VALUES (171, 98, 19, 2, 679.15);
INSERT INTO order_items VALUES (172, 98, 8, 3, 1529.15);
INSERT INTO order_items VALUES (173, 99, 6, 2, 2659.05);
INSERT INTO order_items VALUES (174, 100, 13, 3, 699.00);
INSERT INTO order_items VALUES (175, 100, 3, 1, 2804.15);
INSERT INTO order_items VALUES (176, 100, 5, 1, 1439.10);
INSERT INTO order_items VALUES (177, 101, 10, 3, 1104.15);
INSERT INTO order_items VALUES (178, 101, 11, 3, 4999.00);
INSERT INTO order_items VALUES (179, 102, 15, 1, 1869.15);
INSERT INTO order_items VALUES (180, 102, 14, 1, 854.05);
INSERT INTO order_items VALUES (181, 102, 9, 2, 3499.00);
INSERT INTO order_items VALUES (182, 103, 8, 2, 1529.15);
INSERT INTO order_items VALUES (183, 104, 16, 3, 4049.10);
INSERT INTO order_items VALUES (184, 105, 13, 3, 699.00);
INSERT INTO order_items VALUES (185, 106, 14, 2, 899.00);
INSERT INTO order_items VALUES (186, 106, 10, 2, 1299.00);
INSERT INTO order_items VALUES (187, 106, 4, 3, 899.10);
INSERT INTO order_items VALUES (188, 107, 19, 3, 799.00);
INSERT INTO order_items VALUES (189, 107, 13, 1, 664.05);
INSERT INTO order_items VALUES (190, 108, 7, 3, 699.00);
INSERT INTO order_items VALUES (191, 108, 12, 1, 499.00);
INSERT INTO order_items VALUES (192, 108, 19, 1, 759.05);
INSERT INTO order_items VALUES (193, 109, 3, 2, 2804.15);
INSERT INTO order_items VALUES (194, 109, 6, 2, 2379.15);
INSERT INTO order_items VALUES (195, 109, 16, 3, 4274.05);
INSERT INTO order_items VALUES (196, 110, 10, 3, 1299.00);
INSERT INTO order_items VALUES (197, 110, 9, 2, 2974.15);
INSERT INTO order_items VALUES (198, 111, 12, 2, 499.00);
INSERT INTO order_items VALUES (199, 112, 19, 3, 799.00);
INSERT INTO order_items VALUES (200, 112, 18, 2, 1699.15);
INSERT INTO order_items VALUES (201, 113, 2, 2, 1899.00);
INSERT INTO order_items VALUES (202, 114, 6, 3, 2519.10);
INSERT INTO order_items VALUES (203, 114, 2, 2, 1614.15);
INSERT INTO order_items VALUES (204, 114, 8, 3, 1529.15);
INSERT INTO order_items VALUES (205, 115, 14, 3, 764.15);
INSERT INTO order_items VALUES (206, 115, 11, 1, 4749.05);
INSERT INTO order_items VALUES (207, 116, 5, 3, 1439.10);
INSERT INTO order_items VALUES (208, 116, 12, 3, 449.10);
INSERT INTO order_items VALUES (209, 116, 10, 2, 1299.00);
INSERT INTO order_items VALUES (210, 117, 12, 2, 499.00);
INSERT INTO order_items VALUES (211, 117, 1, 1, 2374.05);
INSERT INTO order_items VALUES (212, 117, 20, 2, 1599.00);
INSERT INTO order_items VALUES (213, 118, 17, 3, 1274.15);
INSERT INTO order_items VALUES (214, 119, 20, 1, 1439.10);
INSERT INTO order_items VALUES (215, 119, 6, 3, 2659.05);
INSERT INTO order_items VALUES (216, 119, 15, 2, 2199.00);
INSERT INTO order_items VALUES (217, 120, 10, 3, 1104.15);
INSERT INTO order_items VALUES (218, 120, 13, 2, 699.00);

-- ==============================================================
-- DATA: PAYMENTS
-- ==============================================================
INSERT INTO payments VALUES (1, 1, 5997.00, 'Net Banking', 'Paid');
INSERT INTO payments VALUES (2, 2, 1614.15, 'UPI', 'Paid');
INSERT INTO payments VALUES (3, 3, 13497.00, 'Cash on Delivery', 'Paid');
INSERT INTO payments VALUES (4, 4, 4621.05, 'UPI', 'Pending');
INSERT INTO payments VALUES (5, 5, 2499.00, 'Credit Card', 'Pending');
INSERT INTO payments VALUES (6, 6, 1424.05, 'Credit Card', 'Pending');
INSERT INTO payments VALUES (7, 7, 8097.00, 'Net Banking', 'Pending');
INSERT INTO payments VALUES (8, 8, 4556.25, 'UPI', 'Paid');
INSERT INTO payments VALUES (9, 9, 3317.05, 'UPI', 'Pending');
INSERT INTO payments VALUES (10, 10, 1999.00, 'Credit Card', 'Paid');
INSERT INTO payments VALUES (11, 11, 699.00, 'Net Banking', 'Paid');
INSERT INTO payments VALUES (12, 12, 4426.30, 'Debit Card', 'Paid');
INSERT INTO payments VALUES (13, 13, 4999.00, 'Cash on Delivery', 'Pending');
INSERT INTO payments VALUES (14, 14, 5697.00, 'Credit Card', 'Pending');
INSERT INTO payments VALUES (15, 15, 8838.30, 'Credit Card', 'Paid');
INSERT INTO payments VALUES (16, 16, 2468.10, 'UPI', 'Paid');
INSERT INTO payments VALUES (17, 17, 9897.00, 'Cash on Delivery', 'Pending');
INSERT INTO payments VALUES (18, 18, 3418.10, 'Cash on Delivery', 'Pending');
INSERT INTO payments VALUES (19, 19, 3357.15, 'Credit Card', 'Pending');
INSERT INTO payments VALUES (20, 20, 4749.05, 'Cash on Delivery', 'Pending');
INSERT INTO payments VALUES (21, 21, 1798.00, 'Credit Card', 'Paid');
INSERT INTO payments VALUES (22, 22, 16102.30, 'Cash on Delivery', 'Paid');
INSERT INTO payments VALUES (23, 23, 6695.00, 'Credit Card', 'Paid');
INSERT INTO payments VALUES (24, 24, 7977.15, 'Net Banking', 'Paid');
INSERT INTO payments VALUES (25, 25, 10447.10, 'Credit Card', 'Paid');
INSERT INTO payments VALUES (26, 26, 3846.30, 'Debit Card', 'Paid');
INSERT INTO payments VALUES (27, 27, 13556.55, 'Cash on Delivery', 'Paid');
INSERT INTO payments VALUES (28, 28, 4497.00, 'Debit Card', 'Paid');
INSERT INTO payments VALUES (29, 29, 19942.35, 'Credit Card', 'Pending');
INSERT INTO payments VALUES (30, 30, 7838.70, 'Net Banking', 'Paid');
INSERT INTO payments VALUES (31, 31, 18924.45, 'Cash on Delivery', 'Paid');
INSERT INTO payments VALUES (32, 32, 1258.20, 'Credit Card', 'Pending');
INSERT INTO payments VALUES (33, 33, 899.00, 'Cash on Delivery', 'Paid');
INSERT INTO payments VALUES (34, 34, 1979.10, 'Cash on Delivery', 'Pending');
INSERT INTO payments VALUES (35, 35, 9223.40, 'Credit Card', 'Pending');
INSERT INTO payments VALUES (36, 36, 13570.15, 'Credit Card', 'Pending');
INSERT INTO payments VALUES (37, 37, 9204.30, 'Cash on Delivery', 'Paid');
INSERT INTO payments VALUES (38, 38, 5346.50, 'Cash on Delivery', 'Pending');
INSERT INTO payments VALUES (39, 39, 4858.20, 'Cash on Delivery', 'Pending');
INSERT INTO payments VALUES (40, 40, 7166.30, 'Debit Card', 'Pending');
INSERT INTO payments VALUES (41, 41, 8326.10, 'UPI', 'Paid');
INSERT INTO payments VALUES (42, 42, 7816.10, 'Credit Card', 'Pending');
INSERT INTO payments VALUES (43, 43, 2387.25, 'Credit Card', 'Paid');
INSERT INTO payments VALUES (44, 44, 3312.45, 'Cash on Delivery', 'Paid');
INSERT INTO payments VALUES (45, 45, 7389.25, 'Net Banking', 'Paid');
INSERT INTO payments VALUES (46, 46, 12024.45, 'Debit Card', 'Paid');
INSERT INTO payments VALUES (47, 47, 5607.45, 'Net Banking', 'Paid');
INSERT INTO payments VALUES (48, 48, 4274.05, 'Debit Card', 'Paid');
INSERT INTO payments VALUES (49, 49, 6934.60, 'Net Banking', 'Paid');
INSERT INTO payments VALUES (50, 50, 2097.00, 'Cash on Delivery', 'Pending');
INSERT INTO payments VALUES (51, 51, 5346.10, 'UPI', 'Pending');
INSERT INTO payments VALUES (52, 52, 5997.00, 'Cash on Delivery', 'Pending');
INSERT INTO payments VALUES (53, 53, 1234.05, 'Credit Card', 'Paid');
INSERT INTO payments VALUES (54, 54, 14421.15, 'Net Banking', 'Pending');
INSERT INTO payments VALUES (55, 55, 3418.20, 'UPI', 'Pending');
INSERT INTO payments VALUES (56, 56, 4557.15, 'Net Banking', 'Pending');
INSERT INTO payments VALUES (57, 57, 7323.60, 'Credit Card', 'Paid');
INSERT INTO payments VALUES (58, 58, 1529.15, 'Cash on Delivery', 'Paid');
INSERT INTO payments VALUES (59, 59, 6906.45, 'Credit Card', 'Paid');
INSERT INTO payments VALUES (60, 60, 15888.45, 'Cash on Delivery', 'Pending');
INSERT INTO payments VALUES (61, 61, 21951.75, 'Credit Card', 'Paid');
INSERT INTO payments VALUES (62, 62, 5757.30, 'Debit Card', 'Paid');
INSERT INTO payments VALUES (63, 63, 8998.20, 'Net Banking', 'Paid');
INSERT INTO payments VALUES (64, 64, 2097.00, 'Cash on Delivery', 'Paid');
INSERT INTO payments VALUES (65, 65, 14845.30, 'UPI', 'Paid');
INSERT INTO payments VALUES (66, 66, 16102.45, 'Debit Card', 'Paid');
INSERT INTO payments VALUES (67, 67, 3702.15, 'Cash on Delivery', 'Paid');
INSERT INTO payments VALUES (68, 68, 10270.65, 'Debit Card', 'Pending');
INSERT INTO payments VALUES (69, 69, 7319.35, 'UPI', 'Paid');
INSERT INTO payments VALUES (70, 70, 3198.00, 'UPI', 'Paid');
INSERT INTO payments VALUES (71, 71, 21547.85, 'Cash on Delivery', 'Pending');
INSERT INTO payments VALUES (72, 72, 1299.00, 'UPI', 'Paid');
INSERT INTO payments VALUES (73, 73, 3798.00, 'Credit Card', 'Pending');
INSERT INTO payments VALUES (74, 74, 2379.15, 'Cash on Delivery', 'Paid');
INSERT INTO payments VALUES (75, 75, 6267.15, 'Net Banking', 'Paid');
INSERT INTO payments VALUES (76, 76, 3738.30, 'Net Banking', 'Paid');
INSERT INTO payments VALUES (77, 77, 3058.30, 'Debit Card', 'Pending');
INSERT INTO payments VALUES (78, 78, 1398.00, 'UPI', 'Pending');
INSERT INTO payments VALUES (79, 79, 3198.00, 'Cash on Delivery', 'Paid');
INSERT INTO payments VALUES (80, 80, 10293.00, 'Cash on Delivery', 'Paid');
INSERT INTO payments VALUES (81, 81, 10997.00, 'Net Banking', 'Pending');
INSERT INTO payments VALUES (82, 82, 10497.00, 'Net Banking', 'Paid');
INSERT INTO payments VALUES (83, 83, 6291.30, 'Debit Card', 'Paid');
INSERT INTO payments VALUES (84, 84, 2598.00, 'Net Banking', 'Paid');
INSERT INTO payments VALUES (85, 85, 4316.30, 'Net Banking', 'Pending');
INSERT INTO payments VALUES (86, 86, 4398.00, 'UPI', 'Paid');
INSERT INTO payments VALUES (87, 87, 1398.00, 'Net Banking', 'Paid');
INSERT INTO payments VALUES (88, 88, 3798.00, 'Credit Card', 'Pending');
INSERT INTO payments VALUES (89, 89, 6259.05, 'Debit Card', 'Paid');
INSERT INTO payments VALUES (90, 90, 3499.00, 'Cash on Delivery', 'Paid');
INSERT INTO payments VALUES (91, 91, 4045.30, 'Credit Card', 'Pending');
INSERT INTO payments VALUES (92, 92, 6477.30, 'UPI', 'Pending');
INSERT INTO payments VALUES (93, 93, 5608.30, 'Credit Card', 'Paid');
INSERT INTO payments VALUES (94, 94, 15553.75, 'Cash on Delivery', 'Pending');
INSERT INTO payments VALUES (95, 95, 7893.00, 'Net Banking', 'Paid');
INSERT INTO payments VALUES (96, 96, 2346.15, 'UPI', 'Paid');
INSERT INTO payments VALUES (97, 97, 2397.00, 'UPI', 'Paid');
INSERT INTO payments VALUES (98, 98, 5945.75, 'Cash on Delivery', 'Paid');
INSERT INTO payments VALUES (99, 99, 5318.10, 'Debit Card', 'Paid');
INSERT INTO payments VALUES (100, 100, 6340.25, 'Net Banking', 'Pending');
INSERT INTO payments VALUES (101, 101, 18309.45, 'Debit Card', 'Paid');
INSERT INTO payments VALUES (102, 102, 9721.20, 'Debit Card', 'Pending');
INSERT INTO payments VALUES (103, 103, 3058.30, 'Credit Card', 'Paid');
INSERT INTO payments VALUES (104, 104, 12147.30, 'Credit Card', 'Pending');
INSERT INTO payments VALUES (105, 105, 2097.00, 'Debit Card', 'Pending');
INSERT INTO payments VALUES (106, 106, 7093.30, 'Debit Card', 'Paid');
INSERT INTO payments VALUES (107, 107, 3061.05, 'UPI', 'Pending');
INSERT INTO payments VALUES (108, 108, 3355.05, 'Credit Card', 'Pending');
INSERT INTO payments VALUES (109, 109, 23188.75, 'Debit Card', 'Paid');
INSERT INTO payments VALUES (110, 110, 9845.30, 'UPI', 'Paid');
INSERT INTO payments VALUES (111, 111, 998.00, 'UPI', 'Pending');
INSERT INTO payments VALUES (112, 112, 5795.30, 'Credit Card', 'Paid');
INSERT INTO payments VALUES (113, 113, 3798.00, 'Debit Card', 'Pending');
INSERT INTO payments VALUES (114, 114, 15373.05, 'Credit Card', 'Pending');
INSERT INTO payments VALUES (115, 115, 7041.50, 'Debit Card', 'Pending');
INSERT INTO payments VALUES (116, 116, 8262.60, 'Cash on Delivery', 'Paid');
INSERT INTO payments VALUES (117, 117, 6570.05, 'Credit Card', 'Paid');
INSERT INTO payments VALUES (118, 118, 3822.45, 'Cash on Delivery', 'Paid');
INSERT INTO payments VALUES (119, 119, 13814.25, 'Credit Card', 'Paid');
INSERT INTO payments VALUES (120, 120, 4710.45, 'Credit Card', 'Pending');

-- ==============================================================
-- DATA: REVIEWS
-- ==============================================================
INSERT INTO reviews VALUES (1, 5, 16, 5, 'Excellent quality', '2025-10-07');
INSERT INTO reviews VALUES (2, 5, 13, 5, 'Satisfied with purchase', '2025-11-20');
INSERT INTO reviews VALUES (3, 17, 8, 5, 'Good value', '2025-03-19');
INSERT INTO reviews VALUES (4, 32, 14, 3, 'Good value', '2025-05-18');
INSERT INTO reviews VALUES (5, 28, 2, 5, 'Excellent quality', '2025-03-27');
INSERT INTO reviews VALUES (6, 18, 16, 3, 'Worth the price', '2025-03-24');
INSERT INTO reviews VALUES (7, 22, 12, 3, 'Good product', '2025-06-21');
INSERT INTO reviews VALUES (8, 5, 10, 5, 'Excellent quality', '2025-12-29');
INSERT INTO reviews VALUES (9, 29, 6, 3, 'Good value', '2025-12-22');
INSERT INTO reviews VALUES (10, 29, 3, 3, 'Worth the price', '2025-12-28');
INSERT INTO reviews VALUES (11, 18, 5, 4, 'Very useful', '2025-07-09');
INSERT INTO reviews VALUES (12, 18, 19, 4, 'Excellent quality', '2025-07-20');
INSERT INTO reviews VALUES (13, 15, 14, 5, 'Excellent quality', '2025-10-01');
INSERT INTO reviews VALUES (14, 15, 1, 3, 'Satisfied with purchase', '2025-12-06');
INSERT INTO reviews VALUES (15, 41, 17, 5, 'Satisfied with purchase', '2025-09-02');
INSERT INTO reviews VALUES (16, 2, 13, 5, 'Very useful', '2025-03-05');
INSERT INTO reviews VALUES (17, 47, 18, 5, 'Excellent quality', '2025-04-18');
INSERT INTO reviews VALUES (18, 39, 10, 3, 'Good value', '2025-06-12');
INSERT INTO reviews VALUES (19, 31, 2, 3, 'Excellent quality', '2025-08-30');
INSERT INTO reviews VALUES (20, 41, 5, 3, 'Good product', '2026-01-05');
INSERT INTO reviews VALUES (21, 17, 8, 3, 'Excellent quality', '2025-12-20');
INSERT INTO reviews VALUES (22, 8, 5, 4, 'Satisfied with purchase', '2025-10-30');
INSERT INTO reviews VALUES (23, 8, 9, 4, 'Good value', '2025-10-16');
INSERT INTO reviews VALUES (24, 32, 2, 3, 'Good value', '2025-09-09');
INSERT INTO reviews VALUES (25, 22, 11, 4, 'Satisfied with purchase', '2025-06-16');
INSERT INTO reviews VALUES (26, 27, 12, 3, 'Very useful', '2025-02-12');
INSERT INTO reviews VALUES (27, 27, 16, 5, 'Satisfied with purchase', '2025-02-23');
INSERT INTO reviews VALUES (28, 27, 15, 3, 'Satisfied with purchase', '2025-02-11');
INSERT INTO reviews VALUES (29, 8, 5, 4, 'Excellent quality', '2025-09-02');
INSERT INTO reviews VALUES (30, 8, 16, 3, 'Satisfied with purchase', '2025-09-11');
INSERT INTO reviews VALUES (31, 13, 8, 5, 'Good value', '2025-12-29');
INSERT INTO reviews VALUES (32, 13, 14, 5, 'Very useful', '2026-01-21');
INSERT INTO reviews VALUES (33, 3, 10, 3, 'Good value', '2025-12-06');
INSERT INTO reviews VALUES (34, 11, 2, 4, 'Excellent quality', '2025-12-27');
INSERT INTO reviews VALUES (35, 32, 15, 5, 'Good product', '2025-11-24');
INSERT INTO reviews VALUES (36, 44, 15, 4, 'Good value', '2025-10-16');
INSERT INTO reviews VALUES (37, 44, 2, 4, 'Very useful', '2025-12-28');
INSERT INTO reviews VALUES (38, 44, 10, 5, 'Very useful', '2025-12-21');
INSERT INTO reviews VALUES (39, 44, 13, 5, 'Satisfied with purchase', '2025-12-22');
INSERT INTO reviews VALUES (40, 8, 10, 5, 'Worth the price', '2025-03-26');
INSERT INTO reviews VALUES (41, 37, 19, 3, 'Worth the price', '2025-05-04');
INSERT INTO reviews VALUES (42, 37, 20, 3, 'Worth the price', '2025-04-17');
INSERT INTO reviews VALUES (43, 28, 18, 4, 'Excellent quality', '2025-03-06');
INSERT INTO reviews VALUES (44, 28, 7, 4, 'Good value', '2025-03-01');
INSERT INTO reviews VALUES (45, 6, 4, 5, 'Satisfied with purchase', '2025-02-24');
INSERT INTO reviews VALUES (46, 6, 12, 5, 'Excellent quality', '2025-03-13');
INSERT INTO reviews VALUES (47, 39, 19, 4, 'Worth the price', '2025-07-07');
INSERT INTO reviews VALUES (48, 30, 10, 3, 'Worth the price', '2025-06-30');
INSERT INTO reviews VALUES (49, 32, 8, 3, 'Very useful', '2025-10-04');
INSERT INTO reviews VALUES (50, 19, 16, 4, 'Satisfied with purchase', '2025-07-10');
INSERT INTO reviews VALUES (51, 36, 13, 4, 'Good product', '2026-01-06');
INSERT INTO reviews VALUES (52, 28, 19, 4, 'Good value', '2025-03-07');
INSERT INTO reviews VALUES (53, 24, 14, 5, 'Good value', '2025-07-21');
INSERT INTO reviews VALUES (54, 24, 11, 5, 'Excellent quality', '2025-07-20');
INSERT INTO reviews VALUES (55, 10, 5, 5, 'Good product', '2025-06-30');
INSERT INTO reviews VALUES (56, 10, 17, 4, 'Satisfied with purchase', '2025-02-14');
INSERT INTO reviews VALUES (57, 10, 20, 5, 'Worth the price', '2025-04-09');
INSERT INTO reviews VALUES (58, 10, 15, 4, 'Excellent quality', '2025-04-23');

-- ==============================================================
-- VERIFY DATA
-- ==============================================================
-- SHOW TABLES;
-- SELECT COUNT(*) FROM customers;
-- SELECT COUNT(*) FROM products;
-- SELECT COUNT(*) FROM orders;
-- SELECT COUNT(*) FROM order_items;
-- SELECT COUNT(*) FROM payments;
-- SELECT COUNT(*) FROM reviews;

-- ==============================================================
-- GENAI SCHEMA CONTEXT
-- Paste this context into ChatGPT before generating SQL questions.
-- ==============================================================
/*
You are an expert SQL assistant.
Use ONLY the following schema and relationships.

Tables:
1. customers(customer_id, customer_name, email, city, join_date)
2. products(product_id, product_name, category, price)
3. orders(order_id, customer_id, order_date, order_status)
4. order_items(item_id, order_id, product_id, quantity, unit_price)
5. payments(payment_id, order_id, amount, payment_method, payment_status)
6. reviews(review_id, customer_id, product_id, rating, review_text, review_date)

Relationships:
- One customer can place many orders.
- One order can contain many order_items.
- One product can appear in many order_items.
- Each order has a payment record.
- Customers can review products.
*/

-- ==============================================================
-- Q1. TOP CUSTOMERS BY SPENDING
-- Objective: Find the top 10 customers based on total delivered-order spending.
-- Example GenAI Prompt:
--   "Find the top 10 customers by total spending on delivered orders."
-- Write your query below:
-- --------------------------------------------------------------
-- Your Code ...

-- Solution Summary:
-- Join customers -> orders -> payments, filter Delivered orders,
-- group by customer, calculate SUM(amount), and sort descending.

-- ==============================================================
-- Q2. BEST-SELLING PRODUCTS
-- Objective: Find the top 10 products based on total quantity sold.
-- Example GenAI Prompt:
--   "Find the top 10 products by quantity sold."
-- --------------------------------------------------------------
-- Your Code ...

-- Solution Summary:
-- Join products with order_items and aggregate SUM(quantity).

-- ==============================================================
-- Q3. CATEGORY REVENUE
-- Objective: Calculate total revenue for each product category.
-- Example GenAI Prompt:
--   "Calculate revenue category-wise for delivered orders."
-- --------------------------------------------------------------
-- Your Code ...

-- Solution Summary:
-- Join products, order_items, and orders; filter delivered orders;
-- calculate quantity * unit_price and group by category.

-- ==============================================================
-- Q4. MONTHLY SALES TREND
-- Objective: Show monthly revenue for 2025.
-- Example GenAI Prompt:
--   "Show month-wise sales revenue for 2025."
-- --------------------------------------------------------------
-- Your Code ...

-- Solution Summary:
-- Extract year/month from order_date and aggregate delivered-order revenue.

-- ==============================================================
-- Q5. AVERAGE ORDER VALUE
-- Objective: Find the average value of a delivered order.
-- Example GenAI Prompt:
--   "Calculate average order value for delivered orders."
-- --------------------------------------------------------------
-- Your Code ...

-- Solution Summary:
-- Use the payments table, filter paid/delivered orders as appropriate,
-- and calculate AVG(amount).

-- ==============================================================
-- Q6. CUSTOMERS WITH NO ORDERS
-- Objective: Identify customers who have never placed an order.
-- Example GenAI Prompt:
--   "Find customers who have never placed an order."
-- --------------------------------------------------------------
-- Your Code ...

-- Solution Summary:
-- Use LEFT JOIN from customers to orders and filter NULL order_id.

-- ==============================================================
-- Q7. HIGH-RATED PRODUCTS
-- Objective: Find products with average rating >= 4.
-- Example GenAI Prompt:
--   "Find products with average rating of at least 4."
-- --------------------------------------------------------------
-- Your Code ...

-- Solution Summary:
-- Join products and reviews, calculate AVG(rating), and use HAVING.

-- ==============================================================
-- Q8. MOST POPULAR PAYMENT METHODS
-- Objective: Count orders by payment method and show total amount.
-- Example GenAI Prompt:
--   "Compare payment methods by number of orders and amount."
-- --------------------------------------------------------------
-- Your Code ...

-- Solution Summary:
-- Group payments by payment_method and calculate COUNT(*) and SUM(amount).

-- ==============================================================
-- Q9. CANCELLED ORDER ANALYSIS
-- Objective: Find customers who have cancelled multiple orders.
-- Example GenAI Prompt:
--   "Find customers with more than one cancelled order."
-- --------------------------------------------------------------
-- Your Code ...

-- Solution Summary:
-- Join customers with orders, filter Cancelled, group by customer,
-- and use HAVING COUNT(order_id) > 1.

-- ==============================================================
-- Q10. TOP CITY BY SALES
-- Objective: Find cities generating the highest delivered sales.
-- Example GenAI Prompt:
--   "Find cities ranked by total delivered sales."
-- --------------------------------------------------------------
-- Your Code ...

-- Solution Summary:
-- Join customers, orders, and payments, filter delivered orders,
-- group by city, and order by total sales descending.

-- ==============================================================
-- BONUS CHALLENGES
-- ==============================================================
-- 1. Find the most profitable product category if cost data is added.
-- 2. Find customers who purchased from at least 3 different categories.
-- 3. Find products that have never received a review.
-- 4. Find the highest-spending customer in each city using a window function.
-- 5. Calculate repeat-customer rate.
-- 6. Compare cancelled vs delivered orders by month.
-- 7. Find the product with the highest average rating and at least 5 reviews.

-- ==============================================================
-- SQL CONCEPTS PRACTICED
-- ==============================================================
-- SELECT, WHERE, GROUP BY, HAVING, ORDER BY
-- INNER JOIN, LEFT JOIN, aggregate functions
-- COUNT, SUM, AVG, DISTINCT
-- CASE, DATE functions, subqueries, CTEs, window functions

-- ==============================================================
-- REFLECTION
-- ==============================================================
-- 1. How did GenAI help you create or improve your SQL queries?
-- 2. Which JOIN was most useful in this project and why?
-- 3. What business insights can be obtained from the sales data?
-- 4. How could you optimize the queries for a larger database?
-- 5. Which SQL concept did you learn most from this project?
-- ==============================================================