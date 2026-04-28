CREATE DATABASE SalesManagement_db;
USE SalesManagement_db;

CREATE TABLE Product (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    nha_san_xuat VARCHAR(100),
    price DECIMAL(15,2),
    stock INT
);

CREATE TABLE Customer (
    customer_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    phone VARCHAR(20),
    address VARCHAR(255)
);

CREATE TABLE Orders (
    order_id VARCHAR(10) PRIMARY KEY,
    order_date DATE,
    total_amount DECIMAL(15,2),
    customer_id VARCHAR(10),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Order_Detail (
    order_id VARCHAR(10),
    product_id VARCHAR(10),
    quantity INT,
    price_at_time DECIMAL(15,2),
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

ALTER TABLE Orders
ADD note TEXT;

ALTER TABLE Product
CHANGE nha_san_xuat nha_san_xuat VARCHAR(100);

DROP TABLE Order_Detail;
DROP TABLE Orders;

INSERT INTO Product VALUES
('P001', 'MacBook Air M2', 'Apple', 18000000, 10),
('P002', 'iPhone 14', 'Apple', 20000000, 15),
('P003', 'Dell XPS 13', 'Dell', 17000000, 8),
('P004', 'Asus ROG', 'Asus', 22000000, 5),
('P005', 'Logitech Mouse', 'Logitech', 500000, 50);

INSERT INTO Customer VALUES
('C001', 'Tran Quang Long', 'ruymej@gmail.com', '0123456789', 'HCM'),
('C002', 'Hoang Kim Ngoc', 'kimngoc151107@gmail.com', NULL, 'HN'),
('C003', 'Nguyen Thi Ngoc Tram', 'cham1612@gmail.com', '0987654321', 'Hue'),
('C004', 'Nguyen Bao Nhu', 'pukhu14@gmail.com', NULL, 'DN'),
('C005', 'Phan Thi Nhu Quynh', 'nhuquynh1212@gmail.com', '0111222333', 'DL');

INSERT INTO Orders (order_id, order_date, total_amount, customer_id) VALUES
('DH001', '2026-04-01', 20000000, 'C001'),
('DH002', '2026-04-02', 18000000, 'C003'),
('DH003', '2026-04-03', 500000, 'C005'),
('DH004', '2026-04-04', 17000000, 'C001'),
('DH005', '2026-04-05', 22000000, 'C003');

INSERT INTO Order_Detail VALUES
('DH001', 'P002', 1, 20000000),
('DH002', 'P001', 1, 18000000),
('DH003', 'P005', 1, 500000),
('DH004', 'P003', 1, 17000000),
('DH005', 'P004', 1, 22000000);

UPDATE Product
SET price = price * 1.1
WHERE nha_san_xuat = 'Apple';

DELETE FROM Customer
WHERE phone IS NULL;

SELECT *
FROM Product
WHERE price BETWEEN 10000000 AND 20000000;

SELECT p.product_name
FROM Order_Detail od
JOIN Product p ON od.product_id = p.product_id
WHERE od.order_id = 'DH001';

SELECT DISTINCT c.*
FROM Customer c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Detail od ON o.order_id = od.order_id
JOIN Product p ON od.product_id = p.product_id
WHERE p.product_name = 'MacBook Air M2';SELECT * FROM SalesManagement.Customer;