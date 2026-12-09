CREATE DATABASE online_shopping;
CREATE TABLE category
(category_id INT PRIMARY KEY,
category_name VARCHAR(60) NOT NULL UNIQUE);
CREATE TABLE product
(product_id INT PRIMARY KEY,
product_name VARCHAR(70)NOT NULL,
product_description VARCHAR(100),
price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
category_id INT NOT NULL,
FOREIGN KEY (category_id) REFERENCES
category(category_id)
);


CREATE TABLE customer 
(cust_id INT PRIMARY KEY,
cust_name VARCHAR(70)NOT NULL,
age INT NOT NULL CHECK (age >= 18),
country VARCHAR(50),
phone VARCHAR(15) UNIQUE
);
CREATE TABLE address
(address_id INT PRIMARY KEY,
address_line1 VARCHAR(90)NOT NULL,
address_line2 VARCHAR(90),
cust_id INT NOT NULL,
FOREIGN KEY (cust_id) REFERENCES
customer(cust_id),
UNIQUE (cust_id, address_id)
);

CREATE TABLE orders
(order_id INT PRIMARY KEY,
cust_id INT NOT NULL,
address_id INT NOT NULL,
order_date DATE NOT NULL DEFAULT CURRENT_DATE,
status VARCHAR(30) NOT NULL DEFAULT 'Pending',
total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
FOREIGN KEY (cust_id) REFERENCES customer(cust_id),

FOREIGN KEY (address_id, cust_id)
REFERENCES address(address_id, cust_id)
);
CREATE TABLE order_details
(order_detail_id INT PRIMARY KEY,
order_id INT NOT NULL,
product_id INT NOT NULL,
quantity INT NOT NULL CHECK (quantity > 0),
unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),

FOREIGN KEY (order_id) REFERENCES
orders(order_id),
FOREIGN KEY (product_id) REFERENCES
product(product_id),
UNIQUE (order_id, product_id));

