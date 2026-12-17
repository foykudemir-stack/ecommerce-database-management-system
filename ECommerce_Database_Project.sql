CREATE DATABASE ecommerce_project;

USE ecommerce_project;

SELECT DATABASE();

CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    country VARCHAR(50),
    city VARCHAR(50),
    registration_date DATE
);

INSERT INTO Customers
(first_name, last_name, email, country, city, registration_date)
VALUES
('Oyku', 'Demir', 'oyku@gmail.com', 'Germany', 'Berlin', '2026-01-10'),
('Melis', 'Yilmaz', 'melis@gmail.com', 'Germany', 'Hamburg', '2026-01-12'),
('John', 'Smith', 'john@gmail.com', 'USA', 'New York', '2026-02-01'),
('Emma', 'Brown', 'emma@gmail.com', 'UK', 'London', '2026-02-05'),
('Kim', 'Lee', 'kim@gmail.com', 'South Korea', 'Seoul', '2026-02-10'),
('Ahmet', 'Kaya', 'ahmet@gmail.com', 'Turkey', 'Istanbul', '2026-02-15'),
('Ayse', 'Demir', 'ayse@gmail.com', 'Turkey', 'Bursa', '2026-02-20'),
('Anna', 'Miller', 'anna@gmail.com', 'Germany', 'Berlin', '2026-03-01');

SELECT * FROM Customers;


CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255)
);



INSERT INTO Categories (category_name, description)
VALUES
('Electronics', 'Electronic devices and accessories'),
('Clothing', 'Fashion and apparel products'),
('Books', 'Books and educational materials'),
('Beauty', 'Beauty and personal care products'),
('Sports', 'Sports equipment and accessories');


SELECT * FROM Categories;


CREATE TABLE Suppliers (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    country VARCHAR(50),
    city VARCHAR(50)
);



INSERT INTO Suppliers
(supplier_name, email, country, city)
VALUES
('TechWorld', 'tech@techworld.com', 'Germany', 'Berlin'),
('Fashion House', 'info@fashionhouse.com', 'Italy', 'Milan'),
('Book Center', 'contact@bookcenter.com', 'UK', 'London'),
('Beauty Store', 'hello@beautystore.com', 'France', 'Paris'),
('Sportify', 'sales@sportify.com', 'USA', 'New York');



SELECT * FROM Suppliers;



CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    supplier_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    description VARCHAR(255),

    CONSTRAINT fk_product_category
        FOREIGN KEY (category_id)
        REFERENCES Categories(category_id),

    CONSTRAINT fk_product_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES Suppliers(supplier_id),

    CONSTRAINT chk_product_price
        CHECK (price > 0),

    CONSTRAINT chk_product_stock
        CHECK (stock >= 0)
);


INSERT INTO Products
(product_name, category_id, supplier_id, price, stock, description)
VALUES
('Laptop', 1, 1, 899.99, 25, 'High performance laptop'),
('Smartphone', 1, 1, 599.99, 40, 'Modern smartphone'),
('T-Shirt', 2, 2, 29.99, 100, 'Cotton t-shirt'),
('Jeans', 2, 2, 59.99, 60, 'Classic blue jeans'),
('Python Programming Book', 3, 3, 39.99, 50, 'Programming guide'),
('Face Cream', 4, 4, 19.99, 80, 'Daily skincare cream'),
('Football', 5, 5, 24.99, 35, 'Professional football'),
('Tennis Racket', 5, 5, 89.99, 20, 'Tennis racket');



SELECT * FROM Products;



CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'Pending',

    CONSTRAINT fk_order_customer
        FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id),

    CONSTRAINT chk_order_status
        CHECK (status IN (
            'Pending',
            'Processing',
            'Shipped',
            'Delivered',
            'Cancelled'
        ))
);



INSERT INTO Orders
(customer_id, order_date, status)
VALUES
(1, '2026-03-01', 'Delivered'),
(2, '2026-03-02', 'Processing'),
(3, '2026-03-03', 'Shipped'),
(4, '2026-03-04', 'Pending'),
(5, '2026-03-05', 'Delivered'),
(6, '2026-03-06', 'Cancelled'),
(7, '2026-03-07', 'Processing'),
(1, '2026-03-08', 'Delivered');



SELECT * FROM Orders;


SELECT
    Orders.order_id,
    Customers.first_name,
    Customers.last_name,
    Orders.order_date,
    Orders.status
FROM Orders
INNER JOIN Customers
    ON Orders.customer_id = Customers.customer_id;





CREATE TABLE Order_Items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_item_order
        FOREIGN KEY (order_id)
        REFERENCES Orders(order_id),

    CONSTRAINT fk_item_product
        FOREIGN KEY (product_id)
        REFERENCES Products(product_id),

    CONSTRAINT chk_item_quantity
        CHECK (quantity > 0),

    CONSTRAINT chk_item_price
        CHECK (unit_price > 0)
);



INSERT INTO Order_Items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 899.99),
(1, 2, 1, 599.99),
(2, 3, 2, 29.99),
(2, 4, 1, 59.99),
(3, 5, 1, 39.99),
(4, 6, 2, 19.99),
(5, 7, 1, 24.99),
(6, 8, 1, 89.99),
(7, 1, 1, 899.99),
(8, 3, 3, 29.99);



CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'Pending',

    CONSTRAINT fk_payment_order
        FOREIGN KEY (order_id)
        REFERENCES Orders(order_id),

    CONSTRAINT chk_payment_amount
        CHECK (amount > 0),

    CONSTRAINT chk_payment_method
        CHECK (payment_method IN (
            'Credit Card',
            'Debit Card',
            'PayPal',
            'Bank Transfer'
        )),

    CONSTRAINT chk_payment_status
        CHECK (payment_status IN (
            'Pending',
            'Completed',
            'Failed',
            'Refunded'
        ))
);




INSERT INTO Payments
(order_id, payment_date, amount, payment_method, payment_status)
VALUES
(1, '2026-03-01', 1499.98, 'Credit Card', 'Completed'),
(2, '2026-03-02', 119.97, 'PayPal', 'Completed'),
(3, '2026-03-03', 39.99, 'Debit Card', 'Completed'),
(4, '2026-03-04', 39.98, 'Credit Card', 'Pending'),
(5, '2026-03-05', 24.99, 'Bank Transfer', 'Completed'),
(6, '2026-03-06', 89.99, 'Credit Card', 'Refunded'),
(7, '2026-03-07', 899.99, 'PayPal', 'Completed'),
(8, '2026-03-08', 89.97, 'Debit Card', 'Completed');



SELECT * FROM Payments;


CREATE TABLE Reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    rating INT NOT NULL,
    comment VARCHAR(255),
    review_date DATE NOT NULL,

    CONSTRAINT fk_review_customer
        FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id),

    CONSTRAINT fk_review_product
        FOREIGN KEY (product_id)
        REFERENCES Products(product_id),

    CONSTRAINT chk_review_rating
        CHECK (rating BETWEEN 1 AND 5),

    CONSTRAINT uq_customer_product
        UNIQUE (customer_id, product_id)
);



INSERT INTO Reviews
(customer_id, product_id, rating, comment, review_date)
VALUES
(1, 1, 5, 'Excellent laptop quality', '2026-03-10'),
(2, 3, 4, 'Comfortable and good quality', '2026-03-11'),
(3, 5, 5, 'Very useful programming book', '2026-03-12'),
(4, 6, 4, 'Good skincare product', '2026-03-13'),
(5, 2, 5, 'Great smartphone', '2026-03-14'),
(6, 7, 4, 'Good football quality', '2026-03-15'),
(7, 8, 5, 'Excellent tennis racket', '2026-03-16'),
(8, 4, 3, 'Nice jeans', '2026-03-17');



SELECT * FROM Reviews;



SELECT
    Customers.first_name,
    Customers.last_name,
    Products.product_name,
    Reviews.rating,
    Reviews.comment
FROM Reviews
INNER JOIN Customers
    ON Reviews.customer_id = Customers.customer_id
INNER JOIN Products
    ON Reviews.product_id = Products.product_id;



SHOW TABLES;



SELECT 'Customers' AS table_name, COUNT(*) AS total_records FROM Customers
UNION ALL
SELECT 'Categories', COUNT(*) FROM Categories
UNION ALL
SELECT 'Suppliers', COUNT(*) FROM Suppliers
UNION ALL
SELECT 'Products', COUNT(*) FROM Products
UNION ALL
SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL
SELECT 'Order_Items', COUNT(*) FROM Order_Items
UNION ALL
SELECT 'Payments', COUNT(*) FROM Payments
UNION ALL
SELECT 'Reviews', COUNT(*) FROM Reviews;




SELECT *
FROM Customers
WHERE country = 'Germany';



SELECT *
FROM Customers
WHERE country = 'Germany'
AND city = 'Berlin';



SELECT *
FROM Customers
WHERE country = 'Germany'
OR country = 'Turkey';



SELECT *
FROM Customers
WHERE first_name LIKE 'A%';



SELECT *
FROM Products
WHERE price BETWEEN 20 AND 100;




SELECT *
FROM Products
ORDER BY price DESC;



SELECT DISTINCT country
FROM Customers;



SELECT COUNT(*) AS total_customers
FROM Customers;



SELECT SUM(stock) AS total_stock
FROM Products;



SELECT AVG(price) AS average_price
FROM Products;




SELECT MIN(price) AS cheapest_price
FROM Products;



SELECT MAX(price) AS most_expensive_price
FROM Products;



SELECT
    country,
    COUNT(*) AS total_customers
FROM Customers
GROUP BY country;




SELECT
    Categories.category_name,
    COUNT(Products.product_id) AS total_products
FROM Products
INNER JOIN Categories
    ON Products.category_id = Categories.category_id
GROUP BY Categories.category_name;




SELECT
    Categories.category_name,
    AVG(Products.price) AS average_price
FROM Products
INNER JOIN Categories
    ON Products.category_id = Categories.category_id
GROUP BY Categories.category_name;




SELECT
    Categories.category_name,
    COUNT(Products.product_id) AS total_products
FROM Products
INNER JOIN Categories
    ON Products.category_id = Categories.category_id
GROUP BY Categories.category_name
HAVING COUNT(Products.product_id) > 1;



SELECT
    Categories.category_name,
    AVG(Products.price) AS average_price
FROM Products
INNER JOIN Categories
    ON Products.category_id = Categories.category_id
GROUP BY Categories.category_name
HAVING AVG(Products.price) > 100;



SELECT
    Customers.customer_id,
    Customers.first_name,
    Customers.last_name,
    Orders.order_id,
    Orders.order_date,
    Orders.status
FROM Customers
INNER JOIN Orders
    ON Customers.customer_id = Orders.customer_id;



SELECT
    Customers.customer_id,
    Customers.first_name,
    Orders.order_id
FROM Customers
LEFT JOIN Orders
    ON Customers.customer_id = Orders.customer_id;



SELECT
    Customers.first_name,
    Orders.order_id,
    Orders.status
FROM Customers
RIGHT JOIN Orders
    ON Customers.customer_id = Orders.customer_id;



SELECT
    Customers.first_name,
    Categories.category_name
FROM Customers
CROSS JOIN Categories;




SELECT
    A.first_name AS customer_1,
    B.first_name AS customer_2,
    A.country
FROM Customers A
INNER JOIN Customers B
    ON A.country = B.country
WHERE A.customer_id < B.customer_id;




SELECT
    Customers.first_name,
    Orders.order_id
FROM Customers
LEFT JOIN Orders
    ON Customers.customer_id = Orders.customer_id

UNION

SELECT
    Customers.first_name,
    Orders.order_id
FROM Customers
RIGHT JOIN Orders
    ON Customers.customer_id = Orders.customer_id;



SELECT *
FROM Products
WHERE price > (
    SELECT AVG(price)
    FROM Products
);



SELECT *
FROM Products
WHERE price = (
    SELECT MAX(price)
    FROM Products
);




SELECT *
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Orders
);




SELECT *
FROM Customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM Orders
);




SELECT
    product_name,
    price,
    CASE
        WHEN price < 30 THEN 'Budget'
        WHEN price BETWEEN 30 AND 100 THEN 'Standard'
        ELSE 'Premium'
    END AS price_category
FROM Products;




SELECT
    order_id,
    status,
    CASE
        WHEN status = 'Delivered' THEN 'Completed Order'
        WHEN status = 'Pending' THEN 'Waiting'
        WHEN status = 'Processing' THEN 'Being Prepared'
        WHEN status = 'Shipped' THEN 'On The Way'
        WHEN status = 'Cancelled' THEN 'Cancelled Order'
        ELSE 'Unknown'
    END AS order_description
FROM Orders;




UPDATE Products
SET price = 949.99
WHERE product_id = 1;


SELECT *
FROM Products
WHERE product_id = 1;



UPDATE Products
SET
    price = 649.99,
    stock = 50
WHERE product_id = 2;



UPDATE Orders
SET status = 'Delivered'
WHERE order_id = 4;



INSERT INTO Customers
(first_name, last_name, email, country, city, registration_date)
VALUES
('Test', 'Customer', 'test@example.com',
 'Germany', 'Berlin', '2026-03-20');



SELECT *
FROM Customers
WHERE email = 'test@example.com';



DELETE FROM Customers
WHERE email = 'test@example.com';



SELECT *
FROM Customers
WHERE email = 'test@example.com';



SELECT *
FROM Customers C
WHERE EXISTS (
    SELECT 1
    FROM Orders O
    WHERE O.customer_id = C.customer_id
);




SELECT *
FROM Customers C
WHERE NOT EXISTS (
    SELECT 1
    FROM Orders O
    WHERE O.customer_id = C.customer_id
);




CREATE VIEW Customer_Orders AS
SELECT
    C.customer_id,
    C.first_name,
    C.last_name,
    O.order_id,
    O.order_date,
    O.status
FROM Customers C
INNER JOIN Orders O
    ON C.customer_id = O.customer_id;



SELECT * FROM Customer_Orders;



CREATE VIEW Product_Details AS
SELECT
    P.product_id,
    P.product_name,
    C.category_name,
    S.supplier_name,
    P.price,
    P.stock
FROM Products P
INNER JOIN Categories C
    ON P.category_id = C.category_id
INNER JOIN Suppliers S
    ON P.supplier_id = S.supplier_id;


SELECT * FROM Product_Details;




CREATE INDEX idx_customer_email
ON Customers(email);



CREATE INDEX idx_product_name
ON Products(product_name);


SHOW INDEX FROM Products;




DELIMITER //

CREATE PROCEDURE GetCustomerById(
    IN p_customer_id INT
)
BEGIN
    SELECT *
    FROM Customers
    WHERE customer_id = p_customer_id;
END //

DELIMITER ;




CALL GetCustomerById(1);

SHOW PROCEDURE STATUS
WHERE Db = 'ecommerce_project';


