-- Create database store
CREATE DATABASE store;

-- Select database store
USE store;

-- Create products table
CREATE TABLE products (
productID INT PRIMARY KEY AUTO_INCREMENT,
ProductName VARCHAR(100) NOT NULL,
buyPrice FLOAT NOT NULL,
productQty INT NOT NULL
);

-- Create customers table
CREATE TABLE customers (
customerID INT PRIMARY KEY AUTO_INCREMENT,
firstName VARCHAR(50) NOT NULL,
lastName VARCHAR(50) NOT NULL,
email VARCHAR(255) UNIQUE NOT NULL,
country VARCHAR(100) NOT NULL
);


-- Create orders table
CREATE TABLE orders (
orderID INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
customerID INT,
productID INT,
quantity INT NOT NULL,
orderDate date NOT NULL,
shippedDate date NOT NULL,
orderStatus VARCHAR(15) NOT NULL,
FOREIGN KEY (productID) REFERENCES products(productID),
FOREIGN KEY (customerID) REFERENCES customers(customerID)

);


-- Create payments table
CREATE TABLE payments (
paymentID INT PRIMARY KEY AUTO_INCREMENT,
customerID INT,
amount FLOAT NOT NULL,
paymentDate date NOT NULL,
FOREIGN KEY (customerID) REFERENCES customers(customerID)
);



/* INSEERT DATA INTO products table*/
INSERT INTO products(productID, ProductName, buyPrice, productQty) VALUES (9081,  'Washing Powder', 120, 4794);
INSERT INTO products(productID, ProductName, buyPrice, productQty) VALUES (9082,  'Toothpaste', 54, 3694);
INSERT INTO products(productID, ProductName, buyPrice, productQty) VALUES (9083,  'Soap', 25, 9594);

-- Query products table
SELECT * FROM products;



/* INSEERT DATA INTO customers table*/
INSERT INTO customers(customerID, firstName, lastName, email, country) VALUES(1, 'Donald J', 'Hardin', 'donaldj@gmail.com', 'US');
INSERT INTO customers(customerID, firstName, lastName, email, country) VALUES(2, 'Eloise', 'Harvey', 'EloiseHarvey@jourrapide.com', 'UK');
INSERT INTO customers(customerID, firstName, lastName, email, country) VALUES(3, 'Candido', 'Manna', 'CandidoManna@armyspy.com', 'Italy');

-- Query customers table
SELECT * FROM customers;



/* INSEERT DATA INTO orders table*/
INSERT INTO orders(orderID, customerID, productID, quantity, orderDate, shippedDate, orderStatus) VALUES (9076, 2, 9083, '15', '2025-09-23', '2025-09-24', 'In transit');
INSERT INTO orders(orderID, customerID, productID, quantity, orderDate, shippedDate, orderStatus) VALUES (9077, 1, 9082, '5', '2025-09-20', '2025-09-22', 'Delivered');
INSERT INTO orders(orderID, customerID, productID, quantity, orderDate, shippedDate, orderStatus) VALUES (9078, 3, 9081, '6', '2025-09-20', '2025-09-22', 'Delivered');

-- Query orders table
SELECT * FROM orders;


/* INSEERT DATA INTO orders table*/
INSERT INTO payments(paymentID, customerID, amount, paymentDate) VALUES(1, 2, 375, '2025-09-23');
INSERT INTO payments(paymentID, customerID, amount, paymentDate) VALUES(2, 1, 270, '2025-09-20');
INSERT INTO payments(paymentID, customerID, amount, paymentDate) VALUES(3, 3, 600, '2025-09-20');

-- Query payments table
SELECT * FROM payments;