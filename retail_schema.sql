-- =====================================================================
-- Retail Database Schema
-- Portable ANSI SQL — tested on SQLite; compatible with MySQL/PostgreSQL
-- with minor type adjustments (e.g., INTEGER PRIMARY KEY AUTOINCREMENT
-- -> SERIAL PRIMARY KEY in PostgreSQL).
-- =====================================================================

CREATE TABLE customers (
    customer_id   INTEGER PRIMARY KEY,
    first_name    VARCHAR(50) NOT NULL,
    last_name     VARCHAR(50) NOT NULL,
    email         VARCHAR(100),
    city          VARCHAR(50),
    signup_date   DATE
);

CREATE TABLE categories (
    category_id   INTEGER PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL
);

CREATE TABLE products (
    product_id    INTEGER PRIMARY KEY,
    product_name  VARCHAR(100) NOT NULL,
    category_id   INTEGER NOT NULL,
    unit_price    DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id      INTEGER PRIMARY KEY,
    customer_id   INTEGER NOT NULL,
    order_date    DATE NOT NULL,
    status        VARCHAR(20) NOT NULL,  -- Completed, Shipped, Cancelled, Returned
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id      INTEGER NOT NULL,
    product_id    INTEGER NOT NULL,
    quantity      INTEGER NOT NULL,
    unit_price    DECIMAL(10,2) NOT NULL,  -- price at time of sale
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Entity relationships:
-- customers (1) ---- (many) orders
-- orders    (1) ---- (many) order_items
-- products  (1) ---- (many) order_items
-- categories(1) ---- (many) products

-- Sample data is seeded via the accompanying retail_database.db file
-- (80 customers, 7 categories, 35 products, 600 orders, ~1,450 order line items).
