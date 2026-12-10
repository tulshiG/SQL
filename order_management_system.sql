CREATE DATABASE online_shopping;

CREATE TABLE category (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(70) NOT NULL,
    product_description VARCHAR(100),
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    category_id INT NOT NULL,

    FOREIGN KEY (category_id)
    REFERENCES category(category_id)
);

CREATE TABLE customer (
    cust_id INT PRIMARY KEY,
    cust_name VARCHAR(70) NOT NULL,
    age INT NOT NULL CHECK (age >= 18),
    country VARCHAR(50),
    phone VARCHAR(15) UNIQUE
);
CREATE TABLE address (
    address_id INT PRIMARY KEY,
    address_line1 VARCHAR(90) NOT NULL,
    address_line2 VARCHAR(90),
    cust_id INT NOT NULL,
    city VARCHAR(50) NOT NULL,
    state_ VARCHAR(50) NOT NULL,
    postal_code VARCHAR(10) NOT NULL,
    country VARCHAR(50) NOT NULL,

    FOREIGN KEY (cust_id)
    REFERENCES customer(cust_id),

    UNIQUE (cust_id, address_id)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    cust_id INT NOT NULL,
    address_id INT NOT NULL,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    total_amount DECIMAL(10,2) NOT NULL
    CHECK (total_amount >= 0),

    FOREIGN KEY (cust_id)
    REFERENCES customer(cust_id),
    FOREIGN KEY (cust_id, address_id)
    REFERENCES address(cust_id, address_id)
);

CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL
    CHECK (unit_price >= 0),

    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES product(product_id),

    UNIQUE (order_id, product_id)
);

INSERT INTO category VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Footwear'),
(4, 'Books'),
(5, 'Home Appliances'),
(6, 'Furniture'),
(7, 'Sports'),
(8, 'Beauty'),
(9, 'Groceries'),
(10, 'Accessories');

INSERT INTO product
(product_id, product_name, product_description, price, category_id)
VALUES
(1, 'Laptop', 'HP Laptop 15 inch', 55000, 1),
(2, 'Smartphone', 'Samsung Galaxy Smartphone', 25000, 1),
(3, 'Headphones', 'Wireless Bluetooth Headphones', 2000, 1),
(4, 'T-Shirt', 'Cotton Mens T-Shirt', 800, 2),
(5, 'Jeans', 'Regular Fit Blue Jeans', 1500, 2),
(6, 'Running Shoes', 'Sports Running Shoes', 3000, 3),
(7, 'Python Book', 'Python Programming Guide', 600, 4),
(8, 'Mixer Grinder', '750W Mixer Grinder', 3500, 5),
(9, 'Office Chair', 'Ergonomic Office Chair', 7000, 6),
(10, 'Football', 'Standard Size Football', 900, 7);

INSERT INTO customer
(cust_id, cust_name, age, country, phone)
VALUES
(1, 'Rahul Sharma', 25, 'India', '9876543210'),
(2, 'Priya Patel', 23, 'India', '9876543211'),
(3, 'Amit Shah', 28, 'India', '9876543212'),
(4, 'Neha Joshi', 24, 'India', '9876543213'),
(5, 'Karan Mehta', 30, 'India', '9876543214'),
(6, 'Riya Desai', 22, 'India', '9876543215'),
(7, 'Vishal Patel', 27, 'India', '9876543216'),
(8, 'Anjali Shah', 26, 'India', '9876543217'),
(9, 'Dhruv Modi', 29, 'India', '9876543218'),
(10, 'Pooja Trivedi', 25, 'India', '9876543219');

INSERT INTO address
(address_id, address_line1, address_line2,
 cust_id, city, state_, postal_code, country)
VALUES
(1, 'Satellite', 'Home', 1, 'Ahmedabad', 'Gujarat', '380015', 'India'),
(2, 'SG Highway', 'Office', 1, 'Ahmedabad', 'Gujarat', '380054', 'India'),
(3, 'Navrangpura', 'Other', 1, 'Ahmedabad', 'Gujarat', '380009', 'India'),
(4, 'Maninagar', 'Home', 2, 'Ahmedabad', 'Gujarat', '380008', 'India'),
(5, 'Prahlad Nagar', 'Office', 2, 'Ahmedabad', 'Gujarat', '380015', 'India'),
(6, 'Bopal', 'Home', 3, 'Ahmedabad', 'Gujarat', '380058', 'India'),
(7, 'Vastrapur', 'Home', 4, 'Ahmedabad', 'Gujarat', '380015', 'India'),
(8, 'Chandkheda', 'Home', 5, 'Ahmedabad', 'Gujarat', '382424', 'India'),
(9, 'Thaltej', 'Home', 6, 'Ahmedabad', 'Gujarat', '380059', 'India'),
(10, 'Gota', 'Home', 7, 'Ahmedabad', 'Gujarat', '382481', 'India');

INSERT INTO orders
(order_id, cust_id, address_id, order_date, status, total_amount)
VALUES
(101, 1, 1, '2026-12-01', 'Delivered', 0),
(102, 1, 2, '2026-12-02', 'Pending', 0),
(103, 2, 4, '2026-12-03', 'Shipped', 0),
(104, 2, 5, '2026-12-04', 'Delivered', 0),
(105, 3, 6, '2026-12-05', 'Pending', 0),
(106, 4, 7, '2026-12-06', 'Shipped', 0),
(107, 5, 8, '2026-12-07', 'Delivered', 0),
(108, 6, 9, '2026-12-08', 'Pending', 0),
(109, 7, 10, '2026-12-09', 'Shipped', 0),
(110, 1, 3, '2026-12-10', 'Pending', 0);



INSERT INTO order_details
(order_detail_id, order_id, product_id, quantity, unit_price)

SELECT
    v.order_detail_id,
    v.order_id,
    p.product_id,
    v.quantity,
    p.price

FROM (
    VALUES
    (1, 101, 1, 2),
    (2, 102, 2, 1),
    (3, 103, 3, 2),
    (4, 104, 4, 1),
    (5, 105, 5, 3),
    (6, 106, 6, 1),
    (7, 107, 7, 4),
    (8, 108, 8, 2),
    (9, 109, 9, 1),
    (10, 110, 10, 1)

) AS v(order_detail_id, order_id, product_id, quantity)

INNER JOIN product p
ON v.product_id = p.product_id;



UPDATE orders o
SET total_amount = (
    SELECT SUM(od.quantity * od.unit_price)
    FROM order_details od
    WHERE od.order_id = o.order_id
);


SELECT
    order_id,
    cust_id,
    total_amount
FROM orders
ORDER BY order_id;




SELECT
    o.order_id,
    c.cust_name,
    p.product_name,
    od.quantity,
    od.unit_price,
    (od.quantity * od.unit_price) AS subtotal,
    o.total_amount,
    o.status

FROM orders o

INNER JOIN customer c
ON o.cust_id = c.cust_id

INNER JOIN order_details od
ON o.order_id = od.order_id

INNER JOIN product p
ON od.product_id = p.product_id

ORDER BY o.order_id;




SELECT
    o.order_id,
    c.cust_name,
    a.address_line1,
    a.city,
    a.state_,
    a.postal_code,
    a.country

FROM orders o

INNER JOIN customer c
ON o.cust_id = c.cust_id

INNER JOIN address a
ON o.cust_id = a.cust_id
AND o.address_id = a.address_id

ORDER BY o.order_id;

select* from order_details;
