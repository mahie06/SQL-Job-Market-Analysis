1. CREATE TABLE customers (
customer_id INT PRIMARY KEY,
name VARCHAR(50) NOT NULL,
email VARCHAR(100) UNIQUE,
phone VARCHAR(10) CHECK (phone REGEXP '^[0-9]{10}$'),
status VARCHAR(20) DEFAULT 'Active'
);

2.CREATE TABLE categories (
category_id INT PRIMARY KEY,
category_name VARCHAR(50) UNIQUE
);

3.CREATE TABLE products (
product_id INT PRIMARY KEY,
product_name VARCHAR(100) NOT NULL,
price DECIMAL(10,2) CHECK (price > 0),
stock INT DEFAULT 0,
category_id INT,
FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

4.CREATE TABLE orders (
order_id INT PRIMARY KEY,
customer_id INT,
order_date DATE DEFAULT (CURRENT_DATE),
order_status ENUM('Pending','Shipped','Delivered','Cancelled'),
FOREIGN KEY (customer_id) REFERENCES customers5(customer_id)
);

5.CREATE TABLE order_items (
item_id INT PRIMARY KEY,
order_id INT,
product_id INT,
quantity INT CHECK (quantity > 0),
FOREIGN KEY (order_id) REFERENCES orderss(order_id),
FOREIGN KEY (product_id) REFERENCES products(product_id)
);

6.INSERT INTO categories VALUES
(1,'Electronics'),
(2,'Clothing'),
(3,'Books');

INSERT INTO products VALUES
(101,'Laptop',50000,10,1),
(102,'Mobile',20000,15,1),
(103,'T-shirt',800,30,2),
(104,'Jeans',1500,20,2),
(105,'Java Book',600,25,3);

INSERT INTO customers VALUES
(1,'Rahul','rahul@gmail.com','9876543210','Active'),
(2,'Anita','anita@gmail.com','9876543211','Active'),
(3,'Ravi','ravi@gmail.com','9876543212','Active');

INSERT INTO orderss VALUES
(1001,1,CURDATE(),'Pending'),
(1002,2,CURDATE(),'Shipped');

INSERT INTO order_items VALUES
(1,1001,101,1),
(2,1001,105,2),
(3,1002,103,3);

7.INSERT INTO products VALUES (106,'Tablet',-1000,5,1);
INSERT INTO customers VALUES
(4,'Kiran','rahul@gmail.com','9876543213','Active');
INSERT INTO orders VALUES
(1003,10,CURDATE(),'Pending');
ALTER TABLE customers
ADD registration_date DATE DEFAULT (CURRENT_DATE);
