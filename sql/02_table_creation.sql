USE olist_ecommerce;

-- 1. Customers
CREATE TABLE customers (
    customer_id VARCHAR(32) PRIMARY KEY,
    customer_unique_id VARCHAR(32),
    customer_zip_code_prefix INT,
    customer_city VARCHAR(100),
    customer_state CHAR(2)
);

-- 2. Geolocation
CREATE TABLE geolocation (
    geolocation_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    geolocation_zip_code_prefix INT,
    geolocation_lat DECIMAL(10,7),
    geolocation_lng DECIMAL(10,7),
    geolocation_city VARCHAR(100),
    geolocation_state CHAR(2),
    invalid_coordinate_flag TINYINT(1),
    state_conflict_flag TINYINT(1),
    likely_state_error_flag TINYINT(1)
);

-- 3. Geolocation by ZIP code
CREATE TABLE geolocation_zip (
    geolocation_zip_code_prefix INT PRIMARY KEY,
    geolocation_lat DECIMAL(10,7),
    geolocation_lng DECIMAL(10,7),
    geolocation_city VARCHAR(100),
    geolocation_state CHAR(2),
    invalid_coordinate_flag TINYINT(1),
    state_conflict_flag TINYINT(1),
    likely_state_error_flag TINYINT(1)
);

-- 4. Orders
CREATE TABLE orders (
    order_id VARCHAR(32) PRIMARY KEY,
    customer_id VARCHAR(32),
    order_status VARCHAR(20),
    order_purchase_timestamp DATETIME(6),
    order_approved_at DATETIME(6),
    order_delivered_carrier_date DATETIME(6),
    order_delivered_customer_date DATETIME(6),
    order_estimated_delivery_date DATETIME(6),
    delivered_missing_timestamp_flag TINYINT(1),
    carrier_before_approval_flag TINYINT(1),
    delivery_before_carrier_flag TINYINT(1),
    canceled_with_delivery_timestamp_flag TINYINT(1),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 5. Products
CREATE TABLE products (
    product_id VARCHAR(32) PRIMARY KEY,
    product_category_name VARCHAR(100),
    product_name_lenght INT,
    product_description_lenght INT,
    product_photos_qty INT,
    product_weight_g DECIMAL(12,2),
    product_length_cm DECIMAL(12,2),
    product_height_cm DECIMAL(12,2),
    product_width_cm DECIMAL(12,2),
    product_category_name_english VARCHAR(150)
);

-- 6. Sellers
CREATE TABLE sellers (
    seller_id VARCHAR(32) PRIMARY KEY,
    seller_zip_code_prefix INT,
    seller_city VARCHAR(100),
    seller_state CHAR(2)
);

-- 7. Order items
CREATE TABLE order_items (
    order_id VARCHAR(32),
    order_item_id INT,
    product_id VARCHAR(32),
    seller_id VARCHAR(32),
    shipping_limit_date DATETIME(6),
    price DECIMAL(12,2),
    freight_value DECIMAL(12,2),
    item_total_value DECIMAL(12,2),
    PRIMARY KEY (order_id, order_item_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (seller_id) REFERENCES sellers(seller_id)
);

-- 8. Order payments
CREATE TABLE order_payments (
    order_id VARCHAR(32),
    payment_sequential INT,
    payment_type VARCHAR(30),
    payment_installments INT,
    payment_value DECIMAL(12,2),
    zero_payment_flag TINYINT(1),
    invalid_installment_flag TINYINT(1),
    undefined_payment_type_flag TINYINT(1),
    PRIMARY KEY (order_id, payment_sequential),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- 9. Order reviews
CREATE TABLE order_reviews (
    review_id VARCHAR(32),
    order_id VARCHAR(32),
    review_score INT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date DATETIME(6),
    review_answer_timestamp DATETIME(6),
    duplicate_review_id_flag TINYINT(1),
    missing_review_title_flag TINYINT(1),
    missing_review_message_flag TINYINT(1),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- 10. Product category translation
CREATE TABLE product_category_name_translation (
    product_category_name VARCHAR(100) PRIMARY KEY,
    product_category_name_english VARCHAR(150)
);
