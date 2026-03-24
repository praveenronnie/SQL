INSERT INTO users (name, email, registered_date, membership) 
VALUES ('Praveen', 'praveen123@gmail.com', CURRENT_TIMESTAMP(),'Prime'),
('Alice Johnson', 'alice.j@gmail.com', CURRENT_TIMESTAMP(),'Basic'),
('Bob Smith', 'bob.s@gmail.com', CURRENT_TIMESTAMP(),'Prime'),
('Charlie Brown', 'charlie.b@gmail.com', CURRENT_TIMESTAMP(),'Basic'),
('Daisy Ridley', 'daisy.r@gmail.com', CURRENT_TIMESTAMP(),'Prime');

INSERT INTO products(product_name, price, category, stock) VALUES
('Echo Dot', 49.99, 'Electronics', 120),
('Kindle Paperwhite', 130.5, 'Books', 50),
('Fire Stick', 39.99, 'Electronics', 80),
('Yoga Mat', 19.99, 'Fitness', 200),
('Wireless Mouse', 24.99, 'Electronics', 150),
('Mobile', 49.99, 'Electronics', 300);

INSERT INTO orders(user_id, order_date,total_amount) VALUES
(1, '2025-05-01', 79.98),
(2, '2025-05-03', 129.99),
(1, '2025-05-04', 49.99),
(3, '2025-12-05', 24.99),
(2, '2025-12-03', 129.99),
(1, '2026-01-10', 49.99),
(3, '2026-01-06', 24.99);



INSERT INTO orderdetails(order_id, product_id ,quantity) VALUES
(10, 1, 2),
(11, 3, 1),
(12, 1, 1),
(13, 2, 1),
(14, 1, 2),
(15, 3, 1),
(16, 2, 1),
(17, 1, 1),
(18, 3, 2);
