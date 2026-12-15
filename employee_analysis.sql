CREATE DATABASE EmployeeDB;
USE EmployeeDB;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT,
    salary DECIMAL(10,2),
    joining_date DATE,
    city VARCHAR(50),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

INSERT INTO Departments VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Marketing');

INSERT INTO Employees VALUES
(101, 'Aman', 1, 65000, '2024-01-15', 'Delhi'),
(102, 'Riya', 2, 48000, '2023-06-10', 'Mumbai'),
(103, 'Karan', 1, 72000, '2022-09-20', 'Delhi'),
(104, 'Sneha', 3, 55000, '2024-03-05', 'Pune'),
(105, 'Rahul', 4, 45000, '2023-11-12', 'Jaipur'),
(106, 'Priya', 1, 80000, '2021-07-18', 'Bangalore'),
(107, 'Arjun', 3, 60000, '2022-05-25', 'Delhi'),
(108, 'Neha', 2, 52000, '2024-02-14', 'Pune');


SELECT * FROM Employees;

-- 2. Employees earning more than 50,000
SELECT employee_name, salary
FROM Employees
WHERE salary > 50000
ORDER BY salary DESC;

-- 3. Average salary by department
SELECT d.department_name,
       ROUND(AVG(e.salary), 2) AS average_salary
FROM Employees e
JOIN Departments d
ON e.department_id = d.department_id
GROUP BY d.department_name;

-- 4. Number of employees in each department
SELECT d.department_name,
       COUNT(e.employee_id) AS total_employees
FROM Departments d
LEFT JOIN Employees e
ON d.department_id = e.department_id
GROUP BY d.department_name;

-- 5. Highest paid employee
SELECT employee_name, salary
FROM Employees
WHERE salary = (SELECT MAX(salary) FROM Employees);

-- 6. Employees with their department names
SELECT e.employee_name,
       d.department_name,
       e.salary,
       e.city
FROM Employees e
JOIN Departments d
ON e.department_id = d.department_id;

-- 7. Departments having average salary above 55,000
SELECT d.department_name,
       AVG(e.salary) AS average_salary
FROM Employees e
JOIN Departments d
ON e.department_id = d.department_id
GROUP BY d.department_name
HAVING AVG(e.salary) > 55000;

-- 8. Employees earning above company average
SELECT employee_name, salary
FROM Employees
WHERE salary > (SELECT AVG(salary) FROM Employees)
ORDER BY salary DESC;

-- 9. Salary statistics
SELECT
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary,
    ROUND(AVG(salary), 2) AS average_salary
FROM Employees;

-- 10. Employees from Delhi
SELECT employee_name, salary, city
FROM Employees
WHERE city = 'Delhi'
ORDER BY salary DESC;
