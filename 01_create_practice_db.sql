-- ============================================================
-- practice_db: SQL practice database for MySQL Workbench (MySQL 8)
-- Run the whole script once (lightning bolt icon). Re-run any time to reset.
-- Tables: departments, employees, customers, products, orders, order_items, inspections
-- ============================================================
DROP DATABASE IF EXISTS practice_db;
CREATE DATABASE practice_db;
USE practice_db;

CREATE TABLE departments (
  dept_id   INT PRIMARY KEY,
  dept_name VARCHAR(30) NOT NULL,
  location  VARCHAR(30)
);
CREATE TABLE employees (
  emp_id     INT PRIMARY KEY,
  first_name VARCHAR(30) NOT NULL,
  last_name  VARCHAR(30) NOT NULL,
  dept_id    INT NULL,
  manager_id INT NULL,
  job_title  VARCHAR(40),
  salary     DECIMAL(10,2),
  commission DECIMAL(10,2) NULL,
  hire_date  DATE,
  city       VARCHAR(30),
  FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);
CREATE TABLE customers (
  customer_id   INT PRIMARY KEY,
  customer_name VARCHAR(40) NOT NULL,
  city          VARCHAR(30),
  segment       VARCHAR(20)
);
CREATE TABLE products (
  product_id   INT PRIMARY KEY,
  product_name VARCHAR(40) NOT NULL,
  category     VARCHAR(30),
  unit_price   DECIMAL(10,2)
);
CREATE TABLE orders (
  order_id    INT PRIMARY KEY,
  customer_id INT NOT NULL,
  order_date  DATE NOT NULL,
  status      VARCHAR(15) NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_items (
  item_id    INT PRIMARY KEY,
  order_id   INT NOT NULL,
  product_id INT NOT NULL,
  quantity   INT NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);
CREATE TABLE inspections (
  inspection_id INT PRIMARY KEY,
  lot_no        VARCHAR(12) NOT NULL,
  part_name     VARCHAR(30) NOT NULL,
  machine       VARCHAR(10) NOT NULL,
  inspector     VARCHAR(30) NOT NULL,
  inspected_qty INT NOT NULL,
  defect_qty    INT NOT NULL,
  inspect_date  DATE NOT NULL
);

INSERT INTO departments (dept_id, dept_name, location) VALUES
  (1, 'Quality', 'Belagavi'),
  (2, 'Production', 'Belagavi'),
  (3, 'Maintenance', 'Hubballi'),
  (4, 'IT', 'Bengaluru'),
  (5, 'Legal', 'Pune');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, manager_id, job_title, salary, commission, hire_date, city) VALUES
  (1, 'Ravi', 'Kulkarni', 1, NULL, 'Quality Head', 1200000, NULL, '2012-04-02', 'Belagavi'),
  (2, 'Sneha', 'Patil', 1, 1, 'Sr. Quality Engineer', 720000, NULL, '2016-07-11', 'Belagavi'),
  (3, 'Amit', 'Joshi', 1, 2, 'Quality Engineer', 540000, NULL, '2019-01-21', 'Hukkeri'),
  (4, 'Priya', 'Naik', 1, 2, 'Quality Engineer', 510000, NULL, '2020-09-14', 'Belagavi'),
  (5, 'Sourav', 'Desai', 1, 3, 'Quality Inspector', 360000, NULL, '2021-03-01', 'Hukkeri'),
  (6, 'Manoj', 'Shetty', 2, NULL, 'Production Head', 1100000, 50000, '2011-06-15', 'Hubballi'),
  (7, 'Kavita', 'Rao', 2, 6, 'Production Manager', 850000, 40000, '2015-02-09', 'Hubballi'),
  (8, 'Deepak', 'More', 2, 7, 'Shift Supervisor', 520000, 20000, '2018-11-26', 'Belagavi'),
  (9, 'Anil', 'Gowda', 2, 7, 'Shift Supervisor', 500000, 20000, '2019-05-20', 'Belagavi'),
  (10, 'Nisha', 'Hegde', 2, 8, 'CNC Operator', 330000, 10000, '2022-08-08', 'Hukkeri'),
  (11, 'Rahul', 'Pawar', 2, 8, 'CNC Operator', 320000, NULL, '2023-01-16', 'Hukkeri'),
  (12, 'Vikram', 'Bhat', 3, NULL, 'Maintenance Head', 980000, NULL, '2013-10-07', 'Hubballi'),
  (13, 'Suman', 'Iyer', 3, 12, 'Maintenance Engineer', 560000, 15000, '2017-12-04', 'Hubballi'),
  (14, 'Girish', 'Kamat', 3, 13, 'Technician', 300000, NULL, '2022-02-14', 'Belagavi'),
  (15, 'Meera', 'Nair', 4, NULL, 'IT Manager', 1050000, NULL, '2014-03-17', 'Bengaluru'),
  (16, 'Arjun', 'Reddy', 4, 15, 'Power BI Developer', 780000, NULL, '2018-06-25', 'Bengaluru'),
  (17, 'Divya', 'Menon', 4, 15, 'Data Analyst', 620000, NULL, '2020-10-12', 'Bengaluru'),
  (18, 'Karthik', 'Pillai', 4, 15, 'SQL Developer', 650000, NULL, '2021-07-19', 'Bengaluru'),
  (19, 'Rohit', 'Sharma', NULL, NULL, 'Consultant', 700000, NULL, '2024-01-08', 'Pune'),
  (20, 'Anita', 'Verma', 2, 7, 'Planner', 480000, NULL, '2024-04-22', 'Belagavi');
INSERT INTO customers (customer_id, customer_name, city, segment) VALUES
  (1, 'Apex Aerospace', 'Bengaluru', 'Enterprise'),
  (2, 'Bharat Auto Parts', 'Pune', 'Enterprise'),
  (3, 'Coastal Tools', 'Mangaluru', 'SMB'),
  (4, 'Deccan Forge', 'Hubballi', 'SMB'),
  (5, 'EverTech Systems', 'Hyderabad', 'Enterprise'),
  (6, 'Fusion Gears', 'Chennai', 'SMB'),
  (7, 'Global Hydraulics', 'Pune', 'Enterprise'),
  (8, 'Hind Castings', 'Kolhapur', 'SMB'),
  (9, 'Indus Motors', 'Bengaluru', 'Enterprise'),
  (10, 'Jyoti Fabricators', 'Belagavi', 'SMB'),
  (11, 'Kaveri Components', 'Mysuru', 'SMB');
INSERT INTO products (product_id, product_name, category, unit_price) VALUES
  (1, 'Gear Housing', 'Housing', 2400),
  (2, 'Bearing Cap', 'Housing', 850),
  (3, 'Shaft 20mm', 'Shafts', 1200),
  (4, 'Shaft 35mm', 'Shafts', 1850),
  (5, 'Flange Plate', 'Plates', 1500),
  (6, 'Base Plate', 'Plates', 2100),
  (7, 'Bracket L', 'Brackets', 450),
  (8, 'Bracket U', 'Brackets', 520),
  (9, 'Valve Body', 'Housing', 3200),
  (10, 'Spindle Nut', 'Fasteners', 95);
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES
  (1, 8, '2026-01-14', 'Delivered'),
  (2, 5, '2026-01-23', 'Shipped'),
  (3, 2, '2026-02-01', 'Cancelled'),
  (4, 9, '2026-02-10', 'Delivered'),
  (5, 6, '2026-02-19', 'Pending'),
  (6, 3, '2026-02-28', 'Delivered'),
  (7, 10, '2026-03-09', 'Delivered'),
  (8, 7, '2026-03-18', 'Shipped'),
  (9, 4, '2026-03-27', 'Cancelled'),
  (10, 1, '2026-04-05', 'Delivered'),
  (11, 8, '2026-04-14', 'Pending'),
  (12, 5, '2026-04-23', 'Delivered'),
  (13, 2, '2026-05-02', 'Delivered'),
  (14, 9, '2026-05-11', 'Shipped'),
  (15, 6, '2026-05-20', 'Cancelled'),
  (16, 3, '2026-05-29', 'Delivered'),
  (17, 10, '2026-06-07', 'Pending'),
  (18, 7, '2026-06-16', 'Delivered'),
  (19, 4, '2026-06-25', 'Delivered'),
  (20, 1, '2026-07-04', 'Shipped'),
  (21, 8, '2026-07-13', 'Cancelled'),
  (22, 5, '2026-07-22', 'Delivered'),
  (23, 2, '2026-07-31', 'Pending'),
  (24, 9, '2026-08-09', 'Delivered'),
  (25, 6, '2026-08-18', 'Delivered'),
  (26, 3, '2026-08-27', 'Shipped'),
  (27, 10, '2026-09-05', 'Cancelled'),
  (28, 7, '2026-09-14', 'Delivered'),
  (29, 4, '2026-09-23', 'Pending'),
  (30, 1, '2026-10-02', 'Delivered');
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES
  (1, 1, 4, 2, 1850),
  (2, 1, 8, 3, 520),
  (3, 2, 7, 3, 450),
  (4, 2, 1, 4, 2400),
  (5, 2, 5, 5, 1500),
  (6, 3, 10, 4, 95),
  (7, 4, 3, 5, 1200),
  (8, 4, 7, 1, 450),
  (9, 5, 6, 1, 2100),
  (10, 5, 10, 2, 95),
  (11, 5, 4, 3, 1850),
  (12, 6, 9, 2, 3200),
  (13, 7, 2, 3, 850),
  (14, 7, 6, 4, 2100),
  (15, 8, 5, 4, 1500),
  (16, 8, 9, 5, 3200),
  (17, 8, 3, 1, 1200),
  (18, 9, 8, 5, 520),
  (19, 10, 1, 1, 2400),
  (20, 10, 5, 2, 1500),
  (21, 11, 4, 2, 1850),
  (22, 11, 8, 3, 520),
  (23, 11, 2, 4, 850),
  (24, 12, 7, 3, 450),
  (25, 13, 10, 4, 95),
  (26, 13, 4, 5, 1850),
  (27, 14, 3, 5, 1200),
  (28, 14, 7, 1, 450),
  (29, 14, 1, 2, 2400),
  (30, 15, 6, 1, 2100),
  (31, 16, 9, 2, 3200),
  (32, 16, 3, 3, 1200),
  (33, 17, 2, 3, 850),
  (34, 17, 6, 4, 2100),
  (35, 17, 10, 5, 95),
  (36, 18, 5, 4, 1500),
  (37, 19, 8, 5, 520),
  (38, 19, 2, 1, 850),
  (39, 20, 1, 1, 2400),
  (40, 20, 5, 2, 1500),
  (41, 20, 9, 3, 3200),
  (42, 21, 4, 2, 1850),
  (43, 22, 7, 3, 450),
  (44, 22, 1, 4, 2400),
  (45, 23, 10, 4, 95),
  (46, 23, 4, 5, 1850),
  (47, 23, 8, 1, 520),
  (48, 24, 3, 5, 1200),
  (49, 25, 6, 1, 2100),
  (50, 25, 10, 2, 95),
  (51, 26, 9, 2, 3200),
  (52, 26, 3, 3, 1200),
  (53, 26, 7, 4, 450),
  (54, 27, 2, 3, 850),
  (55, 28, 5, 4, 1500),
  (56, 28, 9, 5, 3200),
  (57, 29, 8, 5, 520),
  (58, 29, 2, 1, 850),
  (59, 29, 6, 2, 2100),
  (60, 30, 1, 1, 2400);
INSERT INTO inspections (inspection_id, lot_no, part_name, machine, inspector, inspected_qty, defect_qty, inspect_date) VALUES
  (1, 'LOT101', 'Shaft 20mm', 'M2', 'Priya', 47, 3, '2026-11-03'),
  (2, 'LOT102', 'Flange Plate', 'M3', 'Amit', 54, 0, '2026-11-05'),
  (3, 'LOT103', 'Bracket L', 'M1', 'Sourav', 61, 3, '2026-11-07'),
  (4, 'LOT104', 'Valve Body', 'M2', 'Priya', 68, 0, '2026-11-09'),
  (5, 'LOT105', 'Gear Housing', 'M1', 'Amit', 45, 3, '2026-11-11'),
  (6, 'LOT106', 'Shaft 20mm', 'M2', 'Sourav', 52, 0, '2026-11-13'),
  (7, 'LOT107', 'Flange Plate', 'M3', 'Priya', 59, 3, '2026-11-15'),
  (8, 'LOT108', 'Bracket L', 'M1', 'Amit', 66, 0, '2026-11-17'),
  (9, 'LOT109', 'Valve Body', 'M2', 'Sourav', 43, 3, '2026-11-19'),
  (10, 'LOT110', 'Gear Housing', 'M1', 'Priya', 50, 0, '2026-11-21'),
  (11, 'LOT111', 'Shaft 20mm', 'M2', 'Amit', 57, 3, '2026-11-23'),
  (12, 'LOT112', 'Flange Plate', 'M3', 'Sourav', 64, 0, '2026-11-25'),
  (13, 'LOT113', 'Bracket L', 'M1', 'Priya', 41, 3, '2026-11-27'),
  (14, 'LOT114', 'Valve Body', 'M2', 'Amit', 48, 0, '2026-11-29'),
  (15, 'LOT115', 'Gear Housing', 'M1', 'Sourav', 55, 3, '2026-12-01'),
  (16, 'LOT105', 'Gear Housing', 'M1', 'Amit', 45, 3, '2026-11-11');

-- Check: every table should show rows
SELECT 'departments' t, COUNT(*) n FROM departments UNION ALL SELECT 'employees',COUNT(*) FROM employees UNION ALL SELECT 'customers',COUNT(*) FROM customers UNION ALL SELECT 'products',COUNT(*) FROM products UNION ALL SELECT 'orders',COUNT(*) FROM orders UNION ALL SELECT 'order_items',COUNT(*) FROM order_items UNION ALL SELECT 'inspections',COUNT(*) FROM inspections;
