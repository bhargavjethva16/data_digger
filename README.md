# Data Digger - SQL Database Management Project

## Project Overview

- Data Digger is a beginner-friendly SQL database management project developed using MySQL. It demonstrates fundamental SQL operations such as database creation, table creation, inserting records, updating data, deleting records, filtering, sorting, aggregate functions, and relational database management using foreign keys.

The project focuses on managing customer information, orders, products, and order details through SQL queries.

## Database Information

* **Database Name:** `data_digger`
* **SQL Language:** MySQL
* **Project Type:** Relational Database Management System (RDBMS)

## Database Structure

The database consists of four main tables:

### 1. Customers

Stores customer information.

| Column Name | Data Type | Description |
| :--- | :--- | :--- |
| `CustomerID` | `INT` | Primary Key, Auto Increment |
| `Name` | `VARCHAR(30)` | Customer Name |
| `Email` | `VARCHAR(50)` | Customer Email |
| `Address` | `VARCHAR(35)` | Customer Address |

### 2. Orders

Stores customer order information.

| Column Name | Data Type | Description |
| :--- | :--- | :--- |
| `OrderID` | `INT` | Primary Key, Auto Increment |
| `OrderDate` | `DATE` | Date of Order |
| `TotalAmount` | `DECIMAL(10,2)` | Total Order Amount |
| `CustomerID` | `INT` | Foreign Key referencing Customers |

### 3. Products

Stores product information.

| Column Name | Data Type | Description |
| :--- | :--- | :--- |
| `ProductID` | `INT` | Primary Key, Auto Increment |
| `ProductName` | `VARCHAR(30)` | Product Name |
| `Price` | `DECIMAL(10,2)` | Product Price |
| `Stock` | `INT` | Available Stock |

### 4. OrderDetails

Stores detailed information about products included in orders.

| Column Name | Data Type | Description |
| :--- | :--- | :--- |
| `OrderDetailID` | `INT` | Primary Key, Auto Increment |
| `OrderID` | `INT` | Foreign Key referencing Orders |
| `ProductID` | `INT` | Foreign Key referencing Products |
| `Quantity` | `INT` | Product Quantity |
| `SubTotal` | `DECIMAL(10,2)` | Subtotal Amount |

## Database Relationships

The project uses primary keys and foreign keys to establish relationships between tables:

* **Customers to Orders:** One-to-Many relationship.
* **Orders to OrderDetails:** One-to-Many relationship.
* **Products to OrderDetails:** One-to-Many relationship.

These relationships help maintain referential integrity and organize data efficiently.

## SQL Concepts Covered

This project demonstrates the following SQL concepts:

### 1. Database Operations

* `CREATE DATABASE`
* `USE DATABASE`

### 2. Table Operations

* `CREATE TABLE`
* `PRIMARY KEY`
* `FOREIGN KEY`
* `AUTO_INCREMENT`
* `NOT NULL`

### 3. Data Manipulation Language (DML)

* `INSERT INTO`
* `UPDATE`
* `DELETE`

### 4. Data Query Language (DQL)

* `SELECT`
* `WHERE`
* `BETWEEN`
* `ORDER BY`
* `GROUP BY`
* `LIMIT`

### 5. Aggregate Functions

* `MAX()` - Finds the maximum value.
* `MIN()` - Finds the minimum value.
* `AVG()` - Calculates the average value.
* `SUM()` - Calculates the total value.
* `COUNT()` - Counts the number of records.

## Project Operations

The following operations are performed in the database:

### Customers

* Insert multiple customer records.
* Update a customer's address.
* Retrieve all customer records.
* Search for a customer by name.
* Delete a customer record.

### Orders

* Create and insert order records.
* Update order amounts.
* Delete specific orders.
* Retrieve orders within a particular date range.
* Calculate maximum, minimum, and average order amounts.

### Products

* Insert product information.
* Display products in descending order of price.
* Update product prices.
* Delete products with zero stock.
* Filter products using the `BETWEEN` operator.
* Find maximum and minimum product prices.

### OrderDetails

* Insert order details.
* Retrieve all order details.
* Calculate total revenue.
* Calculate total quantities sold for each product.
* Count order detail records grouped by product.

## How to Run the Project

Follow these steps to execute the SQL project:

1. Install MySQL Server.
2. Install MySQL Workbench or use the VS Code SQL extension.
3. Open your SQL editor.
4. Create a new SQL file named `data_digger.sql`.
5. Copy the SQL queries into the file.
6. Execute the queries in the correct sequence.
7. Verify the output using `SELECT` statements.

## Project Folder Structure

```text

├── output.txt
├── main.sql
└── README.md
```

## Learning Objectives

Through this project, I practiced:

* Understanding relational database concepts.
* Creating and managing databases and tables.
* Performing CRUD operations.
* Working with primary and foreign keys.
* Retrieving and filtering records.
* Using aggregate functions.
* Grouping and sorting data.
* Understanding relationships between multiple tables.

## Future Improvements

* Add more tables such as Categories and Suppliers.
* Implement `JOIN` operations to retrieve data from multiple tables.
* Add constraints such as `UNIQUE` and `CHECK`.
* Implement stored procedures and triggers.
* Create more advanced reports using SQL queries.

## Author

Bhargav