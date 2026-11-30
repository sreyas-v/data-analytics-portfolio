-- 1. Create customers table

CREATE TABLE customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    province VARCHAR(50) NOT NULL,
    customer_segment VARCHAR(50) NOT NULL,
    customer_since DATE NOT NULL
);

-- 2. Create products table

CREATE TABLE products (
    product_id VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    subcategory VARCHAR(50) NOT NULL,
    list_price NUMERIC(12,2) NOT NULL CHECK (list_price > 0),
    standard_cost NUMERIC(12,2) NOT NULL CHECK (standard_cost > 0)
);



-- 3. Create orders table

CREATE TABLE orders (
    order_id VARCHAR(20) PRIMARY KEY,
    order_date DATE NOT NULL,
    ship_date DATE,
    customer_id VARCHAR(20) NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    sales_channel VARCHAR(30) NOT NULL,
    sales_rep VARCHAR(100),

    CONSTRAINT fk_orders_customers
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    CONSTRAINT chk_shipping_date
        CHECK (ship_date IS NULL OR ship_date >= order_date)
);

-- 4. Create order_details table

CREATE TABLE order_details (
    order_line_id VARCHAR(20) PRIMARY KEY,
    order_id VARCHAR(20) NOT NULL,
    product_id VARCHAR(20) NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price > 0),
    unit_cost NUMERIC(12,2) NOT NULL CHECK (unit_cost > 0),
    discount_pct NUMERIC(5,4) NOT NULL
        CHECK (discount_pct >= 0 AND discount_pct <= 1),

    CONSTRAINT fk_details_orders
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    CONSTRAINT fk_details_products
        FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);