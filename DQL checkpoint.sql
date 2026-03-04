CREATE DATABASE company_db;

CREATE TABLE department(
num_s INT PRIMARY KEY,
department_label VARCHAR(255) NOT NULL,
managers_name VARCHAR(255)
);
SELECT * FROM department;

CREATE TABLE employees(
num_e INT PRIMARY KEY,
employee_name VARCHAR(255),
position VARCHAR(255),
salary DECIMAL(10,2) CHECK(salary>=0),
num_s INT,
CONSTRAINT FK_department_employees
FOREIGN KEY (num_s)
REFERENCES department(num_s)
);
SELECT * FROM employees;

CREATE TABLE project (
num_p INT PRIMARY KEY,
title VARCHAR(255),
startdate DATE,
enddate DATE,
num_s INT,
CONSTRAINT FK_department_project
FOREIGN KEY (num_s)
REFERENCES department(num_s)
);
SELECT * FROM project;

CREATE TABLE employees_project (
employee_role VARCHAR(255),
num_e INT,
num_p INT,
CONSTRAINT FK_employees_project_employees
FOREIGN KEY (num_e)
REFERENCES employees(num_e),

CONSTRAINT FK_employees_project_project
FOREIGN KEY(num_p)
REFERENCES project(num_p)
);
SELECT * FROM employees_project;

INSERT INTO department(num_s,department_label,managers_name)
VALUES
(1,'IT','Alice Johnson'),
(2,'HR', 'Bob Smith'),
(3,'Marketing','Clara Bennett');

INSERT INTO employees(num_e,employee_name,position,salary,num_s)
VALUES
(101,'John Doe','Developer',60000.00,1),
(102,'Jane Smith','Analyst',55000.00,2),
(103,'Mike Brown','Designer',50000.00,3),
(104,'Sarah Johnson','Data Scientist',70000.00,1),
(105,'Emma Wilson','HR Specialist',52000.00,2);

INSERT INTO project(num_p,title,startdate,enddate,num_s)
VALUES
(201,'Website Redesign','2024-01-15','2024-06-30',1),
(202,'Employee Onboarding','2024-03-01','2024-09-01',2),
(203,'Market Research','2024-02-01','2024-07-31',3),
(204,'IT Infrastructure Setup','2024-04-01','2024-12-31',1);

INSERT INTO employees_project(num_e,num_p,employee_role)
VALUES
(101,201,'Frontend Developer'),
(104,201,'Backend Developer'),
(102,202,'Trainer'),
(105,202,'Coordinator'),
(103,203,'Research Lead'),
(101,204,'Network Specialist');

UPDATE employees_project
SET employee_role = 'Full Stack Developer'
WHERE num_e = 101;

DELETE FROM employees_project
WHERE num_e = 103;

DELETE FROM employees
WHERE num_e = 103;

SELECT * FROM department;
SELECT * FROM employees;
SELECT * FROM project;
SELECT * FROM employees_project;

SELECT employee_name,
COUNT (ep.num_p) AS Total_projects
FROM employees e
JOIN employees_project ep ON e.num_e = ep.num_e
GROUP BY employee_name
HAVING COUNT(ep.num_p)>1;

SELECT num_p,department_label,managers_name
FROM employees e
JOIN department d ON d.num_s=e.num_s
JOIN project p ON p.num_s=e.num_s;

SELECT employee_name,title
FROM employees e
JOIN employees_project ep ON e.num_e = ep.num_e
JOIN project p ON p.num_p=ep.num_p
WHERE p.title = 'Website Redesign';

SELECT department_label,managers_name,
COUNT(e.num_e) AS Total_employees
FROM department d
JOIN employees e ON e.num_s = d.num_s
GROUP BY department_label,managers_name
ORDER BY Total_employees DESC;

SELECT employee_name,position,department_label
FROM employees e
JOIN department d ON d.num_s= e.num_s
WHERE salary>60000;

SELECT title AS Project_title,
COUNT(ep.num_e) AS Employees_per_project
FROM project p
JOIN employees_project ep ON ep.num_p = p.num_p
GROUP BY p.title;

SELECT employee_name,title,employee_role
FROM employees e
JOIN employees_project ep ON e.num_e = ep.num_e
JOIN project p ON p.num_p = ep.num_p;

SELECT d.department_label,d.managers_name,
SUM(e.salary) AS Total_salary_expenditure
FROM department d
JOIN employees e ON e.num_s = d.num_s
GROUP BY department_label,managers_name;











