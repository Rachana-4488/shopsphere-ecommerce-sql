#Task 7 : Insert Categories
INSERT INTO categories (category_id, category_name)
VALUES (1, 'Electronics');

INSERT INTO categories (category_id, category_name)
VALUES (2, 'Stationery');

INSERT INTO categories (category_id, category_name)
VALUES (3, 'Fitness');

INSERT INTO categories (category_id, category_name)
VALUES (4, 'Home And Kitchen');

INSERT INTO categories (category_id, category_name)
VALUES (5, 'Beauty');

INSERT INTO categories (category_id, category_name)
VALUES (6, 'Accessories');

#Task 8 : Insert Products 
INSERT INTO products
(product_id, product_name, category_id, price, stock_quantity)
VALUES
(101, 'Wireless Mouse', 1, 799, 45);

INSERT INTO products
(product_id, product_name, category_id, price, stock_quantity)
VALUES
(102, 'Mechanical Keyboard', 1, 2499, 25);

INSERT INTO products
(product_id, product_name, category_id, price, stock_quantity)
VALUES
(103, 'Bluetooth Headphones', 1, 1999, 30);

INSERT INTO products
(product_id, product_name, category_id, price, stock_quantity)
VALUES
(104, 'Notebook', 2, 299, 100);

INSERT INTO products
(product_id, product_name, category_id, price, stock_quantity)
VALUES
(105, 'Premium Pen Set', 2, 499, 80);

INSERT INTO products
(product_id, product_name, category_id, price, stock_quantity)
VALUES
(106, 'Desk Organizer', 2, 699, 50);

INSERT INTO products
(product_id, product_name, category_id, price, stock_quantity)
VALUES
(107, 'Yoga Mat', 3, 999, 40);

INSERT INTO products
(product_id, product_name, category_id, price, stock_quantity)
VALUES
(108, 'Cricket Bat', 3, 3499, 15);

INSERT INTO products
(product_id, product_name, category_id, price, stock_quantity)
VALUES
(109, 'Water Bottle', 3, 599, 60);

INSERT INTO products
(product_id, product_name, category_id, price, stock_quantity)
VALUES
(110, 'Coffee Maker', 4, 4499, 12);

INSERT INTO products
(product_id, product_name, category_id, price, stock_quantity)
VALUES
(111, 'Non-Stick Pan', 4, 1599, 20);

INSERT INTO products
(product_id, product_name, category_id, price, stock_quantity)
VALUES
(112, 'Face Wash', 5, 399, 70);

INSERT INTO products
(product_id, product_name, category_id, price, stock_quantity)
VALUES
(113, 'Hair Dryer', 5, 1799, 18);

INSERT INTO products
(product_id, product_name, category_id, price, stock_quantity)
VALUES
(114, 'Leather Wallet', 6, 1299, 35);

INSERT INTO products
(product_id, product_name, category_id, price, stock_quantity)
VALUES
(115, 'Backpack', 6, 1899, 25);

#Task 9 : Insert Customers
INSERT INTO customers
(customer_id, customer_name, email, city, registration_date)
VALUES
(201, 'Aarav Shah', 'aarav.shah@example.com', 'Ahmedabad',
 DATE '2025-01-15');

INSERT INTO customers
(customer_id, customer_name, email, city, registration_date)
VALUES
(202, 'Diya Patel', 'diya.patel@example.com', 'Gandhinagar',
 DATE '2025-02-20');

INSERT INTO customers
(customer_id, customer_name, email, city, registration_date)
VALUES
(203, 'Rohan Mehta', 'rohan.mehta@example.com', 'Mumbai',
 DATE '2025-03-10');

INSERT INTO customers
(customer_id, customer_name, email, city, registration_date)
VALUES
(204, 'Ananya Desai', 'ananya.desai@example.com', 'Pune',
 DATE '2025-03-25');

INSERT INTO customers
(customer_id, customer_name, email, city, registration_date)
VALUES
(205, 'Kabir Joshi', 'kabir.joshi@example.com', 'Delhi',
 DATE '2025-04-12');

INSERT INTO customers
(customer_id, customer_name, email, city, registration_date)
VALUES
(206, 'Meera Trivedi', 'meera.trivedi@example.com', 'Ahmedabad',
 DATE '2025-05-05');

INSERT INTO customers
(customer_id, customer_name, email, city, registration_date)
VALUES
(207, 'Vivaan Shah', 'vivaan.shah@example.com', 'Bengaluru',
 DATE '2025-05-18');

INSERT INTO customers
(customer_id, customer_name, email, city, registration_date)
VALUES
(208, 'Ishita Patel', 'ishita.patel@example.com', 'Surat',
 DATE '2025-06-01');

INSERT INTO customers
(customer_id, customer_name, email, city, registration_date)
VALUES
(209, 'Arjun Desai', 'arjun.desai@example.com', 'Jaipur',
 DATE '2025-06-15');

INSERT INTO customers
(customer_id, customer_name, email, city, registration_date)
VALUES
(210, 'Sara Mehta', 'sara.mehta@example.com', 'Vadodara',
 DATE '2025-07-02');

INSERT INTO customers
(customer_id, customer_name, email, city, registration_date)
VALUES
(211, 'Nikhil Patel', 'nikhil.patel@example.com', 'Rajkot',
 DATE '2025-07-20');

INSERT INTO customers
(customer_id, customer_name, email, city, registration_date)
VALUES
(212, 'Tara Shah', 'tara.shah@example.com', 'Nashik',
 DATE '2025-08-05');
 
#Task 10 : Insert Orders
INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1001, 201, DATE '2025-08-01', 'Completed', 'UPI');

INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1002, 202, DATE '2025-08-03', 'Completed', 'Credit Card');

INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1003, 203, DATE '2025-08-05', 'Shipped', 'UPI');

INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1004, 201, DATE '2025-08-08', 'Completed', 'Credit Card');

INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1005, 204, DATE '2025-08-10', 'Completed', 'Net Banking');

INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1006, 205, DATE '2025-08-12', 'Cancelled', 'UPI');

INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1007, 206, DATE '2025-08-15', 'Completed', 'Credit Card');

INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1008, 207, DATE '2025-08-18', 'Shipped', 'UPI');

INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1009, 202, DATE '2025-08-20', 'Completed', 'UPI');

INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1010, 208, DATE '2025-08-22', 'Pending', 'Cash on Delivery');

INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1011, 209, DATE '2025-08-25', 'Completed', 'Credit Card');

INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1012, 203, DATE '2025-08-27', 'Completed', 'UPI');

INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1013, 210, DATE '2025-08-29', 'Shipped', 'Net Banking');

INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1014, 206, DATE '2025-09-01', 'Completed', 'UPI');

INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1015, 211, DATE '2025-09-03', 'Completed', 'Credit Card');

INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1016, 212, DATE '2025-09-05', 'Completed', 'UPI');

INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1017, 205, DATE '2025-09-07', 'Completed', 'Cash on Delivery');

INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method)
VALUES
(1018, 204, DATE '2025-09-10', 'Completed', 'Credit Card');

#Task 11 :Insert Order_items
INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(1, 1001, 101, 2, 799);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(2, 1001, 104, 3, 299);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(3, 1002, 102, 1, 2499);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(4, 1002, 105, 2, 499);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(5, 1003, 103, 1, 1999);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(6, 1003, 109, 2, 599);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(7, 1004, 108, 1, 3499);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(8, 1004, 107, 1, 999);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(9, 1005, 110, 1, 4499);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(10, 1005, 111, 1, 1599);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(11, 1006, 114, 1, 1299);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(12, 1007, 113, 1, 1799);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(13, 1007, 112, 2, 399);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(14, 1008, 115, 1, 1899);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(15, 1008, 106, 1, 699);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(16, 1009, 104, 5, 299);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(17, 1009, 105, 1, 499);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(18, 1010, 109, 1, 599);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(19, 1011, 102, 1, 2499);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(20, 1011, 101, 1, 799);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(21, 1012, 108, 1, 3499);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(22, 1012, 109, 2, 599);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(23, 1013, 110, 1, 4499);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(24, 1014, 103, 1, 1999);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(25, 1014, 105, 2, 499);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(26, 1015, 107, 2, 999);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(27, 1015, 109, 1, 599);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(28, 1016, 114, 1, 1299);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(29, 1016, 115, 1, 1899);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(30, 1017, 113, 1, 1799);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(31, 1017, 112, 3, 399);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(32, 1018, 111, 1, 1599);

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(33, 1018, 110, 1, 4499);