--Basic to Advance Stored procedures
use faiz
CREATE TABLE Employees (
    EmpID INT,
    Name VARCHAR(50),
    City VARCHAR(50),
    Salary INT
);
INSERT INTO Employees VALUES
(1, 'Faiz', 'Lahore', 45000),
(2, 'Ali', 'Karachi', 52000),
(3, 'Sara', 'Islamabad', 60000);
--1
CREATE PROCEDURE GetAllEmployees
AS
BEGIN
    SELECT * FROM Employees;
END;
GO

-- Execute
EXEC GetAllEmployees;
--2
CREATE PROCEDURE GetEmployeesByCity
    @City VARCHAR(50)
AS
BEGIN
    SELECT * FROM Employees
    WHERE City = @City;
END;
GO

-- Execute
EXEC GetEmployeesByCity @City='Lahore';
--3
CREATE PROCEDURE GetEmployeeDetails
    @City VARCHAR(50) = NULL,      -- Optional parameter
    @MinSalary INT = NULL
AS
BEGIN
    SELECT * FROM Employees
    WHERE (@City IS NULL OR City = @City)
      AND (@MinSalary IS NULL OR Salary >= @MinSalary);
END;
GO

-- Execute examples
EXEC GetEmployeeDetails;                       -- All employees
EXEC GetEmployeeDetails @City='Lahore';       -- Employees in Lahore
EXEC GetEmployeeDetails @MinSalary=50000;     -- Employees with salary >= 50000
EXEC GetEmployeeDetails @City='Karachi', @MinSalary=50000;


