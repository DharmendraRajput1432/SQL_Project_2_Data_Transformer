Project 2 -- SQL Joins, Subqueries, Date & String Functions, and Window Functions
Project Overview
This project demonstrates fundamental and intermediate SQL concepts
using a MySQL database named Project_2. It contains three tables:
- Customers -- customer details and registration dates.
- Orders -- customer orders, order dates, and order amounts.
- Employees -- employee details, departments, hire dates, and
  salaries.
The project includes examples of joins, subqueries, date functions,
string functions, window functions, and conditional logic using CASE.
Database and Tables
1. Customers
  Column                Data type             Description
  customer_id         INT (Primary Key)   Unique customer ID
first_name          VARCHAR(50)         Customer first name
last_name           VARCHAR(50)         Customer last name
Email               VARCHAR(100)        Customer email address
Registration_date   DATE                Customer registration date
2. Orders
  Column          Data type             Description
  order_id      INT (Primary Key)   Unique order ID
customer_id   INT                 ID of the customer who placed the order
order_date    DATE                Date the order was placed
amount        DECIMAL(10,2)       Order amount

Orders.customer_id corresponds to Customers.customer_id. The
supplied script does not declare this relationship as a foreign-key
constraint.
3. Employees
  Column         Data type             Description
  emp_id       INT (Primary Key)   Unique employee ID
first_name   VARCHAR(50)         Employee first name
last_name    VARCHAR(50)         Employee last name
deprt        VARCHAR(50)         Employee department
hire_date    DATE                Employee hire date
salary       DECIMAL(10,2)       Employee salary
SQL Concepts Practiced
1. Joins
  Join                                Purpose
  INNER JOIN                        Returns matching customer and order
records.

  LEFT JOIN                         Returns every customer and any
matching order records.

  RIGHT JOIN                        Returns every order and any
matching customer records.
Full outer join using UNION       Combines the results of a left join
and a right join to include
matching and non-matching rows from
both sides.
MySQL note: MySQL does not provide a direct FULL OUTER JOIN
syntax. This project simulates it by combining LEFT JOIN and
RIGHT JOIN results with UNION.
2. Subqueries
- Find customers who have at least one order whose amount is greater
  than the average order amount.
- Find employees whose salary is greater than the average employee
  salary.
3. Date Functions
  Function          Purpose
  YEAR()          Extracts the year from an order date.
MONTH()         Extracts the month number from an order date.
CURDATE()       Returns the current date.
DATEDIFF()      Calculates the number of days between two dates.
DATE_FORMAT()   Formats a date, for example as DD-MMM-YYYY.
4. String Functions
  Function      Purpose
  CONCAT()    Combines first and last names into a full name.
REPLACE()   Replaces a specified part of a string.
UPPER()     Converts a string to uppercase.
LOWER()     Converts a string to lowercase.
TRIM()      Removes leading and trailing spaces.
5. Window Functions
- SUM() OVER (ORDER BY ...) -- calculates a running total of order
  amounts.
- RANK() OVER (ORDER BY ... DESC) -- ranks orders from highest
  amount to lowest amount.
6. Conditional Logic with CASE
- Assigns a discount label based on order amount:
  - Amount greater than 1000: 10% discount.
  - Amount greater than 500: 5% discount.
  - Otherwise: no discount.
- Categorizes employee salaries:
  - Salary greater than 45000: High.
  - Salary from 40000 through 45000: Medium.
  - Salary below 40000: Low.
How to Run the Project
1. Open MySQL Workbench or another MySQL client.
2. Copy the SQL script into a query editor.
3. Execute the database creation, table creation, and INSERT
   statements first.
4. Run each SELECT query to view the result of the corresponding
   exercise.
The script begins with:
CREATE DATABASE Project_2;
USE Project_2;
If the database or tables already exist, handle those existing objects
before rerunning the creation statements.
Notes About the Sample Data
- The project inserts 5 customers, 5 orders, and 5 employees.
- Customer 1 has two orders.
- Customer 4 has no order in the supplied sample data.
- The REPLACE() example searches for John, but none of the sample
  customer first names is John; therefore, the displayed names
  remain unchanged.
- The discount query uses the amount column from Orders.
- The date-difference query uses CURDATE(), so its result changes
  depending on the date when it is executed.
- The salary and discount thresholds are practice rules chosen for
  this exercise.
Skills Demonstrated
- Creating databases and tables
- Inserting records
- Joining related tables
- Writing subqueries with aggregate functions
- Extracting and formatting dates
- Manipulating text with string functions
- Using window functions for running totals and ranking
- Applying business rules with CASE
Tools
- Database: MySQL
- SQL Client: MySQL Workbench (or any compatible MySQL client)
This project is a SQL practice exercise using sample customer, order,
and employee data.
