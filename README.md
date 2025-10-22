# Hardware Inventory Management System - README

## Table of Contents
- [Overview](#overview)
- [System Architecture](#system-architecture)
- [Database Schema](#database-schema)
- [Prerequisites](#prerequisites)
- [Installation and Setup](#installation-and-setup)
- [Database Features](#database-features)
- [Business Use Cases](#business-use-cases)
- [Query Examples](#query-examples)
- [Troubleshooting](#troubleshooting)
- [Future Enhancements](#future-enhancements)

---

## Overview

The Hardware Inventory Management System is a comprehensive relational database solution designed for hardware stores to efficiently manage their inventory, track sales, monitor stock levels, and maintain supplier relationships.

### Key Objectives
- Track product inventory in real-time
- Manage supplier information and relationships
- Record customer transactions
- Monitor stock movements and restocking needs
- Generate business insights through queries

---

## System Architecture

The system follows a normalized relational database design with six main entities:

**Suppliers** provide **Products**, which are sold through **Orders** placed by **Customers**. The **OrderDetails** table creates a many-to-many relationship between Orders and Products. **StockEntries** records incoming inventory from suppliers.

### Relationships
- One supplier can supply many products (1:M)
- One product can appear in many orders through OrderDetails (M:M)
- One customer can make many orders (1:M)
- One product can have many stock entries (1:M)

---

## Database Schema

### 1. Suppliers
Stores information about product suppliers including company name, contact person, phone, email, and physical address. Each supplier has a unique identifier and validated contact information.

### 2. Products
Contains details of all hardware items in inventory. Each product includes name, category, unit price, current stock quantity, and a reference to its supplier. Prices and quantities are constrained to non-negative values.

### 3. Customers
Records customer information including name, phone, email (optional), and delivery address. Each customer has a unique identifier for tracking purchases.

### 4. Orders
Tracks customer purchase transactions with order date and total amount. Each order is linked to a specific customer and timestamped automatically.

### 5. OrderDetails
Links orders with products in a junction table that handles the many-to-many relationship. Each record contains the quantity ordered and subtotal for that line item.

### 6. StockEntries
Records incoming stock from suppliers including the product received, supplier, quantity, and date received. This tracks inventory replenishment over time.

---

## Prerequisites

Before installing the system, you need:

**MySQL Server** version 5.7 or higher. You can download it from the official MySQL website.

**MySQL Client** such as MySQL Command Line Client, MySQL Workbench, phpMyAdmin, DBeaver, or similar tools.

**System Requirements** include any modern operating system (Windows, macOS, or Linux) with at least 100MB free disk space and administrative privileges to create databases.

---

## Installation and Setup

### Method 1: Using MySQL Command Line
Start your MySQL server, login using your credentials, and execute the SQL script using the source command with the path to the hardware_inventory.sql file. Verify installation by checking that the HardwareInventory database and all tables appear.

### Method 2: Using MySQL Workbench
Open MySQL Workbench, connect to your server, use the File menu to open the SQL script, and click the Execute button. Verify tables appear in the left sidebar.

### Method 3: Using phpMyAdmin
Login to phpMyAdmin, navigate to the Import tab, select the SQL file, and click Go. Verify the HardwareInventory database appears in the database list.

### Method 4: Direct Command Line Execution
Use the mysql command with input redirection to execute the file directly without logging in first.

---

## Database Features

### Data Integrity Constraints

The system implements referential integrity through foreign keys that ensure valid relationships between tables. Domain constraints validate data ranges using CHECK constraints. Primary keys ensure entity integrity with unique records. Business rules are enforced such as non-negative prices and quantities.

### Cascade Rules

The database uses ON DELETE RESTRICT to prevent deletion of records that are referenced elsewhere, ON DELETE CASCADE to automatically remove related records when a parent is deleted, and ON UPDATE CASCADE to propagate changes to related records.

For example, you cannot delete a supplier if they have products in the system. However, deleting an order will automatically remove its associated order details. Updating a customer ID will automatically update all their orders.

### Sample Data

The database comes pre-populated with 3 suppliers, 10 products across 6 categories, 5 customers, 5 orders with 9 line items, and 7 stock entries. This allows immediate testing and demonstration of the system.

---

## Business Use Cases

### Processing a New Order
To process an order, first create a new order record linked to the customer with the total amount. Then add order detail records for each product being purchased. Finally, update the inventory quantities for the products sold.

### Receiving Stock from Supplier
When receiving stock, create a stock entry record documenting the product, supplier, quantity, and date. Then update the product's quantity in stock to reflect the new inventory.

### Finding Products to Reorder
Query products where the quantity in stock falls below a threshold (such as 20 units). Join with supplier information to get contact details for reordering.

### Generating Sales Reports
Analyze orders by grouping by time periods to calculate total orders, total revenue, and average order value. Filter by date ranges to generate monthly or quarterly reports.

---

## Query Examples

The SQL file includes several useful queries:

**View All Products with Suppliers** - Joins products and suppliers to display inventory with supplier names, sorted by category and product name.

**Check Low Stock Products** - Identifies products with quantities below 20 units, useful for determining what needs restocking.

**Customer Order History** - Shows each customer's orders with dates, totals, and item counts.

**Top Selling Products** - Aggregates order details to show total quantity sold and revenue for each product.

**Stock Entry History** - Lists all stock receipts with product names, supplier names, quantities, and dates.

---

## Troubleshooting

### Access Denied Errors
Ensure you are using the correct MySQL username and password when connecting to the server.

### Database Already Exists
The script includes a DROP DATABASE statement. If you want to preserve existing data, remove or comment out that line before running the script.

### Foreign Key Constraint Failures
These occur when attempting to delete or update data that is referenced by other records. Check the cascade rules or delete child records first before removing parent records.

### Table Doesn't Exist
Verify you are connected to the correct database using the USE command before running queries.

### Character Encoding Issues
If you encounter encoding problems with special characters, alter the database to use UTF-8 encoding.

---

## Future Enhancements

### User Authentication and Roles
Implement user accounts for staff members with role-based access control to restrict permissions based on job functions.

### Product Images
Add support for product images through URLs or binary storage, potentially using a separate table to handle multiple images per product.

### Inventory Alerts
Create automated alerts using views or triggers to notify when stock levels fall below reorder points.

### Payment Tracking
Expand the orders system to track payment methods, payment status, and partial payments.

### Product Returns
Create a returns management system that tracks returned items and links them back to original orders.

### Reporting Views
Build pre-defined views for common business reports and create stored procedures for complex analytical queries.

### Audit Trail
Implement logging to track all changes to critical tables, recording who made changes and when.

### Multi-location Support
Add support for multiple warehouses or store locations and track inventory separately by location.

---

## Notes

The database uses AUTO_INCREMENT for all primary keys to ensure unique identifiers. All monetary values use DECIMAL(10,2) for precision in financial calculations. Timestamps are automatically set using DEFAULT CURRENT_TIMESTAMP. Phone numbers are validated using CHECK constraints with regular expressions. Sample data uses Kenyan context including phone numbers, locations, and currency format.

---

## Project Information

**Project Type:** Academic Database Project  
**Course:** Database Management Systems  
**Last Updated:** October 22, 2025  
**Version:** 1.0  
**Database Engine:** MySQL 5.7+

---

## Support

For questions or issues, review the troubleshooting section, check the MySQL documentation at the official MySQL website, or consult your database course materials.