CREATE DATABASE IF NOT EXISTS minimart;
USE minimart;

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    address VARCHAR(200) DEFAULT 'Unknown',
    customer_type ENUM('Normal','VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE DEFAULT (CURRENT_DATE()),
    status ENUM('completed','cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    total_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type)
VALUES
	('Nguyen Van A','090000001','Ha Noi','VIP'),
	('Tran Thi B','090000002','Ha Noi','Normal'),
	('Le Van C','090000003','Hai Phong','VIP'),
	('Pham Thi D','090000004','Da Nang','Normal'),
	('Hoang Van E','090000005','HCM','Normal'),
	('Do Thi F','090000006','Ha Noi','Normal'),
	('Bui Van G','090000007','Ha Noi','Normal');
    
INSERT INTO products (product_name, category, price, stock) 
VALUES
	('Milk','Food',20000,50),
	('Bread','Food',10000,40),
	('Apple','Food',15000,0),
	('Shampoo','Cosmetic',80000,30),
	('Soap','Cosmetic',15000,25),
	('Toothpaste','Cosmetic',30000,20),
	('Coca Cola','Drink',10000,100),
	('Pepsi','Drink',10000,80),
	('Orange Juice','Drink',25000,60),
	('Water','Drink',5000,200);
    
INSERT INTO orders (customer_id, order_date, status) 
VALUES
	(1,'2026-04-01','completed'),
	(2,'2026-04-02','completed'),
	(3,'2026-04-03','cancelled'),
	(4,'2026-04-04','completed'),
	(5,'2026-04-05','completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) 
VALUES
	(1,1,2,40000),
	(1,2,3,30000),

	(2,4,1,80000),
	(2,5,2,30000),

	(3,6,1,30000),
	(3,7,2,20000),

	(4,8,3,30000),
	(4,9,1,25000),
	(4,10,2,10000),

	(5,1,1,20000),
	(5,3,2,30000),
	(5,7,1,10000);
    
UPDATE products
SET stock = stock - 5
WHERE id = 1;