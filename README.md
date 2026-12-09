# 🔍 Data Digger: E-Commerce SQL Project

A hands-on **MySQL** project that designs and queries a relational database for an **E-Commerce Store**.
It covers **CRUD operations, clauses, operators, aggregate functions, primary keys and foreign keys** across 4 connected tables.

![MySQL](https://img.shields.io/badge/MySQL-8.0-blue?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-orange)
![Tables](https://img.shields.io/badge/Tables-4-green)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

---

## 📌 Objective

Design and manipulate a structured relational database, and use SQL queries to get real insights such as
**revenue, top-selling products, customer orders and price analysis**.

---

## 🗂️ Database Design

**Database name:** `CUSTOMERS`

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--|{ ORDERDETAILS : contains
    PRODUCTS ||--o{ ORDERDETAILS : "appears in"

    CUSTOMERS {
        int CUSTOMER_ID PK
        varchar NAME
        varchar EMAIL
        varchar ADDRESS
    }
    ORDERS {
        int OrderID PK
        int CustomerID FK
        date OrderDate
        decimal TotalAmount
    }
    PRODUCTS {
        int ProductID PK
        varchar ProductName
        decimal Price
        int Stock
    }
    ORDERDETAILS {
        int OrderDetailID PK
        int OrderID FK
        int ProductID FK
        int Quantity
        decimal SubTotal
    }
```

### Relationships
| Parent table | Child table | Linked by |
|---|---|---|
| Customers | Orders | `CustomerID` |
| Orders | OrderDetails | `OrderID` |
| Products | OrderDetails | `ProductID` |

---

## 🧾 Tables and Queries Performed

### 1️⃣ Customers
- Insert 5 sample customers
- Retrieve all customer details
- Update a customer's address
- Delete a customer using `CUSTOMER_ID`
- Display customers by name using `WHERE`

### 2️⃣ Orders
- Insert 5 sample orders
- Retrieve all orders of a specific customer
- Update an order's total amount
- Delete an order using `OrderID`
- Retrieve orders placed in the last 30 days (`DATE_SUB`, `CURDATE`)
- Highest, lowest and average order amount (`MAX`, `MIN`, `AVG`)

### 3️⃣ Products
- Insert 5 sample products
- Retrieve products sorted by price (`ORDER BY ... DESC`)
- Update the price of a product
- Delete out-of-stock products
- Products with price between ₹500 and ₹2000 (`BETWEEN`)
- Most expensive and cheapest product (`MAX`, `MIN`)

### 4️⃣ OrderDetails
- Insert 6 sample records
- Retrieve all details of a specific order
- Total revenue (`SUM`)
- Top 3 most ordered products (`GROUP BY`, `ORDER BY`, `LIMIT`)
- Count how many times a product was sold (`COUNT`)

---

## 💡 Sample Queries

**Total revenue**
```sql
SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;
```
Result: `14200.00`

**Top 3 most ordered products**
```sql
SELECT ProductID, SUM(Quantity) AS TotalOrdered
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalOrdered DESC
LIMIT 3;
```
| ProductID | TotalOrdered |
|---|---|
| 5 | 8 |
| 2 | 4 |
| 1 | 3 |

**Products priced between ₹500 and ₹2000**
```sql
SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;
```

---

## 🧠 SQL Concepts Used

| Category | Concepts |
|---|---|
| **DDL** | `CREATE`, `DROP`, primary key, foreign key |
| **DML** | `INSERT`, `UPDATE`, `DELETE` |
| **DQL** | `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`, `GROUP BY` |
| **Operators** | `BETWEEN`, `>=`, `=` |
| **Aggregates** | `SUM()`, `COUNT()`, `MAX()`, `MIN()`, `AVG()` |
| **Date functions** | `CURDATE()`, `DATE_SUB()` |

---

## ▶️ How to Run

1. Install **MySQL** and **MySQL Workbench**.
2. Create the database (first time only):
   ```sql
   CREATE DATABASE CUSTOMERS;
   ```
3. Open `data_digger_project.sql` in MySQL Workbench.
4. Run the whole script (**Ctrl + Shift + Enter**).
5. Check the result grid after every `SELECT`.

> The script drops the tables at the top (child tables first), so you can run it again and again without errors.

> Note: the "last 30 days" query depends on today's date, so its result changes over time.

---

## 📁 Project Structure

```
data-digger-sql-project/
├── data_digger_project.sql
└── README.md
```

---

## 👤 Author

** Name  SHAIKH AYAN **
GitHub: [SHAIKH-000](https://github.com/your-username)

⭐ If you liked this project, give it a star!
