CREATE DATABASE retail_db;
USE retail_db;

-- 1. CREATE TABLES

CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(50)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    CategoryID INT,
    ExpiryDate DATE,
    StockCount INT,
    Price DECIMAL(10,2),
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

CREATE TABLE SalesTransactions (
    TransactionID INT PRIMARY KEY,
    ProductID INT,
    Quantity INT,
    TransactionDate DATE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- 2. INSERT DUMMY DATA

INSERT INTO Categories VALUES
(1, 'Dairy'),
(2, 'Snacks'),
(3, 'Beverages');

INSERT INTO Products VALUES
(101, 'Milk', 1, CURDATE() + INTERVAL 5 DAY, 60, 50),
(102, 'Cheese', 1, CURDATE() + INTERVAL 15 DAY, 40, 120),
(103, 'Chips', 2, CURDATE() + INTERVAL 3 DAY, 80, 20),
(104, 'Juice', 3, CURDATE() + INTERVAL 20 DAY, 100, 30),
(105, 'Butter', 1, CURDATE() + INTERVAL 2 DAY, 70, 90);

INSERT INTO SalesTransactions VALUES
(1, 101, 2, CURDATE() - INTERVAL 10 DAY),
(2, 103, 5, CURDATE() - INTERVAL 20 DAY),
(3, 104, 3, CURDATE() - INTERVAL 40 DAY);

-- 3. EXPIRING SOON (within 7 days AND stock > 50)

SELECT *
FROM Products
WHERE ExpiryDate BETWEEN CURDATE() AND CURDATE() + INTERVAL 7 DAY
AND StockCount > 50;

-- 4. DEAD STOCK (no sales in last 60 days)

SELECT p.*
FROM Products p
LEFT JOIN SalesTransactions s
ON p.ProductID = s.ProductID
AND s.TransactionDate >= CURDATE() - INTERVAL 60 DAY
WHERE s.ProductID IS NULL;

-- 5. REVENUE CONTRIBUTION (last month)

SELECT c.CategoryName, SUM(p.Price * s.Quantity) AS TotalRevenue
FROM SalesTransactions s
JOIN Products p ON s.ProductID = p.ProductID
JOIN Categories c ON p.CategoryID = c.CategoryID
WHERE MONTH(s.TransactionDate) = MONTH(CURDATE() - INTERVAL 1 MONTH)
GROUP BY c.CategoryName
ORDER BY TotalRevenue DESC;