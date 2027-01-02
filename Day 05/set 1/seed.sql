USE RetailInventoryDB;

-- 1. Categories (10 rows)
INSERT INTO Categories (CategoryName) VALUES
('Electronics'),
('Home Appliances'),
('Clothing'),
('Footwear'),
('Groceries'),
('Stationery'),
('Furniture'),
('Sports'),
('Beauty'),
('Automotive');

-- 2. Suppliers (10 rows)
INSERT INTO Suppliers (SupplierName, SupplierPhone) VALUES
('ABC Suppliers', '9876500001'),
('Bright Distributors', '9876500002'),
('City Wholesale', '9876500003'),
('Delta Traders', '9876500004'),
('Evergreen Supplies', '9876500005'),
('FreshMart Supply', '9876500006'),
('Global Goods', '9876500007'),
('Horizon Distributors', '9876500008'),
('Iconic Traders', '9876500009'),
('Jupiter Wholesale', '9876500010');

-- 3. Warehouses (10 rows)
INSERT INTO Warehouses (WarehouseName) VALUES
('Coimbatore Central'),
('Chennai North'),
('Bengaluru East'),
('Mumbai West'),
('Delhi Central'),
('Hyderabad South'),
('Pune Main'),
('Kochi Harbour'),
('Madurai Storage'),
('Salem Depot');

-- 4. Products (10 rows)
-- Foreign key IDs refer to the rows inserted above (IDs 1 to 10).
INSERT INTO Products
(SKU, ProductName, CategoryID, SupplierID, WarehouseID, Quantity, ReorderLevel)
VALUES
('SKU1001', 'Wireless Mouse', 1, 1, 1, 50, 10),
('SKU1002', 'Electric Kettle', 2, 2, 2, 25, 5),
('SKU1003', 'Cotton T-Shirt', 3, 3, 3, 100, 20),
('SKU1004', 'Running Shoes', 4, 4, 4, 40, 10),
('SKU1005', 'Rice 5kg', 5, 5, 5, 80, 15),
('SKU1006', 'Notebook Pack', 6, 6, 6, 60, 10),
('SKU1007', 'Office Chair', 7, 7, 7, 15, 5),
('SKU1008', 'Football', 8, 8, 8, 30, 8),
('SKU1009', 'Face Wash', 9, 9, 9, 45, 10),
('SKU1010', 'Car Floor Mat', 10, 10, 10, 20, 5);

-- Verify row counts
SELECT 'Categories' AS TableName, COUNT(*) AS TotalRows FROM Categories
UNION ALL
SELECT 'Suppliers', COUNT(*) FROM Suppliers
UNION ALL
SELECT 'Warehouses', COUNT(*) FROM Warehouses
UNION ALL
SELECT 'Products', COUNT(*) FROM Products;

USE RetailInventoryDB;

SELECT * FROM Categories;
SELECT * FROM Suppliers;
SELECT * FROM Warehouses;
SELECT * FROM Products;

USE RetailInventoryDB;

INSERT INTO Products
(SKU, ProductName, CategoryID, SupplierID, WarehouseID, Quantity, ReorderLevel)
VALUES
('SKU1001', 'Gaming Mouse', 1, 1, 1, 20, 5);

USE RetailInventoryDB;

INSERT INTO Products
(SKU, ProductName, CategoryID, SupplierID, WarehouseID, Quantity, ReorderLevel)
VALUES
('SKU1011', 'Bluetooth Speaker', 999, 1, 1, 20, 5);

USE RetailInventoryDB;

INSERT INTO Products
(SKU, ProductName, CategoryID, SupplierID, WarehouseID, Quantity, ReorderLevel)
VALUES
('SKU1012', 'Smart Watch', 1, 1, 1, -10, 5);

USE RetailInventoryDB;

INSERT INTO Products
(SKU, ProductName, CategoryID, SupplierID, WarehouseID, Quantity, ReorderLevel)
VALUES
('SKU1013', NULL, 1, 1, 1, 20, 5);

USE RetailInventoryDB;

SELECT * FROM Suppliers
WHERE SupplierID = 1;

UPDATE Suppliers
SET SupplierPhone = '9999990001'
WHERE SupplierID = 1;

SELECT * FROM Suppliers
WHERE SupplierID = 1;

SELECT * FROM Products
WHERE SKU = 'SKU1010';

DELETE FROM Products
WHERE SKU = 'SKU1010';

SELECT * FROM Products
WHERE SKU = 'SKU1010';

USE RetailInventoryDB;

SELECT * FROM Suppliers
WHERE SupplierID = 1;

UPDATE Suppliers
SET SupplierPhone = '9999990002'
WHERE SupplierID = 1;

SELECT * FROM Suppliers
WHERE SupplierID = 1;

USE RetailInventoryDB;

SELECT
    TABLE_NAME,
    ENGINE,
    TABLE_ROWS
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'RetailInventoryDB';

SHOW DATABASES;

USE RetailInventoryDB;

SELECT
    TABLE_NAME,
    ENGINE,
    TABLE_ROWS
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'retailinventorydb';
