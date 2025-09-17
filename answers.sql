-- ============================================================
-- Assignment: Database Design and Normalization
-- Author: [Your Name]
-- Date: [Current Date]
-- ============================================================

-- ============================================================
-- QUESTION 1: Achieving 1NF (First Normal Form)
-- ============================================================
-- Original Table: ProductDetail (contains multi-valued column "Products")
-- Goal: Ensure each row represents ONE product per order.

-- Step 1: Create a new normalized table
CREATE TABLE ProductDetail_1NF (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(100)
);

-- Step 2: Insert data so that each row contains ONE product
INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product) VALUES
(101, 'John Doe', 'Laptop'),
(101, 'John Doe', 'Mouse'),
(102, 'Jane Smith', 'Tablet'),
(102, 'Jane Smith', 'Keyboard'),
(102, 'Jane Smith', 'Mouse'),
(103, 'Emily Clark', 'Phone');

-- Now each row represents a single product per order.

-- ============================================================
-- QUESTION 2: Achieving 2NF (Second Normal Form)
-- ============================================================
-- Original Table: OrderDetails (already in 1NF)
-- Problem: CustomerName depends only on OrderID (partial dependency).
-- Goal: Remove partial dependency by creating separate tables.

-- Step 1: Create a new table for Orders (storing OrderID + CustomerName)
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Step 2: Populate Orders table with unique OrderIDs and CustomerNames
INSERT INTO Orders (OrderID, CustomerName) VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

-- Step 3: Create a new table for OrderProducts (storing product & quantity)
CREATE TABLE OrderProducts (
    OrderProductID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    Product VARCHAR(100),
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Step 4: Populate OrderProducts table
INSERT INTO OrderProducts (OrderID, Product, Quantity) VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);

-- ✅ Now we have:
-- Orders table with unique OrderID -> CustomerName (no redundancy)
-- OrderProducts table with OrderID -> Product + Quantity (full dependency)
