-- SQL Practice Portfolio
-- Topics demonstrated: CREATE TABLE, INSERT, SELECT, WHERE, ORDER BY,
-- aggregate functions, GROUP BY, HAVING, JOIN, subqueries, UPDATE and DELETE.
-- Practice dataset for learning and demonstration purposes.

CREATE DATABASE IF NOT EXISTS sql_practice_portfolio;
USE sql_practice_portfolio;

-- 1. Create tables
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department_id INT,
    salary DECIMAL(10, 2),
    city VARCHAR(50),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- 2. Insert sample records
INSERT INTO departments (department_id, department_name) VALUES
(1, 'Engineering'),
(2, 'Human Resources'),
(3, 'Finance');

INSERT INTO employees (employee_id, employee_name, department_id, salary, city) VALUES
(101, 'Aarav', 1, 55000, 'Hyderabad'),
(102, 'Diya', 1, 62000, 'Bengaluru'),
(103, 'Ishaan', 2, 42000, 'Hyderabad'),
(104, 'Meera', 3, 50000, 'Chennai'),
(105, 'Kabir', 1, 70000, 'Hyderabad'),
(106, 'Ananya', 3, 48000, 'Bengaluru');

-- 3. Retrieve all employee records
SELECT * FROM employees;

-- 4. Filter employees by city and salary
SELECT employee_name, salary
FROM employees
WHERE city = 'Hyderabad' AND salary > 45000;

-- 5. Sort employees by salary, highest first
SELECT employee_name, salary
FROM employees
ORDER BY salary DESC;

-- 6. Use aggregate functions
SELECT
    COUNT(*) AS total_employees,
    AVG(salary) AS average_salary,
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employees;

-- 7. GROUP BY and HAVING
SELECT department_id, COUNT(*) AS employee_count, AVG(salary) AS average_salary
FROM employees
GROUP BY department_id
HAVING COUNT(*) >= 2;

-- 8. INNER JOIN: show each employee with their department
SELECT e.employee_name, d.department_name, e.salary
FROM employees AS e
INNER JOIN departments AS d
    ON e.department_id = d.department_id;

-- 9. LEFT JOIN: include departments even if they have no employees
SELECT d.department_name, e.employee_name
FROM departments AS d
LEFT JOIN employees AS e
    ON d.department_id = e.department_id;

-- 10. Subquery: employees earning more than the overall average salary
SELECT employee_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- 11. UPDATE: revise one employee's salary
UPDATE employees
SET salary = 57000
WHERE employee_id = 101;

-- 12. DELETE: example of deleting a specific practice record
-- Uncomment only if you want to execute this example.
-- DELETE FROM employees WHERE employee_id = 106;

-- End of SQL Practice Portfolio
