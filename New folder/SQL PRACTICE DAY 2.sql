-- create a database
CREATE database school_db;
-- use school_db
USE school_db;
-- create three tables in the database
CREATE TABLE students (
student_id INT PRIMARY KEY,
first_name VARCHAR(50),
last_name VARCHAR(50),
birth_date DATE
);
CREATE TABLE courses (
course_id INT PRIMARY KEY,
course_name VARCHAR(50),
credits INT
);
CREATE TABLE enrollments (
enrollment_id INT PRIMARY KEY,
student_id INT,
course_id INT,
FOREIGN KEY (student_id) REFERENCES students (student_id),
FOREIGN KEY (course_id) REFERENCES courses (course_id)
);
-- display tables
SHOW TABLES;

-- alter table 'students' to add email column
ALTER TABLE students
ADD email VARCHAR(50);

-- insert data into tables
INSERT INTO students (student_id, first_name, last_name, birth_date, email)
VALUES (1, 'John', 'Samuel', '1989-12-09', 'john.sam@gmail.com'), 
       (2, 'Friday', 'Josh', '1990-09-11', 'frijosh@gmail.com');

INSERT INTO courses (course_id, course_name, credits)
VALUES (101, 'Introduction to statistics', 3),
       (102, 'Ethics', 3);
       
INSERT INTO enrollments (enrollment_id, student_id, course_id)
VALUES (1001, 1, 101),
       (1002, 2, 102);
