CREATE DATABASE order_management;
CREATE TABLE category
(category_id INT PRIMARY KEY,
category_name VARCHAR(60))
CREATE TABLE product
(product_id INT PRIMARY KEY,
product_name VARCHAR(70),
product_description VARCHAR(100),
price FLOAT,
category_id INT,
FOREIGN KEY (category_id) REFERENCES
category(category_id)
)


CREATE TABLE customer 
(cust_id INT PRIMARY KEY,
cust_name VARCHAR(70),
age INT,
country VARCHAR(50),
phone NUMERIC
)
CREATE TABLE address
(address_id INT PRIMARY KEY,
address_line1 VARCHAR(90),
address_line2 VARCHAR(90),
cust_id INT,
FOREIGN KEY (cust_id) REFERENCES
customer(cust_id),
UNIQUE (cust_id, address_id)
)

CREATE TABLE orders
(order_id INT PRIMARY KEY,
cust_id INT,
order_date DATE,
status VARCHAR(30),
total_amount DECIMAL(10,2),
FOREIGN KEY (cust_id) REFERENCES
customer(cust_id)
)
CREATE TABLE order_details
(order_detail_id INT PRIMARY KEY,
order_id INT,
product_id INT,
FOREIGN KEY (order_id) REFERENCES
orders(order_id),
FOREIGN KEY (product_id) REFERENCES
product(product_id))
