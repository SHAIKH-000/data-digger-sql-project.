
--  1,CUSTOMER TABLE

USE CUSTOMERS;

DROP TABLE IF EXISTS OrderDetails;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS CUSTOMERS;


CREATE TABLE CUSTOMERS (
   CUSTOMER_ID INT PRIMARY KEY,
   NAME        VARCHAR(50),
  EMAIL       VARCHAR(30),
  ADDRESS     VARCHAR(40)
);

 SELECT * FROM CUSTOMERS;

 INSERT INTO CUSTOMERS (CUSTOMER_ID, NAME, EMAIL, ADDRESS)
 VALUES
 (1, 'SHAIKH',    'SHAIKH@12GMAIL.COM',    'SACHIN SURAT'),
 (2, 'NIDHESH',   'NIDHESH@25GMAIL.COM',   'BHESTAN SURAT'),
 (3, 'NILANCHAL', 'NILANCHAL@55GMAIL.COM', 'UDHNA SURAT'),
 (4, 'SHIVAJI',   'SHIVAJI@54GMAIL.COM',   'NAVSARI SURAT'),
 (5, 'ANKUL',     'ANKUL88@GMAIL.COM',     'PALIGAO SURAT');

 SELECT * FROM CUSTOMERS;

 UPDATE CUSTOMERS
 SET ADDRESS = "PALSANA SURAT"
 WHERE CUSTOMER_ID = 4;

 DELETE FROM CUSTOMERS WHERE CUSTOMER_ID = 1;

 SELECT * FROM CUSTOMERS WHERE NAME = "NIDHESH";



-- 2, ORDERS TABLES

 USE CUSTOMERS;
 

 CREATE TABLE Orders (
    OrderID     INT PRIMARY KEY,
     CustomerID  INT,
    OrderDate   DATE,
    TotalAmount DECIMAL(10,2),
   FOREIGN KEY (CustomerID) REFERENCES Customers(CUSTOMER_ID)
 );

 SELECT * FROM Orders; 

 INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount)
 VALUES
 (101, 2, '2026-12-05', 1500.00),
 (102, 3, '2026-11-25', 2500.50),
 (103, 2, '2026-12-01', 800.00),
 (104, 4, '2026-10-10', 3200.75),
 (105, 3, '2026-09-15', 450.00);

 SELECT * FROM Orders;

 SELECT * FROM Orders WHERE CustomerID = 2;

 UPDATE Orders
 SET TotalAmount = 1800.00 WHERE OrderID = 101;

 SELECT * FROM Orders;

 DELETE FROM Orders WHERE OrderID = 105;

 SELECT * FROM Orders;

 SELECT * FROM Orders WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);

 SELECT MAX(TotalAmount) AS HighestAmount,
        MIN(TotalAmount) AS LowestAmount,
        AVG(TotalAmount) AS AverageAmount
 FROM Orders;


--  3,  PRODUCTS TABLE

USE CUSTOMERS ;


CREATE TABLE Products (
    ProductID   INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price       DECIMAL(10,2),
    Stock       INT
);

SELECT * FROM PRODUCTS;

INSERT INTO Products (ProductID, ProductName, Price, Stock)
VALUES
(1, 'Keyboard',   750.00,  25),
(2, 'Mouse',      450.00,  40),
(3, 'Headphones', 1800.00, 0),
(4, 'Monitor',    8500.00, 10),
(5, 'USB Cable',  150.00,  100);

SELECT * FROM Products;

SELECT * FROM Products ORDER BY Price DESC;

UPDATE Products
SET Price = 900.00 WHERE ProductID = 1;

SELECT * FROM Products;

DELETE FROM Products WHERE Stock = 0;

SELECT * FROM Products;

SELECT * FROM Products WHERE Price BETWEEN 500 AND 2000;

SELECT MAX (PRICE) AS MOSTEXPENSIVE,
MIN (PRICE) AS CHEAPEST FROM PRODUCTS;


-- 4, ORDERDETAILS TABLE


USE CUSTOMERS;


CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID       INT,
    ProductID     INT,
    Quantity      INT,
    SubTotal      DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

SELECT * FROM OrderDetails;

INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, SubTotal)
VALUES
(1, 101, 1, 2, 1800.00),
(2, 101, 5, 3, 450.00),
(3, 102, 2, 4, 1800.00),
(4, 103, 4, 1, 8500.00),
(5, 104, 1, 1, 900.00),
(6, 104, 5, 5, 750.00);

SELECT * FROM OrderDetails;

SELECT SUM(SubTotal) AS TotalRevenue FROM OrderDetails;

SELECT ProductID, SUM(Quantity) AS TotalOrdered
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalOrdered DESC LIMIT 3;

SELECT COUNT(*) AS TimesSold
FROM OrderDetails WHERE ProductID = 1;
