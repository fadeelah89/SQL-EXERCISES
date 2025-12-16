-- Group Data and Filter with HAVING
-- Use a Sales table to calculate total sales per salesperson and show only those with sales exceeding $1000.
CREATE TABLE sales (
salesperson_id INT PRIMARY KEY auto_increment,
sales_day1 float,
sales_day2 float,
sales_day3 float,
sales_day4 float,
sales_day5 float
);
Insert into sales (sales_day1, sales_day2, sales_day3, sales_day4, sales_day5)
VALUES (500, 400, 200,200,100),
       (100,50,40,20,100),
       (1000,500,1200,700,2000),
       (100,150,200,200,100),
       (500,300,400,700,1000);
	SELECT * 
    FROM sales;
-- calculate total sales per salesperson and show only those with sales exceeding $1000.
SELECT salesperson_id,
       SUM(sales_day1 + sales_day2 + sales_day3 + sales_day4 + sales_day5) AS Total_sales
FROM sales
GROUP BY salesperson_id
HAVING SUM(sales_day1 + sales_day2 + sales_day3 + sales_day4 + sales_day5) > 1000;
-- create a view of employees in the Engineering department.
CREATE VIEW engineering_Employees AS
SELECT employee_name, department
FROM employees
WHERE department = 'Engineering';
