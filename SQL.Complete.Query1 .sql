-- LIST DOWN EXISTING DATABASES
EXEC sp_databases
SELECT name FROM sys.databases




-- CREATING A DB
CREATE database school_db
CREATE database demo_db



USE school_db
SELECT DB_NAME()-- TO CHECK WHICH DATABASE WE ARE CURRENTLY USING




-- CRUD OPERATIONS i.e CREATE,READ,UPDATE AND DELETE 
CREATE TABLE students(

students_id INT,
name VARCHAR(100),
age INT,
grade INT

);



-- CHECKING EXISTING TABLE 
EXEC sp_help 'students'

-- INSERTING DATA
INSERT INTO students(students_id, name, age , grade )
VALUES(101,'Raman',10,5)

INSERT INTO students(students_id, name, age , grade )
VALUES(102,'Sham',12,7) , (103,'Billie',14,9)

INSERT INTO students
VALUES(104,'Madhav',16,11)





-- READING DATA 
SELECT  * FROM students
SELECT name FROM students



-- UPDATING DATA 
UPDATE students 
SET grade = 12
WHERE students_id = 103



-- DELETING DATA - TO REMOVE DATA AS PER CERTAIN  CONDITIONS 
DELETE FROM students 
WHERE students_id= 104



-- TO REMOVE WHOLE DATA BY USING DELETE FUNCTION
DELETE FROM students
WHERE 1=1


-- TRUNCATE - TO REMOVE WHOLE DATA FROM A TABLE 
TRUNCATE table students



exec sp_rename
'students12' , 'students'

-- CONSTRAINT 

-- PRIMARY KEY CONSTRAINT 

-- IF U NEED TO USE TWO OR MORE COLUMNS TO UNIQUELY  IDENTIFY A RECORD
-- CONSTRAINT PK_OrderDetails PRIMARY KEY(OrderID , ProductID)



-- DEFAULT CONSTRAINT 
-- CREATE TABLE account (

--id INT identity(1,1) Primary key ,-identity- IT WORKS LIKE AUTO-INCREEMENT ,USUALLY FOR PRIMARY KEY
-- i.e starts at 1 and increase by at each time

-- name VARCHAR(100) Not null , 
-- email VARCHAR(100) unique ,
-- Created_at DATETIME DEFAULT GETDATE() );



-- TASK CREATING EMPLOYEE TABLE 
CREATE DATABASE bank_db
use bank_db

CREATE TABLE employees (


    emp_id INT IDENTITY(101,1) PRIMARY KEY,

    fname VARCHAR(50) NOT NULL,

    lname VARCHAR(50) NOT NULL,

    email VARCHAR(100) NOT NULL UNIQUE,

    job_title VARCHAR(50) NOT NULL, 

    department VARCHAR(50),    

    salary DECIMAL(10,2) DEFAULT 30000.00,

    hire_date DATE NOT NULL DEFAULT CONVERT(date, GETDATE()),

    city VARCHAR(50)

);

EXEC sp_help 'employees'


INSERT INTO employees

(fname, lname, email, job_title, department, salary, hire_date, city)

VALUES

('Aarav', 'Sharma', 'aarav.sharma@example.com', 'Director', 'Management', 180000, '2019-02-10', 'Mumbai'),

('Diya', 'Patel', 'diya.patel@example.com', 'Lead Engineer', 'Tech', 120000, '2020-08-15', 'Bengaluru'),

('Rohan', 'Mehra', 'rohan.mehra@example.com', 'Software Engineer', 'Tech', 85000, '2022-05-20', 'Bengaluru'),

('Priya', 'Singh', 'priya.singh@example.com', 'HR Manager', 'Human Resources', 95000, '2019-11-05', 'Mumbai'),

('Arjun', 'Kumar', 'arjun.kumar@example.com', 'Data Scientist', 'Tech', 110000, '2021-07-12', 'Hyderabad'),

('Ananya', 'Gupta', 'ananya.gupta@example.com', 'Marketing Lead', 'Marketing', 90000, '2020-03-01', 'Delhi'),

('Vikram', 'Reddy', 'vikram.reddy@example.com', 'Sales Executive', 'Sales', 75000, '2023-01-30', 'Mumbai'),

('Sameera', 'Rao', 'sameera.rao@example.com', 'Software Engineer', 'Tech', 88000, '2023-06-25', 'Pune'),

('Ishaan', 'Verma', 'ishaan.verma@example.com', 'Recruiter', 'Human Resources', 65000, '2022-09-01', 'Mumbai'),

('Kavya', 'Joshi', 'kavya.joshi@example.com', 'Product Designer', 'Design', 92000, '2021-04-18', 'Bengaluru'),

('Zain', 'Khan', 'zain.khan@example.com', 'Sales Manager', 'Sales', 115000, '2019-09-14', 'Delhi'),

('Nisha', 'Desai', 'nisha.desai@example.com', 'Jr. Data Analyst', 'Tech', 70000, '2024-02-01', 'Hyderabad'),

('Aditya', 'Nair', 'aditya.nair@example.com', 'Marketing Analyst', 'Marketing', 68000, '2022-10-10', 'Delhi'),

('Fatima', 'Ali', 'fatima.ali@example.com', 'Sales Executive', 'Sales', 78000, '2022-11-22', 'Mumbai'),

('Kabir', 'Shah', 'kabir.shah@example.com', 'DevOps Engineer', 'Tech', 105000, '2020-12-01', 'Pune');

SELECT * FROM employees


-- DEFAULT CHECKING FOR HIRE DATE AND SALARY
INSERT INTO employees

(fname, lname, email, job_title, department, city)

VALUES

('Aarav', 'Verma', 'aarav.verma@example.com', 'Director', 'Management', 'Mumbai')


-- WHERE CLAUSE 
SELECT * FROM employees WHERE emp_id=111
SELECT * FROM employees WHERE department != 'Sales'
SELECT * FROM employees WHERE salary > 100000
SELECT * FROM employees WHERE hire_date > '2020-12-31'


-- DISTINCT CLAUSE
SELECT DISTINCT department FROM employees 


-- ORDER BY CLAUSE
SELECT * FROM employees ORDER BY salary
SELECT * FROM employees ORDER BY salary DESC -- SORTING IN DESCENDING ORDER
SELECT department, fname FROM employees ORDER BY department, fname


-- LIKE CLAUSE 
SELECT * FROM employees WHERE department LIKE '%man%'
SELECT * FROM employees WHERE fname LIKE '%a'-- ends with a  
SELECT * FROM employees WHERE fname LIKE 'a%'-- starts with a 
SELECT * FROM employees WHERE email LIKE '%gupta%'
SELECT * FROM employees WHERE fname LIKE '%a'
SELECT * FROM employees WHERE fname LIKE '[ABCDE]%'-- EITHER NAME STARTS WITH A,B,C,D,E
SELECT * FROM employees WHERE fname LIKE '[^a]%'-- NAME WHICH DO NOT STARTS WITH A



-- TOP CLAUSE 
SELECT TOP 3 * FROM employees ORDER BY salary DESC


-- OPERATORS
SELECT * FROM employees 
WHERE department IN ('Marketing', 'Sales', 'Tech');

SELECT * FROM employees 
WHERE salary >=40000 AND salary <=65000;

SELECT * FROM employees 
WHERE salary BETWEEN 55000 AND 65000;

SELECT * FROM employees 
WHERE department NOT IN ('Marketing', 'Sales', 'Tech');



-- CASE 
SELECT fname, lname, salary,
CASE 
    WHEN salary > 100000 THEN 'High Earner'
    WHEN salary BETWEEN 80000 AND 100000 THEN 'Medium Earner'
    ELSE 'Standard Earner'
END as sal_cat
FROM employees



-- CALCULATE BONUS Calculate a bonus amount. Sales and Marketing get a 10% bonus, Tech
-- gets a 12% bonus, and everyone else gets a standard 5% bonus.
SELECT fname, lname, department,salary,
CASE
    WHEN department in ('Sales' , 'Marketing') THEN salary*0.10
    WHEN department = 'Tech' THEN salary*0.12
    ELSE salary*0.5
END as bonus 
FROM employees





-- AGGREGATE FUNCTION 
SELECT COUNT(emp_id) FROM employees
SELECT MIN(salary) FROM employees
SELECT AVG(salary) FROM employees
SELECT SUM(salary) FROM employees



-- GROUP BY 
SELECT  department ,COUNT(emp_id) as count 
FROM employees
GROUP BY department-- NO OF EMPLOYEES IN EACH DEPARTMENT 


SELECT  city ,COUNT(emp_id) 
FROM employees
GROUP BY city-- NO OF EMPLOYEES IN EACH CITY 


SELECT  department ,SUM(salary) 
FROM employees
GROUP BY department-- TOTAL SALARY IN EACH DEPARTMENT 


SELECT  department ,city , COUNT(emp_id) FROM employees 
GROUP BY department,city
ORDER BY department


SELECT  department ,COUNT(emp_id) as count 
FROM employees 
GROUP BY department HAVING COUNT(emp_id) > 2 -- CONDITIONS WITH GROUP BY TAKES HAVING CLAUSE


SELECT  job_title,AVG(salary) as count  FROM employees 
GROUP BY job_title HAVING AVG(salary) > 90000 -- CONDITIONS WITH GROUP BY TAKES HAVING CLAUSE


SELECT  department,SUM(salary) FROM employees 
GROUP BY department HAVING SUM(salary) > 300000 -- DEPT WITH TOTAL SALARY >300000


-- ROLL UP
SELECT  department ,COUNT(emp_id) as count
FROM employees 
GROUP BY ROLLUP(department) 

SELECT  department,SUM(salary) FROM employees 
GROUP BY ROLLUP(department)


SELECT  department ,COALESCE(city,'Total') as city , COUNT(emp_id) FROM employees 
GROUP BY ROLLUP(department,city)
ORDER BY department


-- SUB QUERY 
SELECT * FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)


-- FIND EMPLOYEES WHERE ATLEAST ONE PERSON IS FROM MUMBAI
SELECT * FROM employees 
WHERE department in (
SELECT department FROM employees WHERE city = 'mumbai')


-- 
SELECT * FROM employees 
WHERE salary in(SELECT  MAX(salary) from employees GROUP BY department)



-- IF WE WANT TO FIND DEPARTMENT WHOSE AVERAGE SALARY IS ABOVE 90000
SELECT  department , AVG(salary) as 'AVG salary' from employees GROUP BY department
HAVING AVG(salary) > 90000

                        -- OR

-- INNER QUERY 
SELECT department , avg_salary 
from( SELECT  department , AVG(salary) as 'avg_salary' 
from employees GROUP BY department)
as dept_avg
WHERE avg_salary >90000;



-- STRING FUNCTIONS --
SELECT CONCAT(fname,' ',lname) as full_name FROM employees


-- CONCAT WS
SELECT CONCAT_WS('-' , emp_id , fname , lname , department ) FROM employees 



-- SUBSTRING
SELECT SUBSTRING('Hey Buddy',5,9) -- CHARACTER 5 TO CHARACTER 9


-- REPLACE
SELECT REPLACE('Hey Buddy','Hey','Hello')
SELECT REPLACE(department , 'Human Resource' ,'HR') as dept FROM employees
SELECT REVERSE('HELLO') 
SELECT LEN(email) as email_len FROM employees



-- LEFT , RIGHT 
SELECT emp_id , fname , LEFT(department,1)  FROM employees
SELECT RIGHT(department,1)  FROM employees



--TRIM
SELECT LEN('    Alright     ')
SELECT LEN(TRIM('    Alright     '))



-- CHARINDEX
SELECT CHARINDEX('OM' ,'THOMAS')



-- TASK 102:Diya Patel:Tech:120000
SELECT CONCAT_WS(':',emp_id,CONCAT(fname,' ', lname), department )
FROM employees
                       -- OR
SELECT CONCAT_WS(':',emp_id,CONCAT_WS(' ',fname, lname), department )
FROM employees

-- TASK H102 Diya 
SELECT CONCAT(LEFT(department,1),emp_id) , fname FROM employees



-- DATE FUNCTIONS -- 
 SELECT GETDATE()
 SELECT DATEADD(MONTH , 3, GETDATE())-- 2 ADD 2 MONTHS FROM CURRENT DATE
 SELECT DATEDIFF(DAY, '2026-03-31', GETDATE()) -- DATEDIFF(INTERVAL,STARTDATE , ENDDATE)
 SELECT YEAR(GETDATE())
 SELECT FORMAT(GETDATE() , 'MM/dd/yyyy')



-- TASK - FIND EMPLOYEES HIRED IN MARCH
select * from employees
WHERE MONTH(hire_date) = 3


-- TASK - SHOW THE YEAR,MONTH,DAY EACH EMPLOYEE WAS HIRED SEPARATELY
SELECT emp_id , fname , lname , YEAR(hire_date) as year , MONTH(hire_date) as month, DAY(hire_date) as day
from employees


-- ALTERING TABLE --
ALTER TABLE employees 
ADD phone VARCHAR(20)


ALTER TABLE employees 
DROP COLUMN phone


-- RENAMING COLUMN 
EXEC SP_RENAME
'employees.first_name' , 'fname' , 'COLUMN'

-- RENAMING TABLE
EXEC SP_RENAME
'staff' , 'employees' 


-- ADDING CONSTRAINT --
EXEC SP_HELP employees

ALTER TABLE employees
ADD CONSTRAINT default_dept DEFAULT 'Trainee'
FOR department 

-- SALARY , DEPT AND DATE IS BY DEFAULT 
INSERT INTO employees 
(fname , lname , email , job_title , city)
VALUES  
('Paul', 'Philip' , 'paul.philip@example.com' , 'Fresher' , 'Mumbai')

select * from employees


-- CHECKING CONSTRAINT -- 

-- SALARY MUST BE IN POSITIVE ONLY 
ALTER TABLE employees 
ADD CONSTRAINT chk_emp_positive_sal CHECK(salary > 0)-- CONSTRAINT NAME- chk_emp_positive_sal


INSERT INTO employees 
(fname , lname , email , job_title ,salary, city)
VALUES  
('Paul', 'Philip' , 'paul.philip@example.com' , 'Fresher' ,-10000, 'Mumbai')


-- DROP CONSTRAINT
ALTER TABLE employees 
DROP chk_emp_positive_sal


-- TO CHECK THE CONSTRAINT THAT EMAIL HAVE @ and . IN IT 
ALTER TABLE employees 
ADD CONSTRAINT chk_valid_email CHECK(email LIKE '%@%.%')

INSERT INTO employees 
(fname , lname , email , job_title ,salary, city)
VALUES  
('Alex', 'John' , 'alex.john@example_com' , 'Fresher' ,-10000, 'Mumbai')




  

-- RELATIONSHIP --

-------- 1: MANY --------
CREATE DATABASE store_db
USE store_db


CREATE TABLE customers(
    customer_id INT IDENTITY(100,1) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);



CREATE TABLE orders(
    order_id INT IDENTITY(500,1) PRIMARY KEY,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10,2),
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


EXEC sp_help 'orders'


INSERT INTO Customers (customer_name, email) 

VALUES ('Raju', 'raju@example.com'), 

('Sham', 'sham@example.com'), 

('Naman', 'naman@example.com');



INSERT INTO Orders (order_date, total_amount, customer_id) 

VALUES 

('2025-09-15', 1500.00, 100), -- This links to Raju (customer_id 100) 

('2025-09-28', 800.00, 101), -- This links to Sham (customer_id 101) 

('2025-10-05', 2200.00, 100), -- This links to Raju (customer_id 100) 

('2025-10-12', 500.00, 102), -- This links to Naman (customer_id 102) 

('2025-10-17', 1200.00, 101); -- New order for Sham (customer_id 101)


SELECT * FROM customers
SELECT * FROM orders

-- ****PREVIOUSLY ADDED PAUL ALSO SEPERATELY

INSERT INTO orders(order_date, total_amount)
VALUES ( '2026-6-9' , '3500')



-- CASCADE EFFECT --
CREATE TABLE orders(
    order_id INT IDENTITY(500,1) PRIMARY KEY,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10,2),
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);



-- JOIN -- JOIN operation is used to combine rowsfrom two or more tables based on a relatedcolumn between them.

-- CROSS JOIN -- Every row from one table is combined with every row from another table.
SELECT* FROM 
customers CROSS JOIN orders;


SELECT * FROM orders

-- INNER JOIN -- Returns only the rows where there is a match between the specified columns in both the left (or first) and right (or second) tables.
SELECT * FROM 
customers INNER JOIN orders 
ON 
    customers.customer_id = orders.customer_id


-- GROUP BY WITH INNER JOIN -- 
SELECT c.customer_name , COUNT(o.order_id), SUM(o.total_amount)  FROM
customers c INNER JOIN orders o
ON 
c.customer_id = o.customer_id
GROUP BY c.customer_name


-- ex
SELECT customer_name , COUNT(order_id), SUM(total_amount)  FROM
customers , orders
GROUP BY customer_name




-- LEFT JOIN -- Returns all rows from the left (or first) table and the
                        --matching rows from the right (or second) table.

SELECT * FROM 
customers LEFT JOIN orders 
ON 
    customers.customer_id = orders.customer_id


-- GROUP  BY WITH LEFT JOIN -- 
SELECT c.customer_name , COUNT(o.order_id), SUM(o.total_amount)  FROM
customers c LEFT JOIN orders o
ON 
c.customer_id = o.customer_id
GROUP BY c.customer_name



-- RIGHT JOIN -- Returns all rows from the right (or second) table
                    -- and the matching rows from the left (or first) table.

SELECT * FROM 
customers RIGHT JOIN orders 
ON 
    customers.customer_id = orders.customer_id



-- Full Outer Join --Returns all rows when there is a match in either theleft or right table.
SELECT * FROM 
customers FULL OUTER JOIN orders 
ON 
    customers.customer_id = orders.customer_id




------ OUTER APPLY ------- OUTER APPLY is used to join each row from one table (the left table)
                         -- to the results of a table-valued function or subquery (the right side)
SELECT  c.customer_id, c.customer_name, o.order_id, o.order_date,
o.total_amount
FROM Customers AS c


OUTER APPLY (

    SELECT TOP 1 * FROM Orders AS o
    WHERE o.customer_id = c.customer_id
    ORDER BY o.order_date DESC
) AS o;




--- CROSS APPLY ---LIKE INNER JOIN
SELECT  c.customer_id, c.customer_name, o.order_id, o.order_date,
o.total_amount
FROM Customers AS c


CROSS APPLY (

    SELECT TOP 1 * FROM Orders AS o
    WHERE o.customer_id = c.customer_id
    ORDER BY o.order_date DESC
) AS o;



-- UNION -- is used to combine the results or two or more SELECT statements into a single result set.combines data vertically (adds rows, same structure).
-- Requirements: Each SELECT must have the same number of columns.
               --Corresponding columns must have compatible data types.
               --Column names are taken from the first SELECT.


 

 --- SELF JOIN ---A self join is a standard SQL join where a table is joined to itself.
 CREATE TABLE CompanyHierarchy (-- USE DATABASE BANK_DB
 EmployeeID INT PRIMARY KEY,
 Name VARCHAR(100),
 ManagerID INT
);

INSERT INTO CompanyHierarchy (EmployeeID, Name, ManagerID)
VALUES
(1, 'Sonia Verma', NULL),  -- The CEO
(2, 'Rohan Gupta', 1),     -- Reports to Sonia
(3, 'Amit Sharma', 2),     -- Reports to Rohan
(4, 'Priya Singh', 1),     -- Reports to Sonia
(5, 'Kabir Shah', 2);      -- Reports to Rohan

SELECT * FROM  CompanyHierarchy 

SELECT 
    e.Name as employee_name ,
    m.Name as Manager_name 
FROM  CompanyHierarchy e
LEFT JOIN  CompanyHierarchy m
ON m.EmployeeID=e.ManagerID





------ MANY : MANY ------
-- A single student can enroll in many courses (like Math, History, and Art).
-- A single course (like Math) can have many students enrolled in it.


CREATE DATABASE institute 
USE institute

CREATE TABLE courses(
course_id INT IDENTITY(1,1)PRIMARY KEY,
course_name VARCHAR(100) NOT NULL,
course_fee NUMERIC(10,2) NOT NULL
);

INSERT INTO courses (course_name , course_fee)
VALUES
('Mathematics' , 500.00),
('Physics',600.00),
('Chemistry',700.00);


CREATE TABLE students (
    student_id INT IDENTITY(1,1) PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL
);

INSERT INTO Students (student_name)
VALUES
('Raju'),
('Sham'),
('Naman'),
('Alex');


CREATE TABLE enrollment (
    enrollment_id INT IDENTITY(1,1) PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
 
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO enrollment (student_id, course_id, enrollment_date)
VALUES
(1, 1, '2025-01-01'), -- Raju enrolled in Mathematics
(1, 2, '2025-01-15'), -- Raju enrolled in Physics
(2, 1, '2025-02-01'), -- Sham enrolled in Mathematics
(2, 3, '2025-02-15'), -- Sham enrolled in Chemistry
(3, 3, '2025-03-25'); -- Alex enrolled in Chemistry

-----
SELECT * FROM students
SELECT * FROM courses
SELECT * FROM enrollment

-- enrollment is main table 
SELECT * FROM enrollment e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id

SELECT s.student_name , c.course_name , e.enrollment_date , c.course_fee FROM enrollment e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id

-- GRP BY
SELECT c.course_name,COUNT(s.student_id),SUM(c.course_fee) FROM enrollment e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name

-- IF WE HAVE TO SEE WHOLE INFO ABT RAJU ONLY 
SELECT * FROM enrollment e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id
WHERE s.student_id = 1



-- TASK E-STORE --
CREATE DATABASE estore_db1

--
CREATE TABLE customers (
    cust_id INT IDENTITY(1,1) PRIMARY KEY,
    cust_name VARCHAR(100) NOT NULL
);

INSERT INTO customers (cust_name)
VALUES
    ('Raju'), ('Sham'), ('Paul'), ('Alex'),('Baburao') ;


--
CREATE TABLE orders (
    ord_id INT IDENTITY(1,1) PRIMARY KEY,
    ord_date DATE NOT NULL,
    cust_id INT NOT NULL,
    FOREIGN KEY (cust_id) REFERENCES customers(cust_id) ON DELETE CASCADE
);

INSERT INTO orders (ord_date, cust_id)
VALUES
    ('2025-01-01', 1),  -- Raju first order
    ('2025-02-01', 2),  -- Sham first order
    ('2025-03-01', 3),  -- Paul first order
    ('2025-04-04', 2);  -- Sham second order



--
CREATE TABLE products (
    p_id INT IDENTITY(1,1) PRIMARY KEY,
    p_name VARCHAR(100) NOT NULL,
    price NUMERIC NOT NULL
);

INSERT INTO products (p_name, price)
VALUES
    ('Laptop', 55000.00),
    ('Mouse', 500),
    ('Keyboard', 800.00),
    ('Cable', 250.00),
     ('Monitor', 12000.00);

--
CREATE TABLE order_items (
    item_id INT IDENTITY(1,1) PRIMARY KEY,
    ord_id INT NOT NULL,
    p_id INT NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (ord_id) REFERENCES orders(ord_id),
    FOREIGN KEY (p_id) REFERENCES products(p_id)
);

INSERT INTO order_items (ord_id, p_id, quantity)
VALUES
    (1, 1, 1),  -- Raju ordered 1 Laptop
    (1, 4, 2),  -- Raju ordered 2 Cables
    (2, 1, 1),  -- Sham ordered 1 Laptop
    (3, 2, 1),  -- Paul ordered 1 Mouse
    (3, 4, 5),  -- Paul ordered 5 Cables
    (4, 3, 1);  -- Sham ordered 1 Keyboard



SELECT * FROM customers
SELECT * FROM orders
SELECT * FROM products
SELECT * FROM order_items




SELECT 
    c.cust_name,
    o.ord_id,
    o.ord_date,
    p.p_name,
    p.price,
    oi.quantity,
    oi.quantity * p.price AS total_price

FROM order_items oi
JOIN products p ON oi.p_id = p.p_id
JOIN orders o ON o.ord_id = oi.ord_id
RIGHT JOIN customers c ON c.cust_id = o.cust_id-- USED RIGHT JOIN BCOZ TO KNOW WHICH CUSTOMERS DO NOT PLACED ANY ORDER


-- GRP BY
SELECT 
    c.cust_name,
    COUNT(DISTINCT o.ord_id) AS no_of_orders,-- DISTINCT USED bcoz ord_id is same somewhere . if there will be no distinct 
     -- so it will count  multiple times on the basis of orders  
    SUM(oi.quantity) AS no_of_products,
    SUM(p.price*oi.quantity) AS total_amount

FROM order_items oi
JOIN products p ON oi.p_id = p.p_id
JOIN orders o ON o.ord_id = oi.ord_id
JOIN customers c ON c.cust_id = o.cust_id
GROUP BY c.cust_name





-- VIEW
CREATE VIEW enrollment_details AS 
SELECT s.student_name , c.course_name , e.enrollment_date , c.course_fee
FROM enrollment e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id

SELECT * FROM enrollment_details

-- TO CHECK IF THERE IS A EXISTING VIEWS    
SELECT TABLE_SCHEMA , TABLE_NAME
FROM INFORMATION_SCHEMA.VIEWS

-- TO CHECK THE QUERY
sp_helptext 'enrollment_details'








