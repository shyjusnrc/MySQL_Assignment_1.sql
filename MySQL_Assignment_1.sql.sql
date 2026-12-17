CREATE DATABASE employee;
USE employee;
CREATE TABLE Departments (
    department_id INT,
    department_name VARCHAR(100)
);
CREATE TABLE Location (
    location_id INT,
    location VARCHAR(100)
);
CREATE TABLE Employees (
    employee_id INT,
    employee_name VARCHAR(100),
    gender CHAR(1),
    age INT,
    hire_date DATE,
    designation VARCHAR(50),
    salary DECIMAL(10, 2),
    department_id INT,
    location_id INT
);
ALTER TABLE Employees 
ADD COLUMN email VARCHAR(100);
ALTER TABLE Employees 
MODIFY COLUMN designation VARCHAR(150);
ALTER TABLE Employees 
DROP COLUMN age;
ALTER TABLE Employees 
RENAME COLUMN hire_date TO date_of_joining;
RENAME TABLE Departments TO Departments_Info;

RENAME TABLE Location TO Locations;
TRUNCATE TABLE Employees;
DROP TABLE Employees;

DROP DATABASE employee;
DROP DATABASE IF EXISTS employee;
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    gender CHAR(1) CHECK (gender IN ('M', 'F')),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    salary DECIMAL(10, 2),
    department_id INT,
    location_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);

