-- Suppliers Table
CREATE TABLE Suppliers (
    SupplierID INT AUTO_INCREMENT PRIMARY KEY, 
    SupplierName TEXT,
    ContactNumber TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL DEFAULT NULL    
);
-- Products Table
CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY , 
    ProductName TEXT ,
    price DECIMAL(10, 2),
    StockQuantity INT,
    SupplierID INT,
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL DEFAULT NULL 
);
-- Sales Table
CREATE TABLE Sales (
    SaleID INT AUTO_INCREMENT PRIMARY KEY, 
    ProductID INT,
    SaleDate DATETIME,
    QuantitySold INT,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL DEFAULT NULL 
);
-- Add a column Category
ALTER TABLE Products
ADD COLUMN Category TEXT;
-- Remove the Category column
ALTER TABLE Products
DROP COLUMN Category;
-- Change “ContactNumber” column
ALTER TABLE Suppliers
MODIFY COLUMN ContactNumber VARCHAR(15);
-- Add a NOT NULL constraint
ALTER TABLE Products
MODIFY COLUMN ProductName TEXT NOT NULL;
-- INSERT DATA
INSERT INTO Suppliers (SupplierName, ContactNumber) VALUES 
('FreshFoods', '01001234567');

INSERT INTO Products (ProductName, price, StockQuantity, SupplierID) VALUES 
('Milk', 15.00, 50, 1),
('Bread', 10.00, 30, 1),
('Eggs', 20.00, 40, 1);

INSERT INTO Sales (ProductID, QuantitySold, SaleDate)
VALUES ((SELECT ProductID FROM Products WHERE ProductName = 'Milk'),2,'2025-05-20');

-- Update price of Bread
UPDATE Products
SET Price = 25.00
WHERE ProductName = 'Bread';
-- Delete Eggs from Products
DELETE FROM Products
WHERE ProductName = 'Eggs';
-- Retrieve the total quantity sold
SELECT p.ProductName, SUM(s.QuantitySold) AS TotalQuantitySold
FROM Products p
LEFT JOIN Sales s ON p.ProductID = s.ProductID
GROUP BY p.ProductName;
-- Get the product with the highest stock
SELECT ProductName, StockQuantity
FROM Products
ORDER BY StockQuantity DESC
LIMIT 1;
-- Serch for suppliers by "F"
SELECT * FROM Suppliers
WHERE SupplierName LIKE 'F%';
-- Show all products that have never been sold
SELECT p.ProductName
FROM products p
LEFT JOIN Sales s ON p.ProductID = s.ProductID
WHERE s.SaleID IS NULL;
-- Get all sales along
SELECT p.ProductName, s.SaleDate, s.QuantitySold
FROM Sales s
JOIN Products p ON s.ProductID = p.ProductID;
-- Create a user “store_manager”
CREATE USER 'store_manager'@'localhost' IDENTIFIED BY '12345';
-- Grant SELECT, INSERT, and UPDATE 
GRANT SELECT, INSERT, UPDATE ON *.* TO 'store_manager'@'localhost';
-- Revoke UPDATE
REVOKE UPDATE ON *.* FROM 'store_manager'@'localhost';
-- Grant DELETE
GRANT DELETE ON *.* TO 'store_manager'@'localhost';

 