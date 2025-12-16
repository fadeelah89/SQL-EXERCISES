USE test_db;
-- create a table
CREATE TABLE sample_table(
id INT,
name VARCHAR(50)
);
-- display all tables in test_db
SHOW TABLES;
-- create table students in test_db
CREATE TABLE students (
student_id INT PRIMARY KEY,
student_name VARCHAR(30),
last_name VARCHAR(30)
);
-- insert data into the table 'students'
INSERT INTO students (student_id, student_name,last_name)
VALUES(1, 'John', 'Doe'),
(2, 'Fadila', 'Ibrahim'),
(3, 'Jane', 'Smith');
-- retrieve all data in the 'students' table
SELECT *
FROM students


