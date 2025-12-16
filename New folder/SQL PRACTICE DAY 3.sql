USE test_db;
CREATE TABLE products (
product_id INT PRIMARY KEY,
product_name VARCHAR(50),
price FLOAT
);
INSERT INTO products(product_id, product_name, price)
VALUES (1, 'Blueband', 1500),
       (2, 'Heinz Ketchup', 2000),
       (3, 'Berry Blast', 2500),
       (4, 'Morning fresh', 3000),
       (5, 'Indomie', 3500);
-- retrives products with prices above 2000 and a discount of 8% as discounted price
SELECT product_name, price, price * 0.8 AS discounted_price
FROM products
WHERE price > 2000;
-- create a new table 'employees'
CREATE TABLE employees (
employee_name VARCHAR(50),
department VARCHAR(50),
hire_date DATE
);
INSERT INTO employees(employee_name, department, hire_date)
VALUES ('Aisha', 'Sales', '2001-12-09'),
	   ('John', 'IT', '2010-11-23'),
       ('Firdaus', 'Research', '2025-06-13'),
       ('Samson', 'Sales', '2020-01-30'),
       ('Mubarak', 'Procurement', '2007-05-24'),
       ('Sarah', 'Sales', '2002-01-05');
SELECT employee_name, department, hire_date
FROM employees
WHERE department = 'Sales'
ORDER BY hire_date;
       
