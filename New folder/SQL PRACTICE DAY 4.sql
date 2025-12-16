USE test_db;
-- create an employees table
CREATE TABLE employee (
employee_id INT PRIMARY KEY,
first_name VARCHAR(50),
last_name VARCHAR(50),
email VARCHAR(50),
state VARCHAR(50),
salary FLOAT,
phone_no VARCHAR(20)
);
-- insert data into table
INSERT INTO employee(employee_id, first_name, last_name, email, state, salary, phone_no)
VALUES (1, 'Fadila', 'Ibrahim', 'fadeelaibrahim@gmail.com', 'Kaduna', 70000, 08032054254),
	   (2, 'Hadiza', 'Musa', 'hadymuss@yahoo.com', 'Katsina', 50000, 07032107992),
       (3, 'Joseph', 'Sam', 'sam123@yahoo.com', 'Abia', 80000, 08079675643),
       (4, 'John', 'Yayi', 'jay444@gmail.com', 'Lagos', 120000, 09067542345),
       (5, 'Munirat', 'Zubair', 'muniz@gmail.com', 'Lagos', 100000, 07045236756),
       (6, 'Idris', 'Isa', 'idiis@hotmail.com', 'Kaduna', 85000, 08034567812);
       
	-- Retrieve name,  email, phone_number and state, if state is Kaduna or Lagos and salary is above 50,000.
    SELECT first_name, last_name, email, phone_no
    FROM employee
    WHERE (state = 'Kaduna' OR  state = 'Lagos')
    AND salary > 50000;

-- Joining Tables with INNER and LEFT JOINs
-- Provide Orders and Customers tables. Ask fellows to display all orders with customer names using an 
-- INNER JOIN and show all customers with or without orders using a LEFT JOIN.
-- create a customer table
create table customer (
customer_id int PRIMARY KEY,
customer_name VARCHAR(50),
customer_address VARCHAR(50)
);

-- Create an order table
create table orders (
order_id int primary key,
order_date date,
order_amount float,
order_status VARCHAR(25)
);

-- add values to tables
INSERT INTO customer (customer_id, customer_name, customer_address)
VALUES (1, 'Fadila', 'No 9 Moddibo Adama Road'),
	(2,'James', 'No 11 Conakry Cresent U/rimi'),
    (3, 'Musa', 'No 4 Abijan Road, Barnawa'),
    (4, 'Aisha', '6B Daura Road Kakuri'),
    (5, 'Ibrahim', '98C bissau Road Malali');
    INSERT INTO orders (order_id, order_date, order_amount, order_status)
    VALUES (116,'2025-12-01',20000, 'Delivered'),
           (117, '2025-12-01', 45000, 'Delivered'),
           (118, '2025-12-12',70000, 'Not Delivered'),
           (119, '2025-12-13', 75000, 'Not Delivered'),
           (120, '2025-12-11', 80000, 'Delivered');
           
alter table orders
add customer_id int;

ALTER TABLE orders 
ADD CONSTRAINT fk_orders foreign key(customer_id)
REFERENCES customer (customer_id);
 
 -- display all orders with customer name
 SELECT customer_name, orders.order_amount,order_status
 FROM customer
 INNER JOIN orders ON customer.customer_id = orders.customer_id;

SELECT customer_name, orders.order_amount,order_status
 FROM customer
 LEFT JOIN orders ON customer.customer_id = orders.customer_id;