-- 1-Create a new database named "CompanyDB."
CREATE DATABASE CompanyDB

-- 2- Create a schema named "Sales" within the "CompanyDB" database.
USE CompanyDB;
GO
CREATE SCHEMA Sales;
GO

-- 3- Create a table named "employees" with columns: 
CREATE TABLE Sales.EMPLOYEES (
    employee_id INT NOT NULL PRIMARY KEY ,
    first_name  VARCHAR(50) NOT NULL,
    last_name   VARCHAR(50) NOT NULL,
    salary      DECIMAL(10,2) NOT NULL
);

-- 4- Alter the "employees" table to add a new column named "hire_date" with the data type DATE.

ALTER TABLE Sales.EMPLOYEES
ADD hire_date DATE;
GO
-- 5-Add mock data to this table using Mockaroo.
create table Sales.EMPLOYEES (
	id INT,
	first_name VARCHAR(50),
	last_name VARCHAR(50),
	salary INT,
	hire_date VARCHAR(1)
);
insert into Sales.Employees (id, first_name, last_name, salary, hire_date) values (1, 'Catha', 'Crafts', 7146, 'error: undefined method `id'' for nil:NilClass');
insert into Sales.Employees (id, first_name, last_name, salary, hire_date) values (2, 'Sadie', 'Tiesman', 7407, 'error: undefined method `id'' for nil:NilClass');
insert into Sales.Employees (id, first_name, last_name, salary, hire_date) values (3, 'Emelia', 'Woodeson', 8430, 'error: undefined method `id'' for nil:NilClass');
insert into Sales.Employees (id, first_name, last_name, salary, hire_date) values (4, 'Kellby', 'Manners', 5182, 'error: undefined method `id'' for nil:NilClass');
insert into Sales.Employees (id, first_name, last_name, salary, hire_date) values (5, 'Bette-ann', 'Gerler', 5499, 'error: undefined method `id'' for nil:NilClass');
insert into Sales.Employees (id, first_name, last_name, salary, hire_date) values (6, 'Doro', 'Cradock', 11110, 'error: undefined method `id'' for nil:NilClass');
insert into Sales.Employees (id, first_name, last_name, salary, hire_date) values (7, 'Roby', 'Furbank', 11869, 'error: undefined method `id'' for nil:NilClass');
insert into Sales.Employees (id, first_name, last_name, salary, hire_date) values (8, 'Cash', 'Hastwall', 5313, 'error: undefined method `id'' for nil:NilClass');
insert into Sales.Employees (id, first_name, last_name, salary, hire_date) values (9, 'Fey', 'Paolino', 8694, 'error: undefined method `id'' for nil:NilClass');
insert into Sales.Employees (id, first_name, last_name, salary, hire_date) values (10, 'Ricki', 'Robbert', 10581, 'error: undefined method `id'' for nil:NilClass');

-- *DATA MANIPULATION Exercises*

-- 1-Select all columns from the "employees" table.

SELECT *
FROM Sales.Employees;
GO

-- 2- Retrieve only the "first_name" and "last_name" columns from the "employees" table.

SELECT first_name, last_name
FROM Sales.Employees;
GO

-- 3-Retrieve "full name" as a one column from "first_name" and "last_name" columns from the "employees" table.

SELECT 
    first_name + ' ' + last_name AS full_name
FROM Sales.Employees;

-- 4- Show the average salary of all employees. (Use AVG() function)
SELECT AVG(salary) AS average_salary
FROM Sales.Employees;

-- 5-Select employees whose salary is greater than 50000.
SELECT *
FROM Sales.Employees
WHERE salary > 50000;

-- 6-Retrieve employees hired in the year 2020.
SELECT *
FROM Sales.Employees
WHERE YEAR(hire_date) = 2020;

-- 7- list employees whose last names start with 'S'.

SELECT *
FROM Sales.Employees
WHERE last_name LIKE 'S%';

-- 8-Display the top 10 highest-paid employees.
 
 SELECT TOP 10 *
FROM Sales.Employees
ORDER BY salary DESC;

-- 9- Find employees with salaries between 40000 and 60000.
SELECT *
FROM Sales.Employees
WHERE salary BETWEEN 40000 AND 60000;

-- 10 - Show employees with names containing the substring 'man'.
 
 SELECT *
FROM Sales.Employees
WHERE first_name LIKE '%man%'
   OR last_name LIKE '%man%';

-- 11-Display employees with a NULL value in the "hire_date" column.

SELECT *
FROM Sales.Employees
WHERE hire_date IS NULL;

-- 12- Select employees with a salary in the set (40000, 45000, 50000).
SELECT *
FROM Sales.Employees
WHERE salary IN (40000, 45000, 50000);

--13-Retrieve employees hired between '2020-01-01' and '2021-01-01'.
SELECT *
FROM Sales.Employees
WHERE hire_date BETWEEN '2020-01-01' AND '2021-01-01';

-- 14- List employees with salaries in descending order.
SELECT *
FROM Sales.Employees
ORDER BY salary DESC;

-- 15-Show the first 5 employees ordered by "last_name" in ascending order.
SELECT TOP 5 *
FROM Sales.Employees
ORDER BY last_name ASC;

-- 16-Display employees with a salary greater than 55000 and hired in 2020.
SELECT *
FROM Sales.Employees
WHERE salary > 55000
  AND YEAR(hire_date) = 2020;
-- 17-Select employees whose first name is 'John' or 'Jane'.
SELECT *
FROM Sales.Employees
WHERE first_name IN ('John', 'Jane');

-- 18-List employees with a salary ≤ 55000 and a hire date after '2022-01-01'.
SELECT *
FROM Sales.Employees
WHERE salary <= 55000
  AND hire_date > '2022-01-01';

  -- 19- Retrieve employees with a salary greater than the average salary.
SELECT *
FROM Sales.Employees
WHERE salary > (SELECT AVG(salary) FROM Sales.Employees);

-- 20-Display the 3rd to 7th highest-paid employees. (Use OFFSET and FETCH)


SELECT *
FROM Sales.Employees
ORDER BY salary DESC
    OFFSET 2 ROWS      
    FETCH NEXT 5 ROWS ONLY;  

-- 21- List employees hired after '2021-01-01' in alphabetical order.

SELECT *
FROM Sales.Employees
WHERE hire_date > '2021-01-01'
ORDER BY last_name ASC, first_name ASC;

-- 22- Retrieve employees with a salary > 50000 and last name not starting with 'A'.
SELECT *
FROM Sales.Employees
WHERE salary > 50000
  AND last_name NOT LIKE 'A%';

-- 23- Display employees with a salary that is not NULL.
SELECT *
FROM Sales.Employees
WHERE salary IS NOT NULL;

-- 24- Show employees with names containing 'e' or 'i' and a salary > 45000.


SELECT *
FROM Sales.Employees
WHERE (first_name LIKE '%e%' OR last_name LIKE '%e%' 
    OR first_name LIKE '%i%' OR last_name LIKE '%i%')
  AND salary > 45000;

  -- *JOIN-RELATED EXERCISES*--
-- 25-  Create a new table named "departments" with columns:

CREATE TABLE Sales.Departments (
    department_id   INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    manager_id      INT,
    CONSTRAINT FK_Departments_Manager 
        FOREIGN KEY (manager_id) REFERENCES Sales.Employees(employee_id)
);

-- 26-Assign each employee to a department by creating a "department_id" column in "employees" and making it a foreign key referencing "departments".department_id.
ALTER TABLE Sales.Employees
ADD department_id INT;
GO
ALTER TABLE Sales.Employees
ADD CONSTRAINT FK_Employees_Department
    FOREIGN KEY (department_id) REFERENCES Sales.Departments(department_id);
GO

-- 27-Retrieve all employees with their department names (Use INNER JOIN).
SELECT e.employee_id,
       e.first_name,
       e.last_name,
       e.salary,
       d.department_name
FROM Sales.Employees e
INNER JOIN Sales.Departments d
    ON e.department_id = d.department_id;

-- 28-Retrieve employees who don’t belong to any department (Use LEFT JOIN and check for NULL).
SELECT e.employee_id,
       e.first_name,
       e.last_name,
       e.salary
FROM Sales.Employees e
LEFT JOIN Sales.Departments d
    ON e.department_id = d.department_id
WHERE d.department_id IS NULL;

-- 29-Show all departments and their employee count (Use JOIN and GROUP BY).
SELECT d.department_id,
       d.department_name,
       COUNT(e.employee_id) AS employee_count
FROM Sales.Departments d
LEFT JOIN Sales.Employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- 30- Retrieve the highest-paid employee in each department (Use JOIN and MAX(salary)).
SELECT d.department_id,
       d.department_name,
       e.employee_id,
       e.first_name,
       e.last_name,
       e.salary
FROM Sales.Departments d
INNER JOIN Sales.Employees e 
    ON d.department_id = e.department_id
WHERE e.salary = (
    SELECT MAX(salary)
    FROM Sales.Employees
    WHERE department_id = d.department_id)

