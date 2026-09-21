#Task 13 : Validate entered data
SELECT COUNT(*) FROM categories;

SELECT COUNT(*) FROM products;

SELECT COUNT(*) FROM customers;

SELECT COUNT(*) FROM orders;

SELECT COUNT(*) FROM order_items;

Test complete relations between tables
SELECT c.customer_name,
       o.order_id,
       o.order_date,
       p.product_name,
       oi.quantity,
       oi.unit_price
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
ORDER BY o.order_id;


SELECT * FROM customers
SELECT * FROM orders WHERE customer_id = 201
SELECT * FROM products
SELECT * FROM categories
SELECT * FROM order_items where product_id IN (101, 102, 103)