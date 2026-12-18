-- ShopSphere E-Commerce Sales & Customer Analytics
-- Window Function Queries
-- Database: Oracle Database

-- #Task 1: Rank Customers by Total Completed Spending
-- Display: customer_id, customer_name, total_spending, customer_rank
-- Requirements: Only completed orders. Calculate total spending per customer. Use RANK(). Highest spending should receive rank 1.
-- CTE
WITH customer_total_spends_CTE AS (
    SELECT c.customer_id, c.customer_name, SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o
    ON o.customer_id = c.customer_id
    JOIN order_items oi
    ON oi.order_id = o.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY c.customer_id, c.customer_name 
)
SELECT customer_id, customer_name, total_spending, RANK() OVER(ORDER BY total_spending DESC) AS customer_rank
FROM customer_total_spends_CTE cusCTE

-- #Task 2: Assign Unique Row Numbers to Customers
-- Display: customer_id, customer_name, total_spending, row_num
-- Requirements: Only completed orders. Use ROW_NUMBER(). Sort customers by total spending descending.
WITH customer_total_spends_CTE AS (
    SELECT c.customer_id, c.customer_name, SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o
    ON o.customer_id = c.customer_id
    JOIN order_items oi
    ON oi.order_id = o.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY c.customer_id, c.customer_name 
)
SELECT customer_id, customer_name, total_spending, ROW_NUMBER() OVER(ORDER BY total_spending DESC) AS row_num
FROM customer_total_spends_CTE cusCTE

-- #Task 3: Rank Products by Completed Sales
-- Display: product_id, product_name, total_sales, sales_rank
-- Requirements: Calculate completed sales for each product. Use RANK(). Sort by highest sales.
WITH Product_Analysis_CTE AS (
    SELECT p.product_id, p.product_name, SUM(oi.quantity * oi.unit_price) AS total_sales
    FROM products p
    JOIN order_items oi
    ON oi.product_id = p.product_id
    JOIN orders o
    ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY p.product_id, p.product_name
)
SELECT product_id, product_name, total_sales, RANK() OVER(ORDER BY total_sales ASC) AS sales_rank
FROM Product_Analysis_CTE paCTE

-- #Task 4: Compare RANK() and DENSE_RANK()
-- Display: product_id, product_name, total_sales, rank_position, dense_rank_position
-- Requirements: Use both RANK() and DENSE_RANK(). Rank products based on completed sales.
WITH Product_Analysis_CTE AS (
    SELECT p.product_id, p.product_name, SUM(oi.quantity * oi.unit_price) AS total_sales
    FROM products p
    JOIN order_items oi
    ON oi.product_id = p.product_id
    JOIN orders o
    ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY p.product_id, p.product_name
)
SELECT product_id, product_name, total_sales, RANK() OVER(ORDER BY total_sales DESC) AS rank_position, DENSE_RANK() OVER(ORDER BY total_sales DESC) AS dense_rank_position
FROM Product_Analysis_CTE paCTE

-- #Task 5: Rank Products Within Each Category
-- Display: category_id, product_id, product_name, price, category_rank
-- Requirements: Use RANK(). Rank products by price within each category. Use PARTITION BY category_id.
SELECT ca.category_id, p.product_id, p.product_name, p.price, RANK() OVER(PARTITION BY p.category_id ORDER BY p.price) AS category_rank
FROM categories ca
JOIN products p
ON p.category_id = ca.category_id

-- #Task 6: Top 3 Products Within Each Category
-- Display: category_id, product_id, product_name, total_sales, category_rank
-- Requirements: Calculate completed sales. Rank products within each category. Display only the top 3 products per category. Use ROW_NUMBER() or DENSE_RANK().
WITH product_analysis_CTE AS (
    SELECT ca.category_id, p.product_id, p.product_name, SUM(oi.quantity * oi.unit_price) AS total_sales
    FROM categories ca
    JOIN products p
    ON p.category_id = ca.category_id
    JOIN order_items oi
    ON oi.product_id = p.product_id
    JOIN orders o
    ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'    
    GROUP BY ca.category_id, p.product_id, p.product_name
),
ranked_product_CTE AS (
    SELECT category_id, product_id, product_name, total_sales, ROW_NUMBER() OVER(PARTITION BY category_id ORDER BY total_sales) AS category_rank
    FROM product_analysis_CTE
)
SELECT category_id, product_id, product_name, total_sales, category_rank
FROM ranked_product_CTE
WHERE category_rank <= 2

-- #Task 7: Top 3 Highest-Spending Customers
-- Display: customer_id, customer_name, total_spending, customer_rank
-- Requirements: Calculate completed spending. Use a window ranking function. Display only the top 3 customers.
WITH customer_analysis_CTE AS (
    SELECT c.customer_id, c.customer_name, SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o
    ON o.customer_id = c.customer_id
    JOIN order_items oi
    ON oi.order_id = o.order_id
    WHERE o.order_status = 'Completed' 
    GROUP BY c.customer_id, c.customer_name
),
ranked_customer_CTE AS (
    SELECT customer_id, customer_name, total_spending, RANK() OVER(ORDER BY total_spending DESC) AS customer_rank
    FROM customer_analysis_CTE
)
SELECT * FROM ranked_customer_CTE
WHERE customer_rank <= 2

-- #Task 8: Highest-Priced Product in Each Category
-- Display: category_id, product_id, product_name, price
-- Requirements: Use ROW_NUMBER(). Rank products by price descending within each category. Display only rank 1.
WITH ranked_product_category_CTE AS (
    SELECT category_id, product_id, product_name, price, RANK() OVER(PARTITION BY category_id ORDER BY price DESC) AS product_rank 
    FROM products
)
SELECT category_id, product_id, product_name, price
FROM ranked_product_category_CTE
WHERE product_rank = 1

-- #Task 9: Second-Highest-Selling Product in Each Category
-- Display: category_id, product_id, product_name, total_sales
-- Requirements: Calculate completed sales. Use DENSE_RANK(). Display products ranked second within each category.
WITH product_category_sales_CTE AS (
    SELECT p.category_id, p.product_id, p.product_name, SUM(oi.quantity * oi.unit_price) AS total_sales
    FROM products p
    JOIN order_items oi
    ON oi.product_id = p.product_id
    JOIN orders o
    ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY p.category_id, p.product_id, p.product_name
),
category_rank_CTE AS (
    SELECT category_id, product_id, product_name, total_sales,
    DENSE_RANK() OVER(PARTITION BY category_id ORDER BY total_sales DESC) AS category_rank
    FROM product_category_sales_CTE
)
SELECT category_id, product_id, product_name, total_sales, category_rank
FROM category_rank_CTE
WHERE category_rank = 2


-- #Task 10: Top 2 Customers in Each City
-- Display: city, customer_id, customer_name, total_spending, city_rank
-- Requirements: Calculate completed spending per customer. Rank customers within each city. Display the top 2 customers per city.
WITH customer_details_CTE AS (
    SELECT c.customer_id, c.customer_name, c.city, SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o
    ON o.customer_id = c.customer_id
    JOIN order_items oi
    ON oi.order_id = o.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY c.customer_id, c.customer_name, c.city
),
customer_rank_by_city_CTE AS (
    SELECT customer_id, customer_name, city, total_spending,
    ROW_NUMBER() OVER(PARTITION BY city ORDER BY total_spending DESC) AS city_rank
    FROM customer_details_CTE
)
SELECT customer_id, customer_name, city, total_spending, city_rank
FROM customer_rank_by_city_CTE
WHERE city_rank <= 2

-- Section C: LAG() and LEAD()
-- For the following tasks, first calculate order-level totals:
-- SUM(oi.quantity * oi.unit_price)
-- Group by order and use orders.order_date for ordering.

-- #Task 11: Compare Each Order with the Previous Order
-- Display: order_id, order_date, order_value, previous_order_value
-- Requirements: Use LAG(). Sort orders by order date.
-- order_id required in ORDER BY because if 2 orders have same date
WITH order_value_compare_CTE AS (
    SELECT o.order_id, o.order_date, SUM(oi.quantity * oi.unit_price) AS order_value
    FROM orders o
    JOIN order_items oi
    ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.order_date
)
SELECT 
order_id, order_date, order_value, LAG(order_value) OVER(ORDER BY order_date, order_id) AS previous_order_value 
FROM order_value_compare_CTE
 

-- #Task 12: Calculate Difference from Previous Order
-- Display: order_id, order_date, order_value, previous_order_value, value_difference
-- Formula: Current order value − Previous order value Use LAG().
-- order_id required in ORDER BY because if 2 orders have same date
WITH order_value_compare_CTE AS (
    SELECT o.order_id, o.order_date, SUM(oi.quantity * oi.unit_price) AS order_value
    FROM orders o
    JOIN order_items oi
    ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.order_date
)
SELECT
order_id, order_date, order_value, LAG(order_value) OVER(ORDER BY order_date, order_id) AS previous_order_value, 
(order_value - LAG(order_value) OVER(ORDER BY order_date, order_id)) AS value_difference
FROM order_value_compare_CTE


-- #Task 13: Compare Each Customers Orders
-- Display: customer_id, order_id, order_date, order_value, previous_order_value
-- Requirements: Use LAG(). Use PARTITION BY customer_id. Compare each customer's orders separately.
WITH compare_customers_orders AS (
    SELECT o.order_id, o.customer_id, o.order_date, SUM(oi.quantity * oi.unit_price) AS order_value
    FROM orders o
    JOIN order_items oi
    ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.order_date, o.customer_id
)
SELECT 
order_id, customer_id, order_date, order_value, LAG(order_value) OVER(PARTITION BY customer_id ORDER BY order_date) AS previous_order_value
FROM compare_customers_orders


-- #Task 14: Find the Next Order Date for Each Customer
-- Display: customer_id, order_id, order_date, next_order_date
-- Requirements: Use LEAD(). Partition by customer. Sort by order date.
SELECT o.order_id, o.customer_id, o.order_date, LEAD(o.order_date) OVER(PARTITION BY o.customer_id ORDER BY o.order_date) AS next_order_date
FROM orders o


-- #Task 15: Calculate Days Between Customer Orders
-- Display: customer_id, order_id, order_date, next_order_date, days_until_next_order
-- Requirements: Use LEAD(). Calculate the difference between the next and current order dates.
SELECT o.order_id, o.customer_id, o.order_date, LEAD(o.order_date) OVER(PARTITION BY o.customer_id ORDER BY o.order_date) AS next_order_date, 
(LEAD(o.order_date) OVER(PARTITION BY o.customer_id ORDER BY o.order_date) - o.order_date) AS days_unitl_next_order
FROM orders o


-- #Section D: Running Totals

-- #Task 16: Running Completed Sales by Order Date
-- Display: order_id, order_date, order_value, running_revenue
-- Requirements: Calculate order-level completed revenue. Use SUM() OVER(). Order by order date.
WITH running_completed_sales_CTE AS (
    SELECT o.order_id, o.order_date, SUM(oi.quantity * oi.unit_price) AS order_value
    FROM orders o
    JOIN order_items oi
    ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY o.order_id, o.order_date
)
SELECT order_id, order_date, order_value, SUM(order_value) OVER(ORDER BY order_date, order_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total
FROM running_completed_sales_CTE


-- #Task 17: Running Quantity Sold
-- Display: order_id, order_date, total_quantity, running_quantity_sold
-- Requirements: Calculate total quantity per order. Use a running window sum.
WITH running_quantity_sold_CTE AS (
    SELECT o.order_id, o.order_date, SUM(oi.quantity) AS total_quantity
    FROM orders o
    JOIN order_items oi
    ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.order_date
)
SELECT order_id, order_date, total_quantity, SUM(total_quantity) OVER(ORDER BY order_date, order_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_quantity_sold
FROM running_quantity_sold_CTE


-- #Task 18: Running Customer Spending
-- Display: customer_id, order_id, order_date, order_value, running_customer_spending
-- Requirements: Calculate order value. Use SUM() OVER(). Partition by customer_id. Order by order date.
WITH running_customer_spending_CTE AS (
    SELECT o.customer_id, o.order_id, o.order_date, SUM(oi.quantity * oi.unit_price) AS order_value
    FROM orders o
    JOIN order_items oi
    ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.order_date, o.customer_id
)
SELECT customer_id, order_id, order_date, order_value, SUM(order_value) OVER(PARTITION BY customer_id ORDER BY order_date, order_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_customer_spending
FROM running_customer_spending_CTE


-- #Task 19: Running Sales by Category
-- Display: category_id, order_date, daily_or_order_sales, running_category_sales
-- Requirements: Calculate completed sales by category and order date. Use SUM() OVER(). Partition by category. Order by date.
WITH running_sales_by_category_CTE AS (
    SELECT p.category_id, o.order_id, o.order_date, SUM(oi.quantity * oi.unit_price) AS daily_or_order_sales
    FROM products p
    JOIN order_items oi
    ON oi.product_id = p.product_id
    JOIN orders o
    ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY p.category_id, o.order_id, o.order_date
)
SELECT category_id, order_id, order_date, daily_or_order_sales, SUM(daily_or_order_sales) OVER(PARTITION BY category_id ORDER BY order_date, order_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_category_sales
FROM running_sales_by_category_CTE


-- Section E: Moving Averages
-- #Task 20: Three-Order Moving Average
-- Display: order_id, order_date, order_value, three_order_moving_average
-- Requirements: Calculate order-level completed revenue. Use AVG() OVER(). Calculate the average of the current order and the previous two orders.
-- Hint: ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
WITH moving_average_CTE AS (
    SELECT o.order_id, o.order_date, SUM(oi.quantity * oi.unit_price) AS order_value
    FROM orders o
    JOIN order_items oi
    ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY o.order_id, o.order_date
)
SELECT order_id, order_date, order_value, ROUND(AVG(order_value) OVER(ORDER BY order_date, order_id ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2) AS three_order_moving_average
FROM moving_average_CTE

-- #Task 21: Customer's Moving Average Spending
-- Display: customer_id, order_id, order_date, order_value, moving_average_spending
-- Requirements: Use AVG() OVER(). Partition by customer. Use the current and previous two orders.
WITH moving_average_customer_spending_CTE AS (
    SELECT o.customer_id, o.order_id, o.order_date, SUM(oi.quantity * oi.unit_price) AS order_value
    FROM orders o
    JOIN order_items oi
    ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.order_date, o.customer_id
)
SELECT customer_id, order_id, order_date, order_value, AVG(order_value) OVER(PARTITION BY customer_id ORDER BY order_date, order_id ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving_average_customer_spending
FROM moving_average_customer_spending_CTE


-- #Task 22: Average Product Sales Within Each Category
-- Display: category_id, product_id, product_name, total_sales, category_average_sales
-- Requirements: Calculate completed sales per product. Use AVG() OVER(). Partition by category.
-- Do not use GROUP BY to calculate the final category average.
WITH average_product_sales_by_category_CTE AS (
    SELECT p.category_id, p.product_id, p.product_name, SUM(oi.quantity * oi.unit_price) AS total_sales
    FROM products p
    JOIN order_items oi
    ON oi.product_id = p.product_id
    JOIN orders o
    ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY p.category_id, p.product_id, p.product_name
)
SELECT category_id, product_id, product_name, total_sales, ROUND(AVG(total_sales) OVER(PARTITION BY category_id),2) AS category_average_sales
FROM average_product_sales_by_category_CTE


-- Section F: Advanced Partition-Based Analysis
-- #Task 23: Product Sales Percentage Within Its Category
-- Display: category_id, product_id, product_name, total_sales, category_total_sales, percentage_of_category_sales
-- Requirements: Calculate completed sales per product. Use SUM() OVER(PARTITION BY ...). Calculate each product's percentage of category sales.
-- Formula: Product sales / Category sales × 100
WITH total_sales_productwise_CTE AS (
    SELECT p.category_id, p.product_id, p.product_name, SUM(oi.quantity * oi.unit_price) AS total_sales
    FROM products p
    JOIN order_items oi
    ON p.product_id = oi.product_id
    JOIN orders o
    ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY p.category_id, p.product_id, p.product_name
),
category_total_sales_CTE AS (
    SELECT category_id, product_id, product_name, total_sales, SUM(total_sales) OVER(PARTITION BY category_id) AS category_total_sales 
    FROM total_sales_productwise_CTE
)
SELECT category_id, product_id, product_name, total_sales, category_total_sales, ROUND((total_sales / category_total_sales) * 100, 2) AS percentage_of_category_sales
FROM category_total_sales_CTE


-- #Task 24: Customer Contribution to Total Revenue
-- Display: customer_id, customer_name, total_spending, overall_revenue, revenue_contribution_percentage
-- Requirements: Calculate completed spending per customer. Use a window function to calculate overall revenue. Calculate each customer's percentage contribution.
WITH customer_total_spending_CTE AS (
    SELECT c.customer_id, c.customer_name, SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o
    ON c.customer_id = o.customer_id
    JOIN order_items oi
    ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY c.customer_id, c.customer_name
),
customer_overall_revenue_CTE AS (
    SELECT customer_id, customer_name, total_spending, SUM(total_spending) OVER() AS overall_revenue
    FROM customer_total_spending_CTE
)
SELECT customer_id, customer_name, total_spending, overall_revenue, ROUND(total_spending / overall_revenue * 100, 2) AS revenue_contribution_percentage
FROM customer_overall_revenue_CTE


-- #Task 25: Comprehensive Customer Analytics Report
-- Create a report displaying: customer_id, customer_name, total_spending, customer_rank, overall_revenue, revenue_contribution_percentage, previous_customer_spending, spending_difference
-- Requirements: Calculate completed spending per customer. Rank customers by spending using RANK(). Calculate overall revenue using a window function. Calculate each customer's revenue contribution. Use LAG() to compare customer spending. Sort by total spending descending.
WITH customer_total_spending AS (    
    SELECT c.customer_id, c.customer_name, SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o
    ON c.customer_id = o.customer_id
    JOIN order_items oi
    ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY c.customer_id, c.customer_name
),
customer_rank_overall_revenue_CTE AS (
    SELECT customer_id, customer_name, total_spending, RANK() OVER(ORDER BY total_spending DESC) AS customer_rank, SUM(total_spending) OVER() AS overall_revenue, ROUND(total_spending / SUM(total_spending) OVER() * 100, 2) AS revenue_contribution_percentage
    FROM customer_total_spending
),
previous_customer_spending_CTE AS (
    SELECT customer_id, customer_name, total_spending, customer_rank, overall_revenue, revenue_contribution_percentage, LAG(total_spending) OVER(ORDER BY total_spending DESC) AS previous_customer_spending
    FROM customer_rank_overall_revenue_CTE
)
SELECT customer_id, customer_name, total_spending, customer_rank, overall_revenue, revenue_contribution_percentage, previous_customer_spending, total_spending - previous_customer_spending AS spending_difference
FROM previous_customer_spending_CTE
