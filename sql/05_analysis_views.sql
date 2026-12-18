USE olist_ecommerce;

-- Olist E-commerce Analytics: SQL Analysis Views

-- View: vw_business_kpis
CREATE OR REPLACE VIEW vw_business_kpis AS
SELECT
    (SELECT COUNT(*) FROM orders) AS total_orders,

    (SELECT COUNT(DISTINCT customer_unique_id)
     FROM customers c
     JOIN orders o ON c.customer_id = o.customer_id) AS unique_customers,

    (SELECT COUNT(*) FROM order_items) AS total_items,

    (SELECT ROUND(SUM(price), 2)
     FROM order_items) AS product_revenue,

    (SELECT ROUND(SUM(freight_value), 2)
     FROM order_items) AS freight_revenue,

    (SELECT ROUND(SUM(payment_value), 2)
     FROM order_payments) AS total_payment_value,

    (SELECT ROUND(AVG(DATEDIFF(
        order_delivered_customer_date,
        order_purchase_timestamp
    )), 2)
     FROM orders
     WHERE order_status = 'delivered'
       AND order_delivered_customer_date IS NOT NULL) AS avg_delivery_days,

    (SELECT ROUND(AVG(review_score), 2)
     FROM order_reviews) AS avg_review_score;

-- View: vw_category_sales
CREATE OR REPLACE VIEW vw_category_sales AS
SELECT
    COALESCE(p.product_category_name_english, 'Unknown') AS category,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS total_items,
    ROUND(SUM(oi.price), 2) AS product_revenue,
    ROUND(SUM(oi.freight_value), 2) AS freight_revenue,
    ROUND(SUM(oi.price + oi.freight_value), 2) AS total_value
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY COALESCE(p.product_category_name_english, 'Unknown');

-- View: vw_customer_purchase_behavior
CREATE OR REPLACE VIEW vw_customer_purchase_behavior AS
SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders,
    MIN(o.order_purchase_timestamp) AS first_order_date,
    MAX(o.order_purchase_timestamp) AS last_order_date
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id;

-- View: vw_delivery_performance
CREATE OR REPLACE VIEW vw_delivery_performance AS
SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(AVG(
        DATEDIFF(
            order_delivered_customer_date,
            order_purchase_timestamp
        )
    ), 2) AS avg_delivery_days,
    ROUND(AVG(
        CASE
            WHEN order_delivered_customer_date
                 <= order_estimated_delivery_date
            THEN 1 ELSE 0
        END
    ) * 100, 2) AS on_time_delivery_percentage
FROM orders
WHERE order_status = 'delivered'
GROUP BY order_status;

-- View: vw_monthly_orders
CREATE OR REPLACE VIEW vw_monthly_orders AS
SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS order_month,
    COUNT(*) AS total_orders
FROM orders
WHERE order_purchase_timestamp IS NOT NULL
GROUP BY DATE_FORMAT(order_purchase_timestamp, '%Y-%m');

-- View: vw_monthly_revenue
CREATE OR REPLACE VIEW vw_monthly_revenue AS
SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS product_revenue,
    ROUND(SUM(oi.freight_value), 2) AS freight_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_purchase_timestamp IS NOT NULL
GROUP BY DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m');

-- View: vw_order_performance
CREATE OR REPLACE VIEW vw_order_performance AS
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;

-- View: vw_order_value
CREATE OR REPLACE VIEW vw_order_value AS
SELECT
    order_id,
    COUNT(*) AS total_items,
    ROUND(SUM(price), 2) AS product_value,
    ROUND(SUM(freight_value), 2) AS freight_value,
    ROUND(SUM(price + freight_value), 2) AS order_value
FROM order_items
GROUP BY order_id;

-- View: vw_payment_analysis
CREATE OR REPLACE VIEW vw_payment_analysis AS
SELECT
    payment_type,
    COUNT(*) AS payment_transactions,
    ROUND(SUM(payment_value), 2) AS total_payment_value,
    ROUND(AVG(payment_value), 2) AS avg_payment_value
FROM order_payments
GROUP BY payment_type;

-- View: vw_revenue_overview
CREATE OR REPLACE VIEW vw_revenue_overview AS
SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT oi.order_id) AS orders_with_items,
    COUNT(oi.order_id) AS total_items,
    ROUND(SUM(oi.price), 2) AS product_revenue,
    ROUND(SUM(oi.freight_value), 2) AS freight_revenue,
    ROUND(SUM(oi.price + oi.freight_value), 2) AS total_sales_value,
    ROUND(AVG(oi.price), 2) AS avg_item_price
FROM orders o
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id;

-- View: vw_review_analysis
CREATE OR REPLACE VIEW vw_review_analysis AS
SELECT
    review_score,
    COUNT(*) AS total_reviews,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM order_reviews),
        2
    ) AS review_percentage
FROM order_reviews
GROUP BY review_score;

-- View: vw_review_delivery
CREATE OR REPLACE VIEW vw_review_delivery AS
SELECT
    r.review_score,
    COUNT(*) AS total_reviews,
    ROUND(
        AVG(DATEDIFF(
            o.order_delivered_customer_date,
            o.order_purchase_timestamp
        )), 2
    ) AS avg_delivery_days
FROM order_reviews r
JOIN orders o
    ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY r.review_score;

-- View: vw_seller_performance
CREATE OR REPLACE VIEW vw_seller_performance AS
SELECT
    s.seller_id,
    s.seller_state,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS total_items,
    ROUND(SUM(oi.price), 2) AS product_revenue,
    ROUND(SUM(oi.freight_value), 2) AS freight_revenue
FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id
GROUP BY s.seller_id, s.seller_state;

-- View: vw_state_performance
CREATE OR REPLACE VIEW vw_state_performance AS
SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS product_revenue,
    ROUND(AVG(oi.price), 2) AS avg_item_price
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_state;
