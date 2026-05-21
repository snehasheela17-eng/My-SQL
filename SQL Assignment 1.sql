-- Database creation 
CREATE DATABASE employee;
USE employee;

-- Table Creations 
Create Table Departments(department_id int, department_name varchar(100));
Create Table Location(Location_id int, Location varchar(30));
Create Table Employees(
Employee_id int, 
Employee_name varchar(50), 
Gender enum('M', 'F'), 
Age int, 
Hire_date date, 
Designation varchar(100), 
Deparment_id int, 
Location_id int, 
Salary decimal(10,2));

-- Alter 
Alter Table Employees add Email varchar(100);

-- Modify
Alter Table Employees Modify Designation varchar(150);

-- Drop 
Alter Table Employees Drop Age;

-- Rename 
Alter Table Employees Rename column Hire_date to Date_of_Joining;

-- Rename Table 
Rename Table departments to Departments_Info;
Rename Table location to Locations;

-- Truncate 
TRUNCATE TABLE Employees;

-- Drop Table and Database
Drop Table Employees;
Drop Database employee;

 -- Recreation of database and tables
DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;

-- Constraints
Create Table Departments(
Department_id int Primary key,
Department_name varchar(100) Not Null unique);

Create Table Location(
Location_id int Auto_increment Primary key,
Location_name varchar(100) Not Null unique);

Create Table Employees(
employee_id int Primary key,
employee_name varchar(50) Not null,
Gender char(1) check (Gender in ('M', 'F')),
Age int check (age>=18),
designation VARCHAR(100),
    salary DECIMAL(10,2),
    hire_date DATE DEFAULT(CURRENT_DATE),
    department_id INT,
    location_id INT,

    CONSTRAINT fk_department
        FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),

    CONSTRAINT fk_location
        FOREIGN KEY (location_id)
        REFERENCES Location(location_id)
);