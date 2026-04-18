--Drop a table from database
use faiz
-- ============================================
-- COMPLEX EMPLOYEE MANAGEMENT TABLE
-- Includes personal, job, salary, status data
-- ============================================

CREATE TABLE EmployeeMaster (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,     -- Auto increment primary key
    EmployeeCode VARCHAR(20) UNIQUE NOT NULL,     -- Unique employee code
    FullName VARCHAR(150) NOT NULL,                -- Employee full name
    CNIC VARCHAR(20) UNIQUE NOT NULL,              -- National ID
    Gender CHAR(1) CHECK (Gender IN ('M','F')),    -- Gender validation
    DateOfBirth DATE NOT NULL,                     -- DOB
    Age AS DATEDIFF(YEAR, DateOfBirth, GETDATE()), -- Computed column
    Email VARCHAR(150) UNIQUE,                     -- Email
    Phone VARCHAR(20),                             -- Contact number
    City VARCHAR(50),                              -- City
    Address VARCHAR(255),                          -- Address
    Department VARCHAR(50),                        -- Department name
    Designation VARCHAR(50),                       -- Job title
    Salary DECIMAL(10,2) CHECK (Salary > 0),       -- Salary validation
    JoiningDate DATE NOT NULL,                     -- Joining date
    EmploymentStatus VARCHAR(20) 
        CHECK (EmploymentStatus IN ('Active','Inactive','Resigned')),
    IsPermanent BIT DEFAULT 0,                     -- Permanent or not
    CreatedAt DATETIME DEFAULT GETDATE()           -- Record creation time
);
-- ============================================
-- INSERTING 10 EMPLOYEE RECORDS
-- ============================================

INSERT INTO EmployeeMaster
(EmployeeCode, FullName, CNIC, Gender, DateOfBirth, Email, Phone, City, Address,
 Department, Designation, Salary, JoiningDate, EmploymentStatus, IsPermanent)
VALUES
('EMP001','Muhammad Faiz Rasheed','12102-4558645-5','M','1999-05-10',
 'faiz@gmail.com','03001234567','Lahore','Model Town',
 'IT','Software Engineer',85000,'2022-01-15','Active',1),

('EMP002','Ali Khan','42101-1234567-1','M','1995-03-12',
 'ali.khan@gmail.com','03111222333','Karachi','Gulshan',
 'HR','HR Officer',60000,'2021-06-01','Active',1),

('EMP003','Sara Ahmed','37405-9876543-2','F','1998-08-21',
 'sara@gmail.com','03223334444','Islamabad','G-11',
 'Finance','Accountant',70000,'2023-02-10','Active',0),

('EMP004','Usman Tariq','35201-5556667-8','M','1992-11-30',
 'usman@gmail.com','03009998877','Lahore','Johar Town',
 'IT','System Admin',90000,'2020-09-20','Active',1),

('EMP005','Ayesha Malik','61101-2223334-9','F','2000-01-05',
 'ayesha@gmail.com','03445556677','Multan','Cantt',
 'Marketing','SEO Specialist',55000,'2023-07-01','Active',0),

('EMP006','Bilal Hussain','33102-1112223-4','M','1996-06-18',
 'bilal@gmail.com','03336667788','Peshawar','University Road',
 'Sales','Sales Executive',50000,'2021-03-11','Resigned',0),

('EMP007','Hina Shah','42201-9998887-6','F','1997-09-25',
 'hina@gmail.com','03007776655','Karachi','Defence',
 'Customer Support','Support Officer',48000,'2022-10-05','Active',1),

('EMP008','Zain Raza','36302-4445556-7','M','1994-04-14',
 'zain@gmail.com','03115554433','Faisalabad','Peoples Colony',
 'Production','Supervisor',65000,'2019-12-01','Inactive',1),

('EMP009','Nida Fatima','35101-8887776-5','F','1999-02-28',
 'nida@gmail.com','03218889900','Rawalpindi','Satellite Town',
 'IT','UI/UX Designer',75000,'2022-08-18','Active',0),

('EMP010','Hamza Iqbal','17301-6665554-3','M','1993-07-07',
 'hamza@gmail.com','03004445566','Quetta','Jinnah Road',
 'Operations','Operations Manager',95000,'2018-05-01','Active',1);
select * from EmployeeMaster
-- ============================================
-- SIMPLE EMPLOYEE TABLE (BEGINNER LEVEL)
-- ============================================

CREATE TABLE SimpleEmployee (
    ID INT,
    Name VARCHAR(100),
    City VARCHAR(50),
    Salary INT
);
-- ============================================
-- INSERTING 10 SIMPLE RECORDS
-- ============================================

INSERT INTO SimpleEmployee (ID, Name, City, Salary) VALUES
(1, 'Faiz', 'Lahore', 45000),
(2, 'Ali', 'Karachi', 50000),
(3, 'Sara', 'Islamabad', 55000),
(4, 'Usman', 'Lahore', 48000),
(5, 'Ayesha', 'Multan', 42000),
(6, 'Bilal', 'Peshawar', 46000),
(7, 'Hina', 'Karachi', 47000),
(8, 'Zain', 'Faisalabad', 49000),
(9, 'Nida', 'Rawalpindi', 52000),
(10, 'Hamza', 'Quetta', 60000);
select * from SimpleEmployee
drop table SimpleEmployee