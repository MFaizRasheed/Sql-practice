--Foreign key Constraint in sql
use faiz;
--Creating Parent table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50)
);
--Creating Child table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    OrderDate DATE,
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
--Values for parent
INSERT INTO Customers (CustomerID, CustomerName, City) VALUES
(1, 'Faiz', 'Lahore'),
(2, 'Ali', 'Karachi'),
(3, 'Sara', 'Islamabad');
--Values for child
INSERT INTO Orders (OrderID, OrderDate, CustomerID) VALUES
(101, '2025-01-10', 1),
(102, '2025-01-11', 2),
(103, '2025-01-12', 3);
--Display all for both parent and child
Select * from Customers;
Select * from Orders;



