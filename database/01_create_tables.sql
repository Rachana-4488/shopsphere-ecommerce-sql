-- ShopSphere E-Commerce Sales & Customer Analytics
-- Database Table Creation Script
-- Database: Oracle Database

IN ORACLE INT = NUMBER and VARCHAR = VARCHAR2
#Task 1 : Create CATEGORIES : category_id       NUMBER        PRIMARY KEY, category_name     VARCHAR2(50)  NOT NULL
CREATE TABLE CATEGORIES (
    category_id NUMBER PRIMARY KEY,
    category_name VARCHAR2(50) NOT NULL
)

#Task 2 — Create PRODUCTS : product_id NUMBER, product_name VARCHAR2(100), category_id NUMBER, price NUMBER(10,2), stock_quantity NUMBER
CREATE TABLE PRODUCTS (
    product_id NUMBER PRIMARY KEY,
    product_name VARCHAR2(100) NOT NULL,
    category_id NUMBER NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity NUMBER,
    
    FOREIGN KEY (category_id) REFERENCES CATEGORIES(category_id)
)

#Task 3 — Create CUSTOMERS : customer_id NUMBER, customer_name VARCHAR2(100), email VARCHAR2(150), city VARCHAR2(50), registration_date    DATE
CREATE TABLE CUSTOMERS (
    customer_id NUMBER PRIMARY KEY,
    customer_name VARCHAR2(100) NOT NULL,
    email VARCHAR2(150),
    city VARCHAR2(50),
    registration_date DATE DEFAULT (CURRENT_DATE)
)

#Task 4 — Create ORDERS : order_id NUMBER, customer_id       NUMBER, order_date        DATE, order_status      VARCHAR2(30), payment_method    VARCHAR2(30)
CREATE TABLE ORDERS (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE DEFAULT (CURRENT_DATE) NOT NULL,
    order_status VARCHAR(30),
    payment_method VARCHAR(30),
    
    FOREIGN KEY (customer_id) REFERENCES CUSTOMERS(customer_id)
)

#Task 5 — Create ORDER_ITEMS : order_item_id NUMBER, order_id NUMBER, product_id NUMBER, quantity NUMBER, unit_price       NUMBER(10,2)
CREATE TABLE ORDER_ITEMS (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    
    FOREIGN KEY (order_id) REFERENCES ORDERS(order_id),
    FOREIGN KEY (product_id) REFERENCES PRODUCTS(product_id)
)