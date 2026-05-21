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

INSERT INTO departments (department_id, department_name) VALUES
(1, 'Software Development'),
(2, 'Marketing'),
(3, 'Data Science'),
(4, 'Human Resources'),
(5, 'Product Management'),
(6, 'Content Creation'),
(7, 'Finance'),
(8, 'Design'),
(9, 'Research and Development'),
(10, 'Customer Support'),
(11, 'Business Development'),
(12, 'IT'),
(13, 'Operations');

INSERT INTO location (Location_name) VALUES
('Chennai'),
('Bangalore'),
('Hyderabad'),
('Pune');

INSERT INTO employees (employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary) VALUES
(5001, 'Vihaan Singh', 'M', 27, '2015-01-20', 'Data Analyst', 3, 4, 60000),
(5002, 'Reyansh Singh', 'M', 31, '2015-03-10', 'Network Engineer', 12, 1, 80000),
(5003, 'Aaradhya Iyer', 'F', 26, '2015-05-20', 'Customer Support Executive', 10, 2, 45000),
(5004, 'Kiara Malhotra', 'F', 29, '2015-07-05', NULL, 8, 3, 70000),
(5005, 'Anvi Chaudhary', 'F', 25, '2015-09-11', 'Business Development Executive', 11, 1, 55000),
(5006, 'Dhruv Shetty', 'M', 28, '2015-11-20', 'UI Developer', 8, 2, 65000),
(5007, 'Anushka Singh', 'F', 32, '2016-01-15', 'Marketing Manager', 2, 3, 90000),
(5008, 'Diya Jha', 'F', 27, '2016-03-05', 'Graphic Designer', 8, 4, 70000),
(5009, 'Kiaan Desai', 'M', 30, '2016-05-20', 'Sales Executive', 11, 3, 55000),
(5010, 'Atharv Yadav', 'M', 29, '2016-07-10', 'Systems Administrator', 12, 4, 80000),
(5011, 'Saanvi Patel', 'F', 28, '2016-09-20', 'Marketing Analyst', 2, 1, 60000),
(5012, 'Myra Verma', 'F', 26, '2016-11-05', 'Operations Manager', 13, 2, 95000),
(5013, 'Arnav Rao', 'M', 33, '2017-01-20', 'Customer Success Manager', 10, 3, 75000),
(5014, 'Vihaan Mohan', 'M', 30, '2017-03-10', 'Supply Chain Analyst', 10, 2, 60000),
(5015, 'Ishaan Kumar', 'M', 27, '2017-05-20', 'Financial Analyst', 7, 1, 85000),
(5016, 'Zoya Khan', 'F', 31, '2017-07-05', 'Legal Counsel', 4, 4, 100000),
(5017, 'Kabir Nair', 'M', 28, '2017-09-11', 'IT Support Specialist', 12, 2, 80000),
(5018, 'Ishan Mishra', 'M', 25, '2017-11-20', 'Research Scientist', 9, 3, 75000),
(5019, 'Ishika Patel', 'F', 29, '2018-01-15', 'Talent Acquisition Specialist', 4, 4, 55000),
(5020, 'Aarav Nair', 'M', 32, '2018-03-05', 'Software Engineer', 1, 1, 90000),
(5021, 'Advik Kapoor', 'M', 26, '2018-05-20', 'Finance Analyst', 7, 3, 85000),
(5022, 'Aadhya Iyengar', 'F', 28, '2018-07-10', 'HR Specialist', 4, 4, 60000),
(5023, 'Anika Paul', 'F', 30, '2018-09-20', 'Public Relations Specialist', 2, 2, 70000),
(5024, 'Aryan Shetty', 'M', 27, '2018-11-05', 'Product Manager', 5, 1, 95000),
(5025, 'Avni Iyengar', 'F', 31, '2019-01-20', 'Data Scientist', 3, 4, 100000),
(5026, 'Vivaan Singh', 'M', 29, '2019-03-10', 'Business Analyst', 3, 2, 75000),
(5027, 'Ananya Paul', 'F', 32, '2019-05-20', 'Content Writer', 6, 3, 60000),
(5028, 'Anaya Kapoor', 'F', 26, '2019-07-05', 'Event Coordinator', 6, 1, 60000),
(5029, 'Arjun Kumar', 'M', 33, '2019-09-11', 'Quality Assurance Analyst', 12, 2, 80000),
(5030, 'Sara Iyer', 'F', 28, '2019-11-20', 'Project Manager', 5, 1, 90000);

Select *from departments;
select *from location;
select *from employees;

-- Distinct Values
Select Distinct salary from employees;

-- Alias
Select Age as "Employee_Age", Salary as "Employee_Salary" from employees;

-- Where Clause and Operators
select 
*from employees 
where Salary > 50000 
and hire_date < '2016-01-01';

update employees 
set designation = 'Data Scientist'
where designation is null;

-- Sorting and Grouping data
-- Order By
select *
from employees
order by department_id asc, salary desc;

-- Limit
SELECT *
FROM employees
WHERE YEAR(hire_date) = 2018
ORDER BY hire_date ASC
LIMIT 5;	

-- Aggregate Functions

SELECT SUM(salary) AS Total_salary
FROM employees
WHERE department_id IN (
    SELECT department_id
    FROM departments
    WHERE department_name = 'Finance'
);

select min(Age) 
from employees;

-- GROUP BY
select location_id, max(salary) as Max_sal
from employees 
group by location_id;

select designation, avg(salary) as Avg_sal
from employees 
where designation like '%Analyst%'
group by designation;

-- Having 
select department_id, count(*) as Emp_Count
from employees
group by department_id 
having count(*) < 3;

select location_id, avg(age) as Avg_Age 
from employees
where gender = 'F'
group by location_id
having avg(age) < 30;

-- Joins
SELECT e.employee_name, e.designation, d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

select d.Department_name, count(employee_id) as Total_employees 
from departments d
left join employees e
on d.department_id = e.department_id
group by d.department_name;
 	
SELECT l.location_id, e.employee_name
FROM employees e
RIGHT JOIN location l
ON e.location_id = l.location_id
Order by l.location_id;

















































