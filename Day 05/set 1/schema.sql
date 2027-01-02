CREATE DATABASE IF NOT EXISTS RetailInventoryDB;
USE RetailInventoryDB;

-- Drop tables in child-to-parent order so this script can be rerun.
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Warehouses;
DROP TABLE IF EXISTS Suppliers;
DROP TABLE IF EXISTS Categories;

CREATE TABLE Categories (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Suppliers (
    SupplierID INT AUTO_INCREMENT PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL UNIQUE,
    SupplierPhone VARCHAR(15) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Warehouses (
    WarehouseID INT AUTO_INCREMENT PRIMARY KEY,
    WarehouseName VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Products (
    SKU VARCHAR(20) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    CategoryID INT NOT NULL,
    SupplierID INT NOT NULL,
    WarehouseID INT NOT NULL,
    Quantity INT NOT NULL DEFAULT 0,
    ReorderLevel INT NOT NULL DEFAULT 10,
    CONSTRAINT chk_quantity CHECK (Quantity >= 0),
    CONSTRAINT fk_products_category
        FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_products_supplier
        FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_products_warehouse
        FOREIGN KEY (WarehouseID) REFERENCES Warehouses(WarehouseID)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Verify the tables
SHOW TABLES;
DESCRIBE Categories;
DESCRIBE Suppliers;
DESCRIBE Warehouses;
DESCRIBE Products;

SELECT DATABASE();
SHOW TABLES;
SHOW DATABASES;

USE RetailInventoryDB;
SELECT DATABASE();

SHOW TABLES;
