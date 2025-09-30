-- Create Database
CREATE DATABASE CompanyDB;
USE CompanyDB;

-- Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    City VARCHAR(100)
);

-- Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    Product VARCHAR(100),
    Amount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Insert Customers
INSERT INTO Customers (CustomerID, Name, City) VALUES
(1, 'Alice', 'Delhi'),
(2, 'Bob', 'Mumbai'),
(3, 'Charlie', 'Chennai'),
(4, 'David', 'Kolkata');

-- Insert Orders
INSERT INTO Orders (OrderID, CustomerID, Product, Amount) VALUES
(101, 1, 'Laptop', 60000.00),
(102, 2, 'Phone', 20000.00),
(103, 1, 'Tablet', 25000.00),
(104, 3, 'Headphones', 3000.00);

-- Subqueries 

-- 1. Scalar Subquery: Find the highest order amount
SELECT MAX(Amount) AS HighestOrder FROM Orders;

-- 2. Subquery in WHERE: Customers who placed orders
SELECT Name
FROM Customers
WHERE CustomerID IN (SELECT DISTINCT CustomerID FROM Orders);

-- 3. Correlated Subquery: Customers with order(s) above average
SELECT Name
FROM Customers c
WHERE EXISTS (
    SELECT 1
    FROM Orders o
    WHERE o.CustomerID = c.CustomerID
      AND o.Amount > (SELECT AVG(Amount) FROM Orders)
);

-- 4. Subquery in SELECT: Each order with customer name
SELECT OrderID,
       (SELECT Name FROM Customers WHERE Customers.CustomerID = Orders.CustomerID) AS CustomerName,
       Product, Amount
FROM Orders;

-- 5. Subquery in FROM (Derived Table): Total spent per customer
SELECT Name, TotalSpent
FROM (
    SELECT CustomerID, SUM(Amount) AS TotalSpent
    FROM Orders
    GROUP BY CustomerID
) AS CustomerTotals
JOIN Customers ON Customers.CustomerID = CustomerTotals.CustomerID;
