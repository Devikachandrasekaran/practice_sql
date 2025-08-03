use zepto_db;
SELECT * FROM zepto_products LIMIT 10;


create table zepto(
sku_id SERIAL PRIMARY KEY,
category varchar(120),
name varchar(150) not null,
mrp numeric(8,2),
discountPercent Numeric(5,2),
availableQuantity integer,
discountedSellingPrice Numeric(8,3),
weightInGms Integer,
outOfStock boolean,
quantity integer
);

show tables;
select count(*) from zepto_v2;
select * from zepto_v2
limit 10;

select * from zepto_v2 
where name is null
or
category is null
or
mrp is null
or
discountPercent is null
or
discountedSellingPrice is null
or
availableQuantity is null
or
weightInGms is null
or
outOfStock is null
or
quantity is null;


select distinct category from zepto_v2
order by category;


select outOfstock,count(sku_id)
from zepto_v2
group by outOfStock;


-- products with price=0 

select *from zepto_v2
where mrp=0 or discountedSellingPrice=0;

delete from zepto_v2
where mrp =0 ;


update zepto
set mrp =mrp/100.0,
discountedSellingPrice=discountedSellingPrice/100.0;

select * from students;






CREATE DATABASE student_management;
CREATE DATABASE student_management;
USE student_management;
CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    dob DATE,
    address TEXT,
    contact VARCHAR(15),
    enrollment VARCHAR(20)
);
CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100),
    prerequisites TEXT,
    credits INT
);
CREATE TABLE schedules (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT,
    instructor VARCHAR(100),
    classroom VARCHAR(100),
    start_time TIME,
    end_time TIME,
    FOREIGN KEY (course_id) REFERENCES courses(id)
);
CREATE TABLE schedules (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT,
    instructor VARCHAR(100),
    classroom VARCHAR(100),
    start_time TIME,
    end_time TIME,
    FOREIGN KEY (course_id) REFERENCES courses(id)
);
USE subqueries;
CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    dob DATE,
    dept VARCHAR(50),
    city VARCHAR(50),
    salary INT
);
INSERT INTO employee (id, name, age, gender, dob, dept, city, salary) VALUES
(1, 'Alice', 28, 'Female', '1996-03-12', 'HR', 'Mumbai', 50000),
(2, 'Bob', 32, 'Male', '1992-05-20', 'Finance', 'Delhi', 60000),
(3, 'Charlie', 26, 'Male', '1998-08-14', 'IT', 'Bangalore', 55000),
(4, 'David', 35, 'Male', '1989-01-23', 'IT', 'Chennai', 70000),
(5, 'Eva', 30, 'Female', '1994-04-10', 'HR', 'Mumbai', 52000),
(6, 'Frank', 29, 'Male', '1995-12-01', 'Sales', 'Kolkata', 48000),
(7, 'Grace', 27, 'Female', '1997-06-25', 'Finance', 'Delhi', 62000),
(8, 'Hannah', 31, 'Female', '1993-11-18', 'Marketing', 'Bangalore', 51000),
(9, 'Ian', 34, 'Male', '1990-02-28', 'Sales', 'Hyderabad', 53000),
(10, 'Jack', 28, 'Male', '1996-07-15', 'IT', 'Pune', 56000),
(11, 'Karen', 33, 'Female', '1991-09-09', 'Finance', 'Mumbai', 64000),
(12, 'Leo', 25, 'Male', '1999-10-05', 'HR', 'Delhi', 47000),
(13, 'Mona', 29, 'Female', '1995-03-30', 'Marketing', 'Bangalore', 58000),
(14, 'Nina', 36, 'Female', '1988-12-22', 'Finance', 'Kolkata', 60000),
(15, 'Oscar', 31, 'Male', '1993-05-17', 'IT', 'Chennai', 59000),
(16, 'Paul', 27, 'Male', '1997-01-01', 'Sales', 'Delhi', 45000),
(17, 'Quincy', 30, 'Male', '1994-06-08', 'HR', 'Mumbai', 51000),
(18, 'Rachel', 28, 'Female', '1996-02-19', 'Finance', 'Hyderabad', 57000),
(19, 'Steve', 35, 'Male', '1989-08-11', 'IT', 'Bangalore', 61000),
(20, 'Tina', 26, 'Female', '1998-09-04', 'Marketing', 'Chennai', 49000);
CREATE DATABASE subqueries;
USE subqueries;
CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    dob DATE,
    dept VARCHAR(50),
    city VARCHAR(50),
    salary INT
);
INSERT INTO employee (id, name, age, gender, dob, dept, city, salary) VALUES
(1, 'Alice', 28, 'Female', '1996-03-12', 'HR', 'Mumbai', 50000),
(2, 'Bob', 32, 'Male', '1992-05-20', 'Finance', 'Delhi', 60000),
(3, 'Charlie', 26, 'Male', '1998-08-14', 'IT', 'Bangalore', 55000),
(4, 'David', 35, 'Male', '1989-01-23', 'IT', 'Chennai', 70000),
(5, 'Eva', 30, 'Female', '1994-04-10', 'HR', 'Mumbai', 52000),
(6, 'Frank', 29, 'Male', '1995-12-01', 'Sales', 'Kolkata', 48000),
(7, 'Grace', 27, 'Female', '1997-06-25', 'Finance', 'Delhi', 62000),
(8, 'Hannah', 31, 'Female', '1993-11-18', 'Marketing', 'Bangalore', 51000),
(9, 'Ian', 34, 'Male', '1990-02-28', 'Sales', 'Hyderabad', 53000),
(10, 'Jack', 28, 'Male', '1996-07-15', 'IT', 'Pune', 56000),
(11, 'Karen', 33, 'Female', '1991-09-09', 'Finance', 'Mumbai', 64000),
(12, 'Leo', 25, 'Male', '1999-10-05', 'HR', 'Delhi', 47000),
(13, 'Mona', 29, 'Female', '1995-03-30', 'Marketing', 'Bangalore', 58000),
(14, 'Nina', 36, 'Female', '1988-12-22', 'Finance', 'Kolkata', 60000),
(15, 'Oscar', 31, 'Male', '1993-05-17', 'IT', 'Chennai', 59000),
(16, 'Paul', 27, 'Male', '1997-01-01', 'Sales', 'Delhi', 45000),
(17, 'Quincy', 30, 'Male', '1994-06-08', 'HR', 'Mumbai', 51000),
(18, 'Rachel', 28, 'Female', '1996-02-19', 'Finance', 'Hyderabad', 57000),
(19, 'Steve', 35, 'Male', '1989-08-11', 'IT', 'Bangalore', 61000),
(20, 'Tina', 26, 'Female', '1998-09-04', 'Marketing', 'Chennai', 49000);
SELECT * FROM employee;
select avg(salary) from employees;
CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    dob DATE,
    dept VARCHAR(50),
    city VARCHAR(50),
    salary INT
);
CREATE DATABASE subqueries;
CREATE DATABASE subqueries;
CREATE DATABASE subqueries;
USE subqueries;
CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    dob DATE,
    dept VARCHAR(50),
    city VARCHAR(50),
    salary INT
);
INSERT INTO employee (id, name, age, gender, dob, dept, city, salary) VALUES
(1, 'Alice', 28, 'Female', '1996-03-12', 'HR', 'Mumbai', 50000),
(2, 'Bob', 32, 'Male', '1992-05-20', 'Finance', 'Delhi', 60000),
(3, 'Charlie', 26, 'Male', '1998-08-14', 'IT', 'Bangalore', 55000),
(4, 'David', 35, 'Male', '1989-01-23', 'IT', 'Chennai', 70000),
(5, 'Eva', 30, 'Female', '1994-04-10', 'HR', 'Mumbai', 52000),
(6, 'Frank', 29, 'Male', '1995-12-01', 'Sales', 'Kolkata', 48000),
(7, 'Grace', 27, 'Female', '1997-06-25', 'Finance', 'Delhi', 62000),
(8, 'Hannah', 31, 'Female', '1993-11-18', 'Marketing', 'Bangalore', 51000),
(9, 'Ian', 34, 'Male', '1990-02-28', 'Sales', 'Hyderabad', 53000),
(10, 'Jack', 28, 'Male', '1996-07-15', 'IT', 'Pune', 56000),
(11, 'Karen', 33, 'Female', '1991-09-09', 'Finance', 'Mumbai', 64000),
(12, 'Leo', 25, 'Male', '1999-10-05', 'HR', 'Delhi', 47000),
(13, 'Mona', 29, 'Female', '1995-03-30', 'Marketing', 'Bangalore', 58000),
(14, 'Nina', 36, 'Female', '1988-12-22', 'Finance', 'Kolkata', 60000),
(15, 'Oscar', 31, 'Male', '1993-05-17', 'IT', 'Chennai', 59000),
(16, 'Paul', 27, 'Male', '1997-01-01', 'Sales', 'Delhi', 45000),
(17, 'Quincy', 30, 'Male', '1994-06-08', 'HR', 'Mumbai', 51000),
(18, 'Rachel', 28, 'Female', '1996-02-19', 'Finance', 'Hyderabad', 57000),
(19, 'Steve', 35, 'Male', '1989-08-11', 'IT', 'Bangalore', 61000),
(20, 'Tina', 26, 'Female', '1998-09-04', 'Marketing', 'Chennai', 49000);
INSERT INTO employee (id, name, age, gender, dob, dept, city, salary) VALUES
(1, 'Alice', 28, 'Female', '1996-03-12', 'HR', 'Mumbai', 50000),
(2, 'Bob', 32, 'Male', '1992-05-20', 'Finance', 'Delhi', 60000),
(3, 'Charlie', 26, 'Male', '1998-08-14', 'IT', 'Bangalore', 55000),
(4, 'David', 35, 'Male', '1989-01-23', 'IT', 'Chennai', 70000),
(5, 'Eva', 30, 'Female', '1994-04-10', 'HR', 'Mumbai', 52000),
(6, 'Frank', 29, 'Male', '1995-12-01', 'Sales', 'Kolkata', 48000),
(7, 'Grace', 27, 'Female', '1997-06-25', 'Finance', 'Delhi', 62000),
(8, 'Hannah', 31, 'Female', '1993-11-18', 'Marketing', 'Bangalore', 51000),
(9, 'Ian', 34, 'Male', '1990-02-28', 'Sales', 'Hyderabad', 53000),
(10, 'Jack', 28, 'Male', '1996-07-15', 'IT', 'Pune', 56000),
(11, 'Karen', 33, 'Female', '1991-09-09', 'Finance', 'Mumbai', 64000),
(12, 'Leo', 25, 'Male', '1999-10-05', 'HR', 'Delhi', 47000),
(13, 'Mona', 29, 'Female', '1995-03-30', 'Marketing', 'Bangalore', 58000),
(14, 'Nina', 36, 'Female', '1988-12-22', 'Finance', 'Kolkata', 60000),
(15, 'Oscar', 31, 'Male', '1993-05-17', 'IT', 'Chennai', 59000),
(16, 'Paul', 27, 'Male', '1997-01-01', 'Sales', 'Delhi', 45000),
(17, 'Quincy', 30, 'Male', '1994-06-08', 'HR', 'Mumbai', 51000),
(18, 'Rachel', 28, 'Female', '1996-02-19', 'Finance', 'Hyderabad', 57000),
(19, 'Steve', 35, 'Male', '1989-08-11', 'IT', 'Bangalore', 61000),
(20, 'Tina', 26, 'Female', '1998-09-04', 'Marketing', 'Chennai', 49000);
SELECT * FROM employee;
SELECT * FROM employee;
CREATE DATABASE subqueries;
CREATE DATABASE subqueries;
USE subqueries;
USE subqueries;
USE subqueries;
USE subqueries;
USE subqueries;
CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    dob DATE,
    dept VARCHAR(50),
    city VARCHAR(50),
    salary INT
);
CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    dob DATE,
    dept VARCHAR(50),
    city VARCHAR(50),
    salary INT
);
INSERT INTO employee (id, name, age, gender, dob, dept, city, salary) VALUES
(1, 'Alice', 28, 'Female', '1996-03-12', 'HR', 'Mumbai', 50000),
(2, 'Bob', 32, 'Male', '1992-05-20', 'Finance', 'Delhi', 60000),
(3, 'Charlie', 26, 'Male', '1998-08-14', 'IT', 'Bangalore', 55000),
(4, 'David', 35, 'Male', '1989-01-23', 'IT', 'Chennai', 70000),
(5, 'Eva', 30, 'Female', '1994-04-10', 'HR', 'Mumbai', 52000),
(6, 'Frank', 29, 'Male', '1995-12-01', 'Sales', 'Kolkata', 48000),
(7, 'Grace', 27, 'Female', '1997-06-25', 'Finance', 'Delhi', 62000),
(8, 'Hannah', 31, 'Female', '1993-11-18', 'Marketing', 'Bangalore', 51000),
(9, 'Ian', 34, 'Male', '1990-02-28', 'Sales', 'Hyderabad', 53000),
(10, 'Jack', 28, 'Male', '1996-07-15', 'IT', 'Pune', 56000),
(11, 'Karen', 33, 'Female', '1991-09-09', 'Finance', 'Mumbai', 64000),
(12, 'Leo', 25, 'Male', '1999-10-05', 'HR', 'Delhi', 47000),
(13, 'Mona', 29, 'Female', '1995-03-30', 'Marketing', 'Bangalore', 58000),
(14, 'Nina', 36, 'Female', '1988-12-22', 'Finance', 'Kolkata', 60000),
(15, 'Oscar', 31, 'Male', '1993-05-17', 'IT', 'Chennai', 59000),
(16, 'Paul', 27, 'Male', '1997-01-01', 'Sales', 'Delhi', 45000),
(17, 'Quincy', 30, 'Male', '1994-06-08', 'HR', 'Mumbai', 51000),
(18, 'Rachel', 28, 'Female', '1996-02-19', 'Finance', 'Hyderabad', 57000),
(19, 'Steve', 35, 'Male', '1989-08-11', 'IT', 'Bangalore', 61000),
(20, 'Tina', 26, 'Female', '1998-09-04', 'Marketing', 'Chennai', 49000);
SELECT * FROM employee;
select avg(salary) from employees;
select avg(salary) from employee;

CREATE PROCEDURE GetHighSalaryEmployees()
BEGIN
    SELECT * FROM employee
    WHERE salary > 50000;



select name,dept,salary
from employee 
where salary>(select avg(salary) from employee);
CREATE PROCEDURE GetHighSalaryEmployees()
BEGIN
    SELECT * FROM employee
    WHERE salary > 50000;
CALL GetHighSalaryEmployees();
CREATE PROCEDURE GetHighSalaryEmployees()
BEGIN
    SELECT * FROM employee
    WHERE salary > 50000;
END;
CALL GetHighSalaryEmployees();
create procedure sortbySalary(in var int)
begin
select name,age,salary
 from employee
 order by salary desc limit var;
 end;
call sortbySalary(3);
select * from employee;
create procedure update_salary(in temp_name varchar(20), new_salary int)
 begin
 update employee set
 salary=new_salary where name=temp_name;
 end;
call update_salary(David,10000000);
select * from employee;
call update_salary(David,10000000);
call update_salary('David',10000000);
call update_salary('David',100000);
create procedure update_salary(in temp_name varchar(20), new_salary int)
 begin
 update employee set
 salary=new_salary where name=temp_name;
create procedure update_salarys(in temp_name varchar(20), new_salary int)
 begin
 update employee set
 salary=new_salary where name=temp_name;
create procedure update_salarys(in temp_name varchar(20), new_salary int)
 begin
 update employee set
 salary=new_salary where name=temp_name;
create procedure update_salarys(in temp_name varchar(20), new_salary int)
 begin
 update employee set
 salary=new_salary where name=temp_name;
 end;


