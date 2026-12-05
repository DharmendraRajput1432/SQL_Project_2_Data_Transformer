CREATE DATABASE Project_2;

USE Project_2;

-- Table 1 
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    Email VARCHAR(100),
    Registration_date DATE
);

INSERT INTO Customers
(customer_id, first_name, last_name, Email, Registration_date)
VALUES
(1, 'Rahul', 'Sharma', 'rahul@gmail.com', '2026-01-15'),
(2, 'Amit', 'Patel', 'amit@gmail.com', '2026-02-20'),
(3, 'Priya', 'Verma', 'priya@gmail.com', '2026-03-10'),
(4, 'Neha', 'Gupta', 'neha@gmail.com', '2026-04-05'),
(5, 'Karan', 'Singh', 'karan@gmail.com', '2026-05-25');


-- Table 2
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10,2)
);

INSERT INTO Orders
(order_id, customer_id, order_date, amount)
VALUES
(101, 1, '2026-06-01', 2500.00),
(102, 2, '2026-06-05', 4500.00),
(103, 3, '2026-06-10', 3200.00),
(104, 1, '2026-06-15', 1800.00),
(105, 5, '2026-06-20', 6000.00);

-- table 3
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    deprt VARCHAR(50),
    hire_date DATE,
    salary DECIMAL(10,2)
);

INSERT INTO Employees
(emp_id, first_name, last_name, deprt, hire_date, salary)
VALUES
(101, 'Rahul', 'Sharma', 'IT', '2022-01-15', 45000),
(102, 'Amit', 'Patel', 'HR', '2021-03-20', 35000),
(103, 'Priya', 'Verma', 'Finance', '2023-06-10', 50000),
(104, 'Neha', 'Gupta', 'Marketing', '2022-09-05', 40000),
(105, 'Karan', 'Singh', 'IT', '2024-02-25', 55000);

-- INNER JOIN :   Retrieve all orders and customer details where orders exist.
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.Email,
    o.order_id,
    o.order_date,
    o.amount
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;

-- LEFT JOIN :  Retrieve all customers and their corresponding orders (if any).
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.order_date,
    o.amount
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id;

-- RIGHT JOIN :  Retrieve all orders and their corresponding customers (if any).
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.order_date,
    o.amount
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id = o.customer_id;

-- Full join: Retrieve all customers and all orders, regardless of matching.
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.order_date,
    o.amount
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id

UNION

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.order_date,
    o.amount
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id = o.customer_id;

-- Subquery – Customers whose order amount is greater than average order amount
SELECT DISTINCT
    c.customer_id,
    c.first_name,
    c.last_name
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id
WHERE o.amount > (
    SELECT AVG(amount)
    FROM Orders
);

-- Subquery – Employees with salaries above average salary
SELECT
    emp_id,
    first_name,
    last_name,
    deprt,
    salary
FROM Employees
WHERE salary > (
    SELECT AVG(salary)
    FROM Employees
);

-- Extract YEAR and MONTH from OrderDate
SELECT
    order_id,
    order_date,
    YEAR(order_date) AS Order_Year,
    MONTH(order_date) AS Order_Month
FROM Orders;

-- Calculate difference in days between order date and current date
SELECT
    order_id,
    order_date,
    CURDATE() AS Current_Date,
    DATEDIFF(CURDATE(), order_date) AS Difference_In_Days
FROM Orders;

-- Format OrderDate into DD-MMM-YYYY
SELECT
    order_id,
    order_date,
    DATE_FORMAT(order_date, '%d-%b-%Y') AS Formatted_Date
FROM Orders;

-- Concatenate FirstName and LastName to form a full name
SELECT
    customer_id,
    CONCAT(first_name, ' ', last_name) AS Full_Name
FROM Customers;

-- Replace part of a string (John with Jonathan)
SELECT
    customer_id,
    first_name,
    REPLACE(first_name, 'John', 'Jonathan') AS Updated_Name
FROM Customers;

-- Convert FirstName to uppercase and LastName to lowercase
SELECT
    customer_id,
    UPPER(first_name) AS First_Name,
    LOWER(last_name) AS Last_Name
FROM Customers;

-- Trim extra spaces from the Email field
SELECT
    customer_id,
    TRIM(Email) AS Clean_Email
FROM Customers;

-- Calculate the running total of Amount for each order
SELECT
    order_id,
    order_date,
    amount,
    SUM(amount) OVER (
        ORDER BY order_date, order_id
    ) AS Running_Total
FROM Orders;

-- Rank orders based on Amount using RANK()
SELECT
    order_id,
    amount,
    RANK() OVER (
        ORDER BY amount DESC
    ) AS Order_Rank
FROM Orders;

-- Assign a discount based on Amount
SELECT
    order_id,
    amount,
    CASE
        WHEN amount > 1000 THEN '10% Discount'
        WHEN amount > 500 THEN '5% Discount'
        ELSE 'No Discount'
    END AS Discount
FROM Orders;

-- Categorize employees' salaries as High, Medium, or Low
SELECT
    emp_id,
    first_name,
    last_name,
    deprt,
    salary,
    CASE
        WHEN salary > 45000 THEN 'High'
        WHEN salary >= 40000 THEN 'Medium'
        ELSE 'Low'
    END AS Salary_Category
FROM Employees;
