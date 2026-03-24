CREATE DATABASE amazondb;

USE amazondb;

CREATE TABLE users(
user_id INT PRIMARY KEY AUTO_INCREMENT,
user_name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
registered_date TIMESTAMP NOT NULL,
membership ENUM('Basic', 'Prime') DEFAULT 'Basic'
);

ALTER TABLE users 
MODIFY registered_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL;

CREATE TABLE Products(
product_id INT PRIMARY KEY AUTO_INCREMENT,
product_name VARCHAR(150) NOT NULL,
price DECIMAL(10,2) NOT NULL,
category VARCHAR(100) NOT NULL,
 stock INT NOT NULL
);


CREATE TABLE Orders(
order_id INT PRIMARY KEY AUTO_INCREMENT,
user_id INT,
order_date DATE NOT NULL,
total_amount DECIMAL(10,2) NOT NULL,
FOREIGN KEY(user_id) REFERENCES users(user_id)
);

ALTER TABLE orders
MODIFY order_date DATETIME NOT NULL;

CREATE TABLE OrderDetails(
order_details_id INT PRIMARY KEY AUTO_INCREMENT,
order_id INT,
product_id INT,
quantity INT NOT NULL,
FOREIGN KEY(order_id) REFERENCES Orders(order_id),
FOREIGN KEY(product_id) REFERENCES Products(product_id)
);

