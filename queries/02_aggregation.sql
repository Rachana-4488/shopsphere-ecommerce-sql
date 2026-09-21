-- ShopSphere E-Commerce Sales & Customer Analytics
-- Advanced Aggregation Queries
-- Database: Oracle Database

-- Task 1: Orders by Customer
-- Display: customer_id, total_orders
-- Count the total orders placed by each customer. Requirement: Use GROUP BY.
SELECT c.customer_id, COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
ON o.customer_id = c.customer_id
GROUP BY c.customer_id

-- Task 2: Products by Category
-- Display: category_id, total_products
-- Find the number of products in each category.
SELECT ca.category_id, COUNT(p.product_id) AS total_products
FROM categories ca
LEFT JOIN products p
ON p.category_id = ca.category_id
GROUP BY ca.category_id

-- Task 3: Customers by City
-- Display: city, total_customers
-- Find how many customers belong to each city.
SELECT city, COUNT(customer_id) AS total_customers
FROM customers
GROUP BY city

-- Task 4: Orders by Status
-- Display: order_status, total_orders
-- Count orders for each order status.
SELECT order_status, COUNT(order_id) AS total_orders
FROM orders
GROUP BY order_status

-- Task 5: Average Product Price by Category
-- Display: category_id, average_price
-- Calculate the average product price in each category. Use ROUND() to display two decimal places.
SELECT category_id, ROUND(AVG(price), 2) AS average_price
FROM products
GROUP BY category_id

-- Task 6: Product Price Statistics
-- Display: Minimum product price, Maximum product price, Average product price, Total product price
-- Use: MIN(), MAX(), AVG(), SUM()
SELECT MIN(price) AS Minimum_product_price, MAX(price) AS Maximum_product_price, AVG(price) AS Average_product_price, SUM(price) AS Total_product_price
FROM products

-- Task 7: Completed Sales by Category
-- Display: category_name, total_quantity_sold, total_sales
-- Calculate completed sales for each category. Tables: categories, products, order_items, orders
SELECT ca.category_name, SUM(oi.quantity) AS total_quantity_sold, SUM(oi.quantity * oi.unit_price) AS total_sales
FROM categories ca
JOIN products p
ON p.category_id = ca.category_id
JOIN order_items oi
ON oi.product_id = p.product_id
JOIN orders o
ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY ca.category_name

-- Task 8: Completed Sales by City
-- Display: Customer city, Total completed orders, Total completed spending
-- Use GROUP BY city.
SELECT c.city, COUNT(DISTINCT o.order_id) AS total_completed_orders, SUM(oi.quantity * oi.unit_price) AS total_completed_spending
FROM customers c
JOIN orders o
ON o.customer_id = c.customer_id
JOIN order_items oi
ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY c.city

-- Task 9: Product Sales Statistics
-- Display: product_id, product_name, Minimum selling price, Maximum selling price, Average selling price, Total quantity sold
-- Only include completed orders.
SELECT p.product_id, p.product_name, MIN(oi.unit_price) AS Minimum_selling_price, MAX(oi.unit_price) AS Maximum_selling_price, 
AVG(oi.unit_price) AS Average_selling_price, SUM(oi.quantity) AS total_quantity_sold
FROM products p
JOIN order_items oi
ON oi.product_id = p.product_id
JOIN orders o
ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC

-- Task 10: Customer Order Statistics
-- Display: customer_id, customer_name, Total orders, Total quantity purchased, Total spending
-- Only include completed orders.
SELECT c.customer_id, c.customer_name, COUNT(DISTINCT o.order_id) AS total_orders, SUM(oi.quantity) AS total_quantity_purchased, SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers c
JOIN orders o
ON o.customer_id = c.customer_id
JOIN order_items oi
ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC

-- Task 11: Customers with More Than One Order Use HAVING.
-- Find customers who have placed at least two orders.
-- Display: customer_id, customer_name, total_orders
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING total_orders > 1

-- Task 12: Categories with Sales Above ₹5,000
-- Find categories whose completed sales exceed ₹5,000.
-- Display: category_name, total_sales
SELECT ca.category_name, SUM(oi.quantity * oi.unit_price) AS total_sales
FROM categories ca
JOIN products p
ON p.category_id = ca.category_id
JOIN order_items oi
ON oi.product_id = p.product_id
JOIN orders o
ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY ca.category_name
HAVING total_sales > 5000

-- #Task 13: Products with Quantity Sold Above 5 Find products where the total completed quantity sold is greater than 5.
-- Display: product_id, product_name, total_quantity_sold
SELECT p.product_id, p.product_name, SUM(oi.quantity) AS total_quantity_sold
FROM products p
JOIN order_items oi
ON oi.product_id = p.product_id
JOIN orders o
ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY p.product_id, p.product_name
HAVING total_quantity_sold > 5

-- #Task 14: Cities with More Than Two Customers Find cities having more than two registered customers.
-- Display: city, total_customers
SELECT city, COUNT(customer_id) AS total_customers
FROM customers
GROUP BY city
HAVING total_customers >= 2

-- #Task 15: Customers Spending Above ₹3,000 Find customers whose completed spending exceeds ₹3,000.
-- Display: customer_id, customer_name, total_spending
SELECT c.customer_id, c.customer_name, SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers c
JOIN orders o
ON o.customer_id = c.customer_id
JOIN order_items oi
ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY c.customer_id, c.customer_name
HAVING total_spending > 3000

-- #Task 16: Average Order Value Calculate: Total completed revenue, Total completed orders, Average completed order value
-- Important: Count distinct orders because each order can contain multiple order items.
SELECT SUM(oi.quantity * oi.unit_price) AS total_completed_revenue, COUNT(DISTINCT oi.order_id) AS total_completed_orders,
ROUND(SUM(oi.quantity * oi.unit_price) / COUNT(DISTINCT oi.order_id),2) AS average_completed_order_value
FROM order_items oi
JOIN orders o
ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'

-- #Task 17: Highest-Value Customer Find the customer with the highest total completed spending.
-- Display: customer_id, customer_name, total_spending
-- Requirement: Use aggregation and sorting or a subquery.
SELECT c.customer_id, c.customer_name, SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers c
JOIN orders o
ON o.customer_id = c.customer_id
JOIN order_items oi
ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC
FETCH FIRST 1 ROW ONLY

-- #Task 18: Best-Selling Product Find the product with the highest completed sales value.
-- Display: product_id, product_name, total_quantity_sold, total_sales
SELECT p.product_id, p.product_name, SUM(oi.quantity) AS total_quantity_sold, SUM(oi.quantity * oi.unit_price) AS total_sales
FROM products p
JOIN order_items oi
ON oi.product_id = p.product_id
JOIN orders o
ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY p.product_id, p.product_name
ORDER BY total_sales DESC
FETCH FIRST 1 ROW ONLY

-- #Task 19: Best-Performing Category Find the category with the highest completed sales.
-- Display: category_id, category_name, total_sales
SELECT ca.category_id, ca.category_name, SUM(oi.quantity * oi.unit_price) AS total_sales
FROM categories ca
LEFT JOIN products p
ON p.category_id = ca.category_id
JOIN order_items oi
ON oi.product_id = p.product_id
JOIN orders o
ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY ca.category_id, ca.category_name
ORDER BY total_sales DESC
FETCH FIRST 1 ROW ONLY

-- #Task 20: Customers Above Average Spending Find customers whose completed spending is greater than the average completed spending across customers.
-- Display: customer_id, customer_name, total_spending
-- Requirement: Use aggregation. Use a subquery to calculate the average customer spending. Do not use window functions for this task.
-- METHOD 1 :
SELECT c.customer_id, c.customer_name, SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers c
JOIN orders o
ON o.customer_id = c.customer_id
JOIN order_items oi
ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY c.customer_id, c.customer_name
HAVING SUM(oi.quantity * oi.unit_price) > (
    SELECT AVG(customer_spending) 
    FROM (
        SELECT c1.customer_id, SUM(oi1.quantity * oi1.unit_price) AS customer_spending
        FROM customers c1
        JOIN orders o1
        ON o1.customer_id = c1.customer_id
        JOIN order_items oi1
        ON oi1.order_id = o1.order_id
        WHERE o1.order_status = 'Completed'
        GROUP BY c1.customer_id
    )
)
ORDER BY total_spending DESC

-- METHOD 2 : Using CTE
WITH customer_spending AS (
    SELECT c.customer_id, c.customer_name, SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o
    ON o.customer_id = c.customer_id
    JOIN order_items oi
    ON oi.order_id = o.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY c.customer_id, c.customer_name
),
average_spending AS (
    SELECT AVG(total_spending) AS avg_spending FROM customer_spending
)
SELECT cs.customer_id, cs.customer_name, cs.total_spending
FROM customer_spending cs
CROSS JOIN average_spending av
WHERE cs.total_spending > av.avg_spending
ORDER BY total_spending DESC