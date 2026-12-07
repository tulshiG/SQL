CREATE DATABASE EMPLOYEE
CREATE TABLE departments ("Department_ID" INT PRIMARY KEY,
						  "Department_Name" VARCHAR(50));
INSERT INTO departments VALUES
(1,'Engineering'),
(2,'Human Resources'),
(3,'Finance'),
(4,'Marketing'),
(5,'Sales');
CREATE TABLE employees ("Employee_ID" INT PRIMARY KEY , 
						"Employee_Name" VARCHAR(60),
						"Age" INT,
						"Salary" INT,
						"Department_ID" INT , 
						FOREIGN KEY ("Department_ID") REFERENCES
						departments("Department_ID")
						ON DELETE CASCADE
						ON UPDATE CASCADE);
INSERT INTO employees VALUES
(101,'John Smith',28,75000,1),
(102,'Alice Johnson',25,68000,1),
(103,'Bob Williams',31,55000,2),
(104,'Emma Brown',29,62000,3),
(105,'David Miler',35,80000,1),
(106,'Sophia Davis',26,50000,4),
(107,'James Wilson',30,72000,3),
(108,'Olivia Taylor',27,48000,2),
(109,'Lima Anderson',33,85000,5),
(110,'Ava Thomas',24,45000,4);
CREATE TABLE projects ("Project_ID" INT PRIMARY KEY,
					   "Project_Name" VARCHAR(60),
					   "Employee_ID" INT,
					   FOREIGN KEY("Employee_ID") REFERENCES
					   employees("Employee_ID"),
					   "Budget" INT)
INSERT INTO projects VALUES
(201,'AI Chatbot',101,100000),
(202,'CRM System',102,75000),
(203,'Payroll System',104,50000),
(204,'Recruitment Portal',103,40000),
(205,'Marketing Dashborad',106,35000),
(206,'Mobile Application',105,85000),
(207,'Financial Analytics',107,65000),
(208,'Sales Tracking System',109,55000);

--1. Display all records from the Employees table.
SELECT * FROM employees;
--2. Display only employee names and salaries
SELECT "Employee_Name","Salary" 
FROM employees;
-- 3. Find employees whose salary is greater than 60,000.
SELECT "Employee_Name","Salary" 
FROM employees 
WHERE "Salary">60000;
-- 4. Find employees whose age is between 25 and 30.
SELECT "Employee_Name","Age" 
FROM employees
WHERE "Age" BETWEEN 25 AND 30;
-- 5. Display employees sorted by salary in descending order.
SELECT "Employee_Name","Salary" 
FROM employees 
ORDER BY "Salary" DESC;
-- 6. Find employees working in Department_ID 1
SELECT "Employee_Name","Department_ID" 
FROM employees 
WHERE "Department_ID"=1;
-- 7. Display employees whose names start with the letter 'A'.
SELECT "Employee_Name" 
FROM employees 
WHERE "Employee_Name" 
LIKE 'A%';
-- 8. Find employees with salaries between 50,000 and 75,000.
SELECT "Employee_Name","Salary" 
FROM employees
WHERE "Salary" 
BETWEEN 50000 AND 75000;
-- Aggregate Functions
-- 9. Find the total number of employees.
SELECT COUNT(*) As no_of_employee 
FROM employees;
-- 10. Find the average salary of employees.
SELECT AVG("Salary") as avg_salary 
FROM employees;
--11. Find the highest salary among employees.
SELECT MAX("Salary") as max_salary 
FROM employees;
-- 12. Find the lowest salary among employees.
SELECT MIN("Salary")as min_salary 
FROM employees;
-- 13. Find the total salary paid by the company.
SELECT SUM("Salary") as company_pay_salary 
FROM employees;

-- JOINS
--1.Display employee names along with their department names.
SELECT "Employee_Name","Department_Name" 
FROM employees
INNER JOIN departments 
ON employees."Department_ID"=departments."Department_ID";
-- 2. Display project names along with the employee 
-- names assigned to them.
SELECT "Project_Name","Employee_Name" 
FROM employees
INNER JOIN projects
ON employees."Employee_ID"=projects."Employee_ID"
ORDER BY projects."Project_ID";
-- 3. Display employee name, department name, and project name.
SELECT employees."Employee_ID","Employee_Name",
"Department_Name","Project_Name"
FROM employees
INNER JOIN departments 
ON employees."Department_ID"=departments."Department_ID"
INNER JOIN projects
ON employees."Employee_ID"=projects."Employee_ID";
-- 4.Find all employees who have been assigned a project.
SELECT "Employee_Name","Project_Name" 
FROM employees
LEFT JOIN projects 
ON employees."Employee_ID"=projects."Employee_ID" 
WHERE "Project_Name" is not Null;
-- 5.Display all employees and their projects,
-- including employees who are not assigned to any project.
SELECT "Employee_Name","Project_Name" 
FROM employees
LEFT JOIN projects 
ON employees."Employee_ID"=projects."Employee_ID";
-- 6. Display all departments and their employees.
SELECT "Employee_Name","Department_Name" 
FROM employees
LEFT JOIN departments 
ON employees."Department_ID"=departments."Department_ID" 
ORDER BY employees."Department_ID";
-- 7.Find departments that currently have no employees assigned.
SELECT "Department_Name","Employee_Name" 
FROM departments
LEFT JOIN employees
on departments."Department_ID"=employees."Department_ID" 
WHERE employees."Department_ID" is null;

