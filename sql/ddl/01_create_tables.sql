-- ============================================================
-- E-COMMERCE SALES ANALYSIS
-- Author: Chintan D S
-- Description: Database schema for E-Commerce Sales Analysis
-- ============================================================

-- Drop tables if exist
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

-- ============================================================
-- CATEGORIES TABLE
-- ============================================================
CREATE TABLE categories (
    category_id     SERIAL          PRIMARY KEY,
    category_name   VARCHAR(50)     NOT NULL UNIQUE,
    description     TEXT,
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- PRODUCTS TABLE
-- ============================================================
CREATE TABLE products (
    product_id      SERIAL          PRIMARY KEY,
    product_name    VARCHAR(150)    NOT NULL,
    category_id     INT             REFERENCES categories(category_id),
    brand           VARCHAR(50),
    cost_price      NUMERIC(10,2)   NOT NULL,
    selling_price   NUMERIC(10,2)   NOT NULL,
    stock_qty       INT             DEFAULT 0,
    rating          NUMERIC(3,1),
    is_active       BOOLEAN         DEFAULT TRUE,
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- CUSTOMERS TABLE
-- ============================================================
CREATE TABLE customers (
    customer_id     SERIAL          PRIMARY KEY,
    full_name       VARCHAR(100)    NOT NULL,
    email           VARCHAR(100)    UNIQUE,
    phone           VARCHAR(20),
    city            VARCHAR(50),
    state           VARCHAR(50),
    country         VARCHAR(50)     DEFAULT 'India',
    gender          CHAR(1),
    age             INT,
    registration_date DATE          DEFAULT CURRENT_DATE,
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- ORDERS TABLE
-- ============================================================
CREATE TABLE orders (
    order_id        SERIAL          PRIMARY KEY,
    customer_id     INT             REFERENCES customers(customer_id),
    order_date      DATE            NOT NULL,
    delivery_date   DATE,
    status          VARCHAR(20)     DEFAULT 'Delivered',  -- Delivered, Returned, Cancelled
    payment_method  VARCHAR(30),
    shipping_city   VARCHAR(50),
    shipping_state  VARCHAR(50),
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- ORDER ITEMS TABLE
-- ============================================================
CREATE TABLE order_items (
    item_id         SERIAL          PRIMARY KEY,
    order_id        INT             REFERENCES orders(order_id),
    product_id      INT             REFERENCES products(product_id),
    quantity        INT             NOT NULL DEFAULT 1,
    unit_price      NUMERIC(10,2)   NOT NULL,
    discount_pct    NUMERIC(5,2)    DEFAULT 0,
    discount_amount NUMERIC(10,2)   DEFAULT 0,
    total_amount    NUMERIC(10,2)   NOT NULL,
    profit_amount   NUMERIC(10,2)   NOT NULL,
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP
);
