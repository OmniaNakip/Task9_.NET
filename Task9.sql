-- Part 1

CREATE TABLE employees(
id INT IDENTITY PRIMARY KEY,
first_name VARCHAR(10),
last_name VARCHAR(10),
salary DECIMAL(10, 2)
);
-- 1- Create a stored procedure named GetAllEmployees that selects all rows from Employees.
GO
CREATE PROCEDURE GetAllEmployees 
AS
BEGIN
	SELECT * FROM employees;
END;
--2- Create a stored procedure GetHighSalaryEmployees with one input parameter @MinSalary which Select all employees with Salary > @MinSalary
GO
 CREATE PROCEDURE GetHighSalaryEmployees (@MinSalary DECIMAL(10,2))
AS
BEGIN
	SELECT *
	FROM employees
	WHERE salary > @MinSalary;
END;
--3- Create AddEmployee SP with @FirstName, @LastName, @Salary which Insert a new row into Employees. 
 GO
 CREATE PROCEDURE AddEmployee (@FirstName VARCHAR(10), @LastName VARCHAR(10), @Salary DECIMAL(10,2))
AS
BEGIN
   INSERT INTO employees (first_name, last_name, salary)
   VALUES (@FirstName, @LastName, @Salary);
END;

-- part 2:
CREATE TABLE EmployeeLog(
Id INT IDENTITY PRIMARY KEY,
Employee_Id INT,
[action] VARCHAR(50),
action_date DATETIME2 DEFAULT GETDATE()
);

GO
CREATE TRIGGER trg_Employee_Insert
ON Employees
AFTER INSERT
AS
BEGIN
    INSERT INTO EmployeeLog(Employee_Id, [action], action_date)
    SELECT
        i.Id,
        'INSERT a new employee with ID: ' + CAST(i.Id AS VARCHAR(10)),
        GETDATE()
    FROM inserted i;
END;

