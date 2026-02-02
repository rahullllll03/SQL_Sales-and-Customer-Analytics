-- Sample Data

INSERT INTO customers (name, city, segment, signup_date) VALUES
('Rahul', 'Pune', 'Retail', '2023-01-10'),
('Amit', 'Mumbai', 'Corporate', '2022-11-05'),
('Sneha', 'Delhi', 'Retail', '2024-02-15'),
('Rohan', 'Bangalore', 'SMB', '2023-08-20');

INSERT INTO products (product_name, category, price) VALUES
('Laptop', 'Electronics', 65000),
('Mobile', 'Electronics', 30000),
('Desk Chair', 'Furniture', 8500),
('Monitor', 'Electronics', 15000);

INSERT INTO sales (customer_id, product_id, quantity, sale_date) VALUES
(1, 1, 1, '2024-01-15'),
(1, 2, 1, '2024-02-10'),
(2, 1, 5, '2024-02-20'),
(3, 4, 2, '2024-03-05'),
(4, 3, 3, '2024-03-18');
