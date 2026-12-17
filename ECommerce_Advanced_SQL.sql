


CREATE PROCEDURE ecommerce_project.GetCustomerById(
    IN p_customer_id INT
)
SELECT *
FROM ecommerce_project.Customers
WHERE customer_id = p_customer_id;


SHOW PROCEDURE STATUS
WHERE Db = 'ecommerce_project';


CALL ecommerce_project.GetCustomerById(1);



CREATE PROCEDURE ecommerce_project.GetProductsByCategory(
    IN p_category_id INT
)
SELECT *
FROM ecommerce_project.Products
WHERE category_id = p_category_id;



CALL ecommerce_project.GetProductsByCategory(1);





CREATE TABLE ecommerce_project.Price_History (
    history_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (product_id)
        REFERENCES ecommerce_project.Products(product_id)
);




CREATE TRIGGER ecommerce_project.after_product_price_update
AFTER UPDATE ON ecommerce_project.Products
FOR EACH ROW
BEGIN
    IF OLD.price <> NEW.price THEN
        INSERT INTO ecommerce_project.Price_History
        (product_id, old_price, new_price)
        VALUES
        (OLD.product_id, OLD.price, NEW.price);
    END IF;
END;




UPDATE ecommerce_project.Products
SET price = 679.99
WHERE product_id = 2;




SELECT * 
FROM ecommerce_project.Price_History;



SHOW TRIGGERS FROM ecommerce_project;



START TRANSACTION;
UPDATE ecommerce_project.Products
SET stock = stock - 1
WHERE product_id = 1;
SELECT product_id, product_name, stock
FROM ecommerce_project.Products
WHERE product_id = 1;
ROLLBACK;
SELECT product_id, product_name, stock
FROM ecommerce_project.Products
WHERE product_id = 1;


START TRANSACTION;


UPDATE ecommerce_project.Products
SET stock = stock + 5
WHERE product_id = 1;


SELECT product_id, product_name, stock
FROM ecommerce_project.Products
WHERE product_id = 1;


COMMIT;

SELECT product_id, product_name, stock
FROM ecommerce_project.Products
WHERE product_id = 1;




SELECT 'Customers' AS table_name, COUNT(*) AS total_records
FROM ecommerce_project.Customers

UNION ALL

SELECT 'Categories', COUNT(*)
FROM ecommerce_project.Categories

UNION ALL

SELECT 'Suppliers', COUNT(*)
FROM ecommerce_project.Suppliers

UNION ALL

SELECT 'Products', COUNT(*)
FROM ecommerce_project.Products

UNION ALL

SELECT 'Orders', COUNT(*)
FROM ecommerce_project.Orders

UNION ALL

SELECT 'Order_Items', COUNT(*)
FROM ecommerce_project.Order_Items

UNION ALL

SELECT 'Payments', COUNT(*)
FROM ecommerce_project.Payments

UNION ALL

SELECT 'Reviews', COUNT(*)
FROM ecommerce_project.Reviews;



SELECT
    Orders.order_id,
    Customers.first_name,
    Customers.last_name,
    Orders.order_date,
    Orders.status
FROM ecommerce_project.Orders
INNER JOIN ecommerce_project.Customers
ON Orders.customer_id = Customers.customer_id;




SELECT
    Products.product_name,
    Categories.category_name,
    Products.price,
    Products.stock
FROM ecommerce_project.Products
INNER JOIN ecommerce_project.Categories
ON Products.category_id = Categories.category_id;




SELECT
    Orders.order_id,
    Customers.first_name,
    SUM(Order_Items.quantity * Order_Items.unit_price) AS total_amount
FROM ecommerce_project.Orders
INNER JOIN ecommerce_project.Customers
ON Orders.customer_id = Customers.customer_id
INNER JOIN ecommerce_project.Order_Items
ON Orders.order_id = Order_Items.order_id
GROUP BY Orders.order_id, Customers.first_name;



SHOW DATABASES;