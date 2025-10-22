-- =====================================================
-- Hardware Inventory Management System
-- Database Creation and Schema Definition
-- =====================================================

-- Create the database
DROP DATABASE IF EXISTS HardwareInventory;
CREATE DATABASE HardwareInventory;
USE HardwareInventory;

-- =====================================================
-- TABLE: Suppliers
-- Stores information about product suppliers
-- =====================================================
CREATE TABLE Suppliers (
    SupplierID INT AUTO_INCREMENT PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL,
    ContactPerson VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Address VARCHAR(255) NOT NULL,
    CONSTRAINT chk_supplier_phone CHECK (Phone REGEXP '^[0-9+()-]+$')
);

-- =====================================================
-- TABLE: Products
-- Stores hardware product information
-- =====================================================
CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(150) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    UnitPrice DECIMAL(10, 2) NOT NULL,
    QuantityInStock INT NOT NULL DEFAULT 0,
    SupplierID INT NOT NULL,
    CONSTRAINT fk_products_supplier FOREIGN KEY (SupplierID) 
        REFERENCES Suppliers(SupplierID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT chk_unit_price CHECK (UnitPrice >= 0),
    CONSTRAINT chk_quantity_stock CHECK (QuantityInStock >= 0)
);

-- =====================================================
-- TABLE: Customers
-- Stores customer information
-- =====================================================
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Address VARCHAR(255) NOT NULL,
    CONSTRAINT chk_customer_phone CHECK (Phone REGEXP '^[0-9+()-]+$')
);

-- =====================================================
-- TABLE: Orders
-- Stores customer order transactions
-- =====================================================
CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    TotalAmount DECIMAL(12, 2) NOT NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (CustomerID) 
        REFERENCES Customers(CustomerID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT chk_total_amount CHECK (TotalAmount >= 0)
);

-- =====================================================
-- TABLE: OrderDetails
-- Links orders with products (many-to-many relationship)
-- =====================================================
CREATE TABLE OrderDetails (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    Subtotal DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_orderdetails_order FOREIGN KEY (OrderID) 
        REFERENCES Orders(OrderID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_orderdetails_product FOREIGN KEY (ProductID) 
        REFERENCES Products(ProductID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT chk_quantity CHECK (Quantity > 0),
    CONSTRAINT chk_subtotal CHECK (Subtotal >= 0)
);

-- =====================================================
-- TABLE: StockEntries
-- Records incoming stock from suppliers
-- =====================================================
CREATE TABLE StockEntries (
    EntryID INT AUTO_INCREMENT PRIMARY KEY,
    ProductID INT NOT NULL,
    SupplierID INT NOT NULL,
    QuantityReceived INT NOT NULL,
    DateReceived DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_stockentries_product FOREIGN KEY (ProductID) 
        REFERENCES Products(ProductID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_stockentries_supplier FOREIGN KEY (SupplierID) 
        REFERENCES Suppliers(SupplierID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT chk_quantity_received CHECK (QuantityReceived > 0)
);

-- =====================================================
-- SAMPLE DATA INSERTION
-- =====================================================

-- Insert Suppliers
INSERT INTO Suppliers (SupplierName, ContactPerson, Phone, Email, Address) VALUES
('BuildMaster Supplies', 'John Kamau', '+254-712-345678', 'john@buildmaster.co.ke', 'Industrial Area, Nairobi'),
('Hardware Direct Ltd', 'Mary Wanjiru', '+254-723-456789', 'mary@hardwaredirect.co.ke', 'Mombasa Road, Nairobi'),
('Tools & More Inc', 'Peter Omondi', '+254-734-567890', 'peter@toolsandmore.co.ke', 'Thika Road, Kiambu');

-- Insert Products
INSERT INTO Products (ProductName, Category, UnitPrice, QuantityInStock, SupplierID) VALUES
('Hammer 500g', 'Hand Tools', 850.00, 45, 1),
('Screwdriver Set', 'Hand Tools', 1200.00, 30, 1),
('Power Drill 12V', 'Power Tools', 8500.00, 15, 2),
('Paint Brush 2inch', 'Painting Supplies', 250.00, 100, 3),
('Wood Screws 100pc', 'Fasteners', 450.00, 200, 1),
('Measuring Tape 5m', 'Measuring Tools', 650.00, 50, 2),
('Safety Gloves', 'Safety Equipment', 320.00, 80, 3),
('Cement 50kg', 'Building Materials', 750.00, 120, 2),
('Pliers Set', 'Hand Tools', 950.00, 40, 1),
('Extension Cable 10m', 'Electrical', 1500.00, 25, 3);

-- Insert Customers
INSERT INTO Customers (CustomerName, Phone, Email, Address) VALUES
('James Mwangi', '+254-701-234567', 'james.mwangi@email.com', 'Westlands, Nairobi'),
('Grace Achieng', '+254-722-345678', 'grace.achieng@email.com', 'Karen, Nairobi'),
('David Mutua', '+254-733-456789', 'david.mutua@email.com', 'Ruiru, Kiambu'),
('Sarah Njeri', '+254-744-567890', NULL, 'Ngong Road, Nairobi'),
('Patrick Otieno', '+254-755-678901', 'patrick.otieno@email.com', 'Kikuyu, Kiambu');

-- Insert Orders
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, '2025-10-15 10:30:00', 10200.00),
(2, '2025-10-16 14:15:00', 2550.00),
(3, '2025-10-18 09:45:00', 4500.00),
(4, '2025-10-20 11:20:00', 1850.00),
(1, '2025-10-21 16:00:00', 8500.00);

-- Insert OrderDetails
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, Subtotal) VALUES
-- Order 1
(1, 3, 1, 8500.00),
(1, 1, 2, 1700.00),
-- Order 2
(2, 4, 10, 2500.00),
(2, 7, 1, 320.00),
-- Order 3
(3, 5, 10, 4500.00),
-- Order 4
(4, 1, 1, 850.00),
(4, 6, 1, 650.00),
(4, 7, 1, 320.00),
-- Order 5
(5, 3, 1, 8500.00);

-- Insert StockEntries
INSERT INTO StockEntries (ProductID, SupplierID, QuantityReceived, DateReceived) VALUES
(1, 1, 50, '2025-10-01 08:00:00'),
(2, 1, 40, '2025-10-02 09:30:00'),
(3, 2, 20, '2025-10-03 10:15:00'),
(4, 3, 150, '2025-10-05 11:00:00'),
(5, 1, 300, '2025-10-06 08:45:00'),
(8, 2, 200, '2025-10-10 07:30:00'),
(10, 3, 30, '2025-10-12 13:00:00');

-- =====================================================
-- USEFUL QUERIES FOR TESTING
-- =====================================================

-- View all products with supplier information
SELECT 
    p.ProductID,
    p.ProductName,
    p.Category,
    p.UnitPrice,
    p.QuantityInStock,
    s.SupplierName
FROM Products p
JOIN Suppliers s ON p.SupplierID = s.SupplierID
ORDER BY p.Category, p.ProductName;

-- View low stock products (less than 20 items)
SELECT 
    ProductName,
    Category,
    QuantityInStock,
    UnitPrice
FROM Products
WHERE QuantityInStock < 20
ORDER BY QuantityInStock;

-- View customer order history
SELECT 
    c.CustomerName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount,
    COUNT(od.OrderDetailID) AS ItemCount
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY c.CustomerName, o.OrderID, o.OrderDate, o.TotalAmount
ORDER BY o.OrderDate DESC;

-- View total sales by product
SELECT 
    p.ProductName,
    SUM(od.Quantity) AS TotalQuantitySold,
    SUM(od.Subtotal) AS TotalRevenue
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductName
ORDER BY TotalRevenue DESC;

-- View stock entry history
SELECT 
    se.EntryID,
    p.ProductName,
    s.SupplierName,
    se.QuantityReceived,
    se.DateReceived
FROM StockEntries se
JOIN Products p ON se.ProductID = p.ProductID
JOIN Suppliers s ON se.SupplierID = s.SupplierID
ORDER BY se.DateReceived DESC;