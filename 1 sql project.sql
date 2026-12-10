#--  1,CUSTOMER TABLE

USE CUSTOMERS;

# USE CASE: Clean start. Old tables are dropped so the script can run again without errors.
# Child tables are dropped first because they depend on the parent tables (foreign keys).
DROP TABLE IF EXISTS OrderDetails;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS CUSTOMERS;

# CREATING TABLE NAME CUSTOMERS
# USE CASE: Stores the basic details of every customer of the store. CUSTOMER_ID is the primary key (unique for each customer).

CREATE TABLE CUSTOMERS (
   CUSTOMER_ID INT PRIMARY KEY,
   NAME        VARCHAR(50),
  EMAIL       VARCHAR(30),
  ADDRESS     VARCHAR(40)
);


# INSERTING DATA INTO TABELE
# USE CASE: Adds 5 sample customers so we have data to work with.

 INSERT INTO CUSTOMERS (CUSTOMER_ID, NAME, EMAIL, ADDRESS)
 VALUES
 (1, 'SHAIKH',    'SHAIKH@12GMAIL.COM',    'SACHIN SURAT'),
 (2, 'NIDHESH',   'NIDHESH@25GMAIL.COM',   'BHESTAN SURAT'),
 (3, 'NILANCHAL', 'NILANCHAL@55GMAIL.COM', 'UDHNA SURAT'),
 (4, 'SHIVAJI',   'SHIVAJI@54GMAIL.COM',   'NAVSARI SURAT'),
 (5, 'ANKUL',     'ANKUL88@GMAIL.COM',     'PALIGAO SURAT');
 
#RETRAVING ALL CUSTOMERS TABLE
# USE CASE: Shows every customer with all columns. Used to check that the insert worked.
 SELECT * FROM CUSTOMERS;

# UPDATING CUSTOMER ADDRESS BY CUSTOMERID
# USE CASE: When a customer shifts to a new place, only that customer's address is changed (customer 4). WHERE makes sure other rows are not touched.
 UPDATE CUSTOMERS
 SET ADDRESS = "PALSANA SURAT"
 WHERE CUSTOMER_ID = 4;
 
# DELETING CUSTOMER BY CUSTOMERID
# USE CASE: Removes one customer (customer 1) from the database, for example when the customer account is closed.
 DELETE FROM CUSTOMERS WHERE CUSTOMER_ID = 1;

# RETRIVING  ALL CUSTOMERS WHERE NAME NIDESH  
# USE CASE: Searches for customers by name. Useful to find a particular customer's details quickly.
 SELECT * FROM CUSTOMERS WHERE NAME = "NIDHESH";

# 2, ORDERS TABLES

 USE CUSTOMERS;
 
# CREATING TABLE NAME ORDERS 
# USE CASE: Stores every order placed. CustomerID is a foreign key, so each order is linked to a customer who exists in the CUSTOMERS table.

 CREATE TABLE Orders (
    OrderID     INT PRIMARY KEY,
     CustomerID  INT,
    OrderDate   DATE,
    TotalAmount DECIMAL(10,2),
   FOREIGN KEY (CustomerID) REFERENCES Customers(CUSTOMER_ID)
 );

# INSERTING DATA INTO TABLE 
# USE CASE: Adds 5 sample orders placed by customers 2, 3 and 4.

 INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount)
 VALUES
 (101, 2, '2026-12-05', 1500.00),
 (102, 3, '2026-11-25', 2500.50),
 (103, 2, '2026-12-01', 800.00),
 (104, 4, '2026-10-10', 3200.75),
 (105, 3, '2026-09-15', 450.00);

#RETRAVING ALL ORDERS TABLE
# USE CASE: Shows all orders. Used to check that the insert worked.
 SELECT * FROM Orders;
 
 #RETRIVING  ALL CUSTOMERS WHERE CUSTOMERID 2  
 # USE CASE: Shows all orders made by one specific customer (customer 2), like an order history.
 SELECT * FROM Orders WHERE CustomerID = 2;
 
# UPDATING CUSTOMER ORDERS BY TOTALAMOUNT
# USE CASE: Corrects the total amount of an order (order 101), for example after a price change or discount.
 UPDATE Orders SET TotalAmount = 1800.00 WHERE OrderID = 101;

# DELETING ORDER FROM CUSTOMER ID
# USE CASE: Cancels and removes one order (order 105) using its OrderID.
 DELETE FROM Orders WHERE OrderID = 105;

 #RETRIVING  ALL CUSTOMERS BY ORDERS
 # USE CASE: Shows the orders table again to confirm that the update and delete worked.
 SELECT * FROM Orders;


 # USE CASE: Shows only the recent orders placed in the last 30 days. CURDATE() is today's date and DATE_SUB() goes 30 days back from it.
 SELECT * FROM Orders WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);

 # USE CASE: Order amount analysis. Gives the biggest order, the smallest order and the average order value in one result.
 SELECT MAX(TotalAmount) AS HighestAmount,
        MIN(TotalAmount) AS LowestAmount,
        AVG(TotalAmount) AS AverageAmount
 FROM Orders;


--  3,  PRODUCTS TABLE

USE CUSTOMERS ;

# CREATING TABLE NAME PRODUCTS 
# USE CASE: Stores the items the shop sells, with their price and how many are in stock.

CREATE TABLE Products (
    ProductID   INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price       DECIMAL(10,2),
    Stock       INT
);

# USE CASE: Shows the empty products table right after creating it.
SELECT * FROM PRODUCTS;

# INSERTING DATA INTO TABLE 
# USE CASE: Adds 5 sample products. Headphones has stock 0, so it can be deleted later as an out-of-stock product.

INSERT INTO Products (ProductID, ProductName, Price, Stock)
VALUES
(1, 'Keyboard',   750.00,  25),
(2, 'Mouse',      450.00,  40),
(3, 'Headphones', 1800.00, 0),
(4, 'Monitor',    8500.00, 10),
(5, 'USB Cable',  150.00,  100);

# USE CASE: Shows all products. Used to check that the insert worked.
SELECT * FROM Products;

# USE CASE: Shows products from the most expensive to the cheapest (DESC = descending order).
SELECT * FROM Products ORDER BY Price DESC;

# USE CASE: Changes the price of one specific product (product 1) when its price changes.
UPDATE Products
SET Price = 900.00 WHERE ProductID = 1;

# USE CASE: Shows the products again to confirm that the price was updated.
SELECT * FROM Products;

# USE CASE: Removes the products that are out of stock (stock = 0), so the shop does not list items it cannot sell.
DELETE FROM Products WHERE Stock = 0;

# USE CASE: Shows the products again to confirm that the out-of-stock product was deleted.
SELECT * FROM Products;

# USE CASE: Shows the mid-range products, whose price is between 500 and 2000 (both values included).
SELECT * FROM Products WHERE Price BETWEEN 500 AND 2000;

# USE CASE: Finds the most expensive product price (MAX) and the cheapest product price (MIN).
SELECT MAX (PRICE) AS MOSTEXPENSIVE,
MIN (PRICE) AS CHEAPEST FROM PRODUCTS;


-- 4, ORDERDETAILS TABLE


USE CUSTOMERS;

# CREATING TABLE NAME ORDERDETAILS
# USE CASE: Stores which products were bought in which order, and how many. It links the Orders table and the Products table with two foreign keys.

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID       INT,
    ProductID     INT,
    Quantity      INT,
    SubTotal      DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

# USE CASE: Shows the empty OrderDetails table right after creating it.
SELECT * FROM OrderDetails;

# INSERTING DATA INTO TABLE 
# USE CASE: Adds 6 sample records. SubTotal = Quantity x Price of that product. One order can have more than one product (order 101 and 104).

INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, SubTotal)
VALUES
(1, 101, 1, 2, 1800.00),
(2, 101, 5, 3, 450.00),
(3, 102, 2, 4, 1800.00),
(4, 103, 4, 1, 8500.00),
(5, 104, 1, 1, 900.00),
(6, 104, 5, 5, 750.00);

# USE CASE: Shows all order details. Used to check that the insert worked.
SELECT * FROM OrderDetails;

# USE CASE: Shows what was bought in one specific order (order 101), like the items of a bill.
SELECT * FROM OrderDetails WHERE OrderID = 101;

# USE CASE: Calculates the total revenue (total money earned) from all orders by adding all SubTotal values with SUM().
SELECT SUM(SubTotal) AS TotalRevenue FROM OrderDetails;

# USE CASE: Finds the top 3 best-selling products. GROUP BY adds up the quantity of each product, ORDER BY DESC puts the highest first, and LIMIT 3 keeps only the first 3.
SELECT ProductID, SUM(Quantity) AS TotalOrdered
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalOrdered DESC
LIMIT 3;

# USE CASE: Counts in how many order lines one product (product 1) was sold, using COUNT().
SELECT COUNT(*) AS TimesSold
FROM OrderDetails
WHERE ProductID = 1;
