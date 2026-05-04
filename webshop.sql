-- Adatbázis létrehozása
DROP DATABASE IF EXISTS webshop;
CREATE DATABASE webshop;
USE webshop;

-- Táblák létrehozása
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    city VARCHAR(100),
    registration_date DATE
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10,2),
    status VARCHAR(50),
    INDEX idx_customer_id (customer_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Adatok beszúrása
INSERT INTO customers (name, city, registration_date) VALUES
('Kovács Anna', 'Budapest', '2023-01-15'),
('Nagy Péter', 'Debrecen', '2023-03-10'),
('Szabó Gábor', 'Szeged', '2023-05-22'),
('Tóth Erika', 'Budapest', '2023-07-01'),
('Varga László', 'Pécs', '2023-08-18');

INSERT INTO orders (customer_id, order_date, amount, status) VALUES
(1, '2023-02-10', 15000, 'completed'),
(1, '2023-03-15', 22000, 'completed'),
(2, '2023-04-01', 8000, 'cancelled'),
(2, '2023-04-10', 12000, 'completed'),
(3, '2023-06-05', 30000, 'completed'),
(4, '2023-07-10', 5000, 'pending'),
(4, '2023-07-15', 7000, 'completed'),
(5, '2023-09-01', 45000, 'completed');