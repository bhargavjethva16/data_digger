CREATE DATABASE IF NOT EXISTS data_digger;
USE data_digger;
CREATE TABLE  IF NOT EXISTS customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(30) NOT NULL,
    Email VARCHAR(50) NOT NULL,
    Address VARCHAR(35) NOT NULL
    );

INSERT INTO customers (Name, Email, Address)
VALUES
('Rahul Sharma', 'rahul@gmail.com', 'Mumbai'),
('Priya Patel', 'priya@gmail.com', 'Ahmedabad'),
('Amit Verma', 'amit@gmail.com', 'Delhi'),
('Sneha Shah', 'sneha@gmail.com', 'Jamnagar'),
('Karan Mehta', 'karan@gmail.com', 'Rajkot'),
('Alice Mehta', 'alice@gmail.com', 'Vapi');

UPDATE customers SET Address = 'UP' WHERE CustomerID = 1 ;
SELECT * FROM customers;
SELECT * FROM customers WHERE Name = 'Alice Mehta';
DELETE FROM customers WHERE CustomerID = 6;

CREATE TABLE  IF NOT EXISTS Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID)
);

INSERT INTO Orders (OrderID, OrderDate, TotalAmount,CustomerID)
VALUES
(101, '2026-11-01', 2500.00,1),
(102, '2026-11-02', 3500.50,2),
(103, '2026-11-03', 1500.00,3),
(104, '2026-11-04', 4500.75,4),
(105, '2026-11-05', 2000.00,5);
SELECT * FROM Orders;

UPDATE Orders SET TotalAmount=1800.00 WHERE OrderID=103;

DELETE FROM Orders WHERE OrderID=105;

SELECT * FROM Orders WHERE OrderDate BETWEEN '2026-11-01' AND '2026-11-30';

SELECT MAX(TotalAmount) AS MaximumAmount FROM Orders;
SELECT MIN(TotalAmount) AS MinimumAmount FROM Orders;
SELECT AVG(TotalAmount) AS AverageAmount FROM Orders;
CREATE TABLE  IF NOT EXISTS Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(30) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL
);
INSERT INTO Products (ProductName, Price, Stock) VALUES 
('Laptop', 55000.00, 10),
('Mobile', 25000.00, 20),
('Keyboard', 1500.00, 30),
('MousePad', 200.00,0);

SELECT * FROM Products ORDER BY Price DESC;

UPDATE Products SET Price=2000.00 WHERE ProductName='Keyboard';

DELETE FROM Products WHERE Stock=0;

SELECT *  FROM Products WHERE Price BETWEEN 500 and 2000;
SELECT ProductName, MAX(Price) AS MaximumPrice FROM Products GROUP BY ProductName ;
SELECT ProductName, MIN(Price) AS MinimumPrice FROM Products GROUP BY ProductName ;

CREATE TABLE IF NOT EXISTS OrderDetails (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT NOT NULL,
    SubTotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SubTotal)
VALUES
(101, 1, 2, 110000.00),
(102, 2, 1, 25000.00),
(103, 3, 3, 6000.00);

SELECT *  FROM OrderDetails;
SELECT SUM(SubTotal) AS Total_Revenue FROM OrderDetails;
SELECT ProductID, SUM(Quantity) AS TotalQuantity FROM OrderDetails GROUP BY ProductID ORDER BY TotalQuantity DESC LIMIT 3;
SELECT ProductID,COUNT(*) AS Total_Counts FROM OrderDetails GROUP BY ProductID;