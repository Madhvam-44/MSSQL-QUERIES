														---- QUERY 2 ----

													------ WINDOW FUNCTIONS ------ 

SELECT SUM(salary) OVER() FROM employees


-- COMPARE EACH EMPLOYEE'S SALARY TO TOTAL SALARY
SELECT fname , salary,
SUM(salary) OVER() as total_sal,
CAST(salary * 100 / SUM(salary) OVER() AS DECIMAL (10,2)) AS pct
FROM employees


-- COMPARE EACH EMPLOYEE'S SALARY TO TOTAL SALARY IN EACH DEPARTMENT
-- PARTITION(FOR OVER()) OR GROUP BY 
SELECT fname , department , salary,
SUM(salary) OVER(PARTITION BY department)
FROM employees



-- ADD ROW NUMBER FOR EACH ROW IN TABLE
SELECT 
	ROW_NUMBER() OVER(ORDER BY fname) as row_num,
	fname , department , salary 
	FROM employees


-- RANK() --
SELECT fname , department , salary ,
RANK() OVER(ORDER BY salary DESC)
FROM employees



-- DENSE RANK() --
UPDATE employees
SET salary = 180000
WHERE fname = 'Arjun'


-- AS WE CAN SEE THERE R SAME SAL OF SOME EMP SO 
--BY USING DENSE RANK ITS CLEARLY SHOWING DIYA IN 2 ND RANK BY BY USING RANK IT WILL SHOW DIYA IN 3RD RANK 
SELECT fname , department , salary ,
DENSE_RANK() OVER(ORDER BY salary DESC)
FROM employees



-- LAG(previous from current) AND LEAD(next from current) --
SELECT fname , department , salary ,
LAG(salary) OVER(ORDER BY salary DESC) as prev
FROM employees

SELECT fname , department , salary ,
LEAD(salary) OVER(ORDER BY salary DESC) as next
FROM employees 


-- TO CHECK THE SAL OF  PREV EMP WHEN THE CURRENT EMP IS HIRED AND TO CHECK THE DIFF BTW PREV EMP AND CURRENT
-- LAG(salary) OVER(ORDER BY hire_date)- it means show prev emp salary on basis of hire_date
SELECT fname ,  hire_date , salary ,
LAG(salary) OVER(ORDER BY hire_date) as prev,
salary - LAG(salary) OVER(ORDER BY hire_date) as differ
FROM employees




-- RANK EMPLOYEES WITHIN EACH DEPARTMENT --
SELECT fname , department , salary ,
DENSE_RANK() OVER(PARTITION BY department ORDER BY salary DESC)
FROM employees


-- RUNNING TOTAL --
-- if emp_id will not be used then it will add same salary in each row like(30000,30000) 
SELECT fname ,department,  salary ,
SUM(salary) OVER(PARTITION BY department ORDER BY emp_id ,salary DESC)
FROM employees



--- ROWS BETWEEN --- 
-- UNBOUNDED PRECEDING - ALL ROW BEFORE THE CURRENT ROW IN THE PARTITION

SELECT fname ,department,  salary ,
SUM(salary) OVER( ORDER BY salary DESC
 ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
 ) AS running_total
FROM employees



--- 3-ROWS/EMPLOYEES MOVING AVERAGE ---
-- CALCULATE THE AVERAGE SALARY OF THE CURRENT EMPLOYEE , THE ONE HIRED JUST BEFORE, AND THE ONE HIRED JUST AFTER
-- MEANS PREV EMP SAL + CURRENT EMP SAL + NEXT EMP SAL / 3 -I.E AVG

SELECT fname , hire_date , salary , 
CAST(AVG(salary) OVER(ORDER BY hire_date 
ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING
) AS DECIMAL(10,2)) AS three_month_moving_avg
FROM employees




-- FIRST_VALUE --
SELECT fname , department ,
FIRST_VALUE(fname) OVER(
PARTITION BY department 
ORDER BY fname)
FROM employees


-- LAST_VALUE --
SELECT fname , department ,
LAST_VALUE(fname) OVER(
PARTITION BY department 
ORDER BY fname
ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
) AS last
FROM employees




-- NTILE --DIVIDE ALL EMP INTO 4 GROUPS(QUARTILES) BASED ON THEIR SALARY ETC FROM HIGHES TO LOWEST.

SELECT fname , salary ,
NTILE(5) OVER(ORDER BY  salary DESC )
FROM employees



-- FIND THE TOP , MIDDLE AND BOTTOM EARNERS WITHIN EACH DEPARTMENT 

SELECT fname , department , salary ,
NTILE(3) OVER(PARTITION BY department ORDER BY  salary DESC ) as earners
FROM employees







	---- CTE(COMMON TABLE EXPRESSION) ---IS A TEMPORARY RESULT SET THAT U CAN DEFINE WITHIN A QUERY TO SIMPLIFY COMPLEX SQL STATEMENTS 
 SELECT department , AVG(salary) as dept_avg FROM employees
 GROUP BY department )

 SELECT e.fname , e.department , e.salary , a.dept_avg
 FROM employees e JOIN  avgsal a 
 ON e.department = a.department
 WHERE e.salary > a.dept_avg



 -- CTE CASE 2 FIND THE HIGHEST-PAID EMPLOYEE IN EACH DEPARTMENT

 WITH maxsal AS(
 SELECT department , MAX(salary) as dept_max FROM employees
 GROUP BY department )

 SELECT e.fname , e.department , e.salary , m.dept_max
 FROM employees e JOIN  maxsal m 
 ON e.department = m.department
 WHERE e.salary = m.dept_max



---- STORED ROUTINE ----AN SQL STATEMENT OR A SET OF SQL STATEMENT THAT CAN BE STORED ON DATABASE SERVER NWHICH CAN BE CALL NO OF TIMES
				-- TYPES OF STORED ROUTINE

--1. TYPES OF STORED PROCEDURE 

--1.SP WITHOUT PARAMETERS 
CREATE PROCEDURE get_employees_sp
AS
BEGIN
	SELECT emp_id , fname , lname , department , hire_date , city
FROM employees
END

EXEC get_employees_sp


--2. SP WITH INPUT PARAMETERS

CREATE PROCEDURE get_emp_by_dept_sp
	@p_department VARCHAR(100)
AS
BEGIN
	SELECT emp_id , fname , lname , department , hire_date , city
FROM employees
WHERE department = @p_department
END

EXEC get_emp_by_dept_sp'Sales'



----- HOW TO CHECK EXISTING STORED PROCEDURES -----
SELECT ROUTINE_NAME 
FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_TYPE = 'PROCEDURE'

-- TO CHECK QUERY
SP_HELPTEXT 'get_employees_sp'


-- UPDATE 
CREATE PROCEDURE update_emp_salary
	@p_employee_id INT,
	@p_new_salary NUMERIC(10,2)
AS 
BEGIN 
	UPDATE employees
	SET salary = @p_new_salary
	WHERE emp_id = @p_employee_id
END;

EXEC update_emp_salary 102,90000

SELECT * FROM employees


-- INSERT OR TO ADD A NEW EMPLOYEE

CREATE PROCEDURE add_employee
    @p_fname VARCHAR(50),
    @p_lname VARCHAR(50),
    @p_email VARCHAR(100),
    @p_job_title VARCHAR(50),
    @p_department VARCHAR(50),
    @p_salary NUMERIC(10, 2),
    @p_city VARCHAR(50)
AS
BEGIN
    INSERT INTO employees (fname, lname, email, job_title, department, salary, city)
    VALUES (@p_fname, @p_lname, @p_email, @p_job_title, @p_department, 
                       @p_salary, @p_city);
END;

EXEC add_employee 'Sundar', 'Paul', 'sundar.paul@email.com', 'Trainee', 'Tech',
30000, 'Bhopal'


--3. SP WITH INPUT & OUTPUT PARAMETERS

----- SP with OUTPUT -------
CREATE PROCEDURE get_emp_dept_avg
    @p_dept VARCHAR(100),
    @dept_avg NUMERIC(10,2) OUTPUT
AS
BEGIN
    SELECT 
    @dept_avg = AVG(salary) FROM employees --OUTPUT
    WHERE department = @p_dept
END

--------
DECLARE @AvgDeptResult NUMERIC(10,2)-- DECLARING VARIABLE
EXEC get_emp_dept_avg 'Tech', @AvgDeptResult OUTPUT
SELECT @AvgDeptResult


                                ------- PROCEDURIAL LOGIC ------

--  QUESTION --Create a procedure to update an employee's salary, but only if the new salary is a raise 
--(i.e., greater than the current salary).  We also want to return a message about what happened.


CREATE PROCEDURE update_emp_salary_safely_sp
    @p_employee_id INT,
    @p_new_salary NUMERIC(10, 2),
    @p_message VARCHAR(200) OUTPUT
AS
BEGIN
    --- Checking if employee exists ----
    IF NOT EXISTS (SELECT 1 FROM employees WHERE emp_id = @p_employee_id)
    BEGIN
        SET @p_message = 'ERROR: EMP ID does not exists.';
        RETURN;-- THIS EXIXTS THE PROCEDURE IMMEDIATELY
    END


    --- GETTING CURRENT Salary -----
    DECLARE @current_sal NUMERIC(10,2);
    SELECT @current_sal=salary from employees 
        where emp_id=@p_employee_id; --i.e103=103



    --- Comparing Salaries -----
    IF @p_new_salary > @current_sal
    BEGIN
        UPDATE employees
        SET salary = @p_new_salary
        WHERE emp_id = @p_employee_id;--i.e103=103 which is given by user

        SET @p_message = 'Success: Salary updated.'
    END
    ELSE
    BEGIN
        SET @p_message = 'ERROR: New salary should be greater than current'
    END
END;


DECLARE @myresult VARCHAR(100)
EXEC update_emp_salary_safely_sp 103,97000 , @myresult OUTPUT
SELECT @myresult

SELECT * FROM employees




               ----- USER DEFINED FUNCTIONS -----  

-- SCALAR FUNCTION - RETURN ONLY ONE VALUE 
ALTER FUNCTION DOUBLE_VALUE(
    @p_num NUMERIC(10,2)
)
RETURNS NUMERIC(10,2)
AS
BEGIN 
    DECLARE @result NUMERIC(10,2)
    SET @result = @p_num*2
    RETURN @result 
END

SELECT fname , salary , dbo.double_value(salary) FROM employees



--- INLINE TABLE VALUED FUNCTION(ITVF) ---
-- FIND THE NAME OF THE EMPLOYEES IN EACH DEPARTMENT HAVING MAXIMUM SALARY

CREATE FUNCTION DEPT_MAX_EMP(
    @p_dept VARCHAR(100)
)
RETURNS TABLE 
AS
RETURN(
    SELECT * FROM employees WHERE department = @p_dept  AND 
    salary = (
        SELECT MAX(salary) FROM employees WHERE department =@p_dept
            )
        )
        SELECT * FROM dbo.DEPT_MAX_EMP('Sales')



------------------- CALCULATE YEARS OF SERVICE -----------------
CREATE  FUNCTION YEARSOfService(
    @p_hdate DATE 
)
RETURNS INT 
AS
BEGIN  
    DECLARE @years_of_service INT;
    SET @years_of_service = DATEDIFF(YEAR ,@p_hdate , GETDATE());


---- Checks if the employee's work anniversary for the current year has not occurred yet.
   IF (DATEADD(YEAR,@years_of_service , @p_hdate ) > GETDATE())-- FROM HIRE_DATE TO GET_DATE COUNT IN YEARS
   ---         years + hire_date > get date 
   --- FOR EX.  5    + 2021-10-20i.e(2026-10-20) > 2026-06-17  it means emp 5  th anniversary is not completed so -1



   BEGIN 
        SET @years_of_service = @years_of_service - 1
    END
    RETURN @years_of_service
END

SELECT fname , hire_date , dbo.YEARSOfService(hire_date)  FROM employees


-- @p_hdate = '2024-12-31' ONLY 1 DAY HE HAD WORKED SO FOR THIS AND TO CHECK EMP ANNIVERSARY WE USE  SET @years_of_service = @years_of_service - 1
-- GETDATE() = '2025-01-01'




        --------- RANDOM DATA FOR TESTING -----------

CREATE DATABASE test_bulk1

CREATE TABLE Employees (

    EmployeeID INT IDENTITY PRIMARY KEY,

    FirstName NVARCHAR(50),

    LastName NVARCHAR(50),

    Department NVARCHAR(50),

    Salary INT

);

INSERT INTO Employees (FirstName, LastName, Department, Salary)

SELECT TOP (500000)

        LEFT(NEWID(), 8),  -- random first name

        LEFT(NEWID(), 8),  -- random last name

    CASE ABS(CHECKSUM(NEWID())) % 5

        WHEN 0 THEN 'IT'

        WHEN 1 THEN 'HR'

        WHEN 2 THEN 'Finance'

        WHEN 3 THEN 'Marketing'

        ELSE 'Sales'

    END,

    ABS(CHECKSUM(NEWID())) % 100000 + 30000

FROM sys.objects a
CROSS JOIN sys.objects b
CROSS JOIN sys.objects c;

SELECT * FROM employees



            ----------  INDEXES ----------
-- Creating and using indexes in SQL Server is a powerful way to improve database performance.



    
CREATE TABLE SalaryAudit (
    AuditID INT IDENTITY PRIMARY KEY,
    EmpID INT,
    OldSalary DECIMAL(10,2),
    NewSalary DECIMAL(10,2),
    ChangedDate DATETIME DEFAULT GETDATE()
);


        ---------- TRIGGERS FOR SALARY AUDIT  -----------
-- TRIGGERS ARE SPECIAL PROCEDURES IN A DATABASE THAT AUTOMATICALLY EXECUTE PREDEFINED 
-- ACTIONS IN RESPONSE TO CERTAIN EVENTS ON A SPECIFIED TABLE OR VIEW

CREATE TRIGGER trg_updateSalaryAudit
on employees 
AFTER UPDATE -- IT CAN BE INSERT , UPDATE OR DELETE 
AS
BEGIN 
    IF UPDATE(salary)
    BEGIN
        INSERT INTO SalaryAudit(EmpID , OldSalary , NewSalary)
        SELECT 
            d.emp_id,
            d.salary,
            i.salary
        FROM deleted d 
        INNER JOIN inserted i on d.emp_id = i.emp_id
    END
END

EXEC sp_helptrigger  'Employees'

SELECT * FROM SalaryAudit

UPDATE employees 
SET salary = 130000
WHERE emp_id = 104


-- USECASE 2 -- PREVENT ACCIDENTAL REMOVAL -- OF EMPLOYEE OF A SPECIFIC DEPARTMENT EX.MANAGEMENT
 ALTER TRIGGER try_PreventManagementRemoval
 ON employees
 INSTEAD OF DELETE -- MEANS BEFORE DELETE 
 AS
 BEGIN 
    -- CHECK IF EMP IS FROM MANAGEMENT DEPARTMENT? --
    IF EXISTS (SELECT 1 FROM deleted WHERE department ='Management')
    BEGIN
        RAISERROR('Deletion not allowed for management empoyees',16,1);
        ROLLBACK TRANSACTION ;
        RETURN;
    END

    DELETE FROM employees 
    WHERE emp_id IN (SELECT emp_id FROM deleted)
END

SELECT * FROM employees
DELETE FROM employees
WHERE emp_id = 123



                ------  EXPORT DATABASE ------
BACKUP DATABASE bank_db 
TO DISK = 'D:\bank_db.bak'
WITH FORMAT,
NAME = ' Full Backup Of Bank Db '


               ------- IMPORT OR RESTORE DATABASE ------
RESTORE DATABASE test_bulk
FROM DISK = 'D:\test_bulk.bak'
WITH REPLACE

DROP DATABASE test_bulk