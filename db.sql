-- Create Database
CREATE DATABASE IF NOT EXISTS inventory_db;
USE inventory_db;

-- Create Products Table
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    sku VARCHAR(30) NOT NULL UNIQUE,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    category VARCHAR(100),
    brand VARCHAR(100),
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    weight DECIMAL(8,2),
    status ENUM('Active', 'Inactive') DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

INSERT INTO products
(sku, name, description, category, brand, price, stock, weight, status)
VALUES
('SKU001', 'Wireless Mouse', 'Ergonomic wireless mouse', 'Electronics', 'Logitech', 25.99, 120, 0.15, 'Active'),

('SKU002', 'Mechanical Keyboard', 'RGB mechanical keyboard', 'Electronics', 'KeyMaster', 89.99, 75, 0.95, 'Active'),

('SKU003', '27-inch Monitor', 'Full HD IPS Monitor', 'Electronics', 'Samsung', 229.99, 35, 4.80, 'Active'),

('SKU004', 'USB-C Hub', '7-in-1 USB-C Adapter', 'Accessories', 'Anker', 39.99, 150, 0.20, 'Active'),

('SKU005', 'Laptop Stand', 'Adjustable aluminum laptop stand', 'Accessories', 'Nulaxy', 49.99, 90, 0.80, 'Active'),

('SKU006', 'Gaming Headset', 'Surround sound gaming headset', 'Electronics', 'HyperX', 79.99, 60, 0.45, 'Active'),

('SKU007', 'External SSD 1TB', 'Portable USB 3.2 SSD', 'Storage', 'Samsung', 119.99, 55, 0.12, 'Active'),

('SKU008', 'Bluetooth Speaker', 'Portable waterproof speaker', 'Audio', 'JBL', 69.99, 85, 0.55, 'Active'),

('SKU009', 'Smart Watch', 'Fitness tracking smartwatch', 'Wearables', 'FitPro', 149.99, 45, 0.10, 'Active'),

('SKU010', 'Webcam HD', '1080p USB Webcam', 'Electronics', 'Logitech', 59.99, 100, 0.18, 'Active'),

('SKU011', 'Office Chair', 'Ergonomic mesh office chair', 'Furniture', 'FlexiSeat', 199.99, 20, 12.50, 'Active'),

('SKU012', 'Standing Desk', 'Height adjustable standing desk', 'Furniture', 'DeskPro', 399.99, 15, 28.00, 'Active'),

('SKU013', 'LED Desk Lamp', 'Touch control LED lamp', 'Lighting', 'Philips', 34.99, 110, 0.90, 'Active'),

('SKU014', 'Power Bank 20000mAh', 'Fast charging power bank', 'Accessories', 'Anker', 54.99, 140, 0.42, 'Active'),

('SKU015', 'Wireless Charger', '15W fast wireless charger', 'Accessories', 'Belkin', 29.99, 130, 0.14, 'Active'),

('SKU016', 'Noise Cancelling Earbuds', 'Bluetooth ANC earbuds', 'Audio', 'Sony', 179.99, 65, 0.08, 'Active'),

('SKU017', 'Smartphone Tripod', 'Adjustable phone tripod', 'Photography', 'UBeesize', 24.99, 95, 0.60, 'Active'),

('SKU018', 'Portable Projector', 'Mini HD projector', 'Electronics', 'ViewSonic', 299.99, 18, 1.80, 'Active'),

('SKU019', 'Wireless Router', 'Dual-band WiFi 6 Router', 'Networking', 'TP-Link', 129.99, 40, 0.70, 'Active'),

('SKU020', 'Graphic Tablet', 'Digital drawing tablet', 'Accessories', 'Wacom', 249.99, 25, 0.65, 'Active');