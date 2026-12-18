USE olist_ecommerce;

-- 1. Table row counts
SELECT 'customers' AS table_name, COUNT(*) AS total_rows FROM customers
UNION ALL
SELECT 'geolocation_zip', COUNT(*) FROM geolocation_zip
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL
SELECT 'order_reviews', COUNT(*) FROM order_reviews
UNION ALL
SELECT 'product_category_name_translation', COUNT(*) FROM product_category_name_translation;

-- 2. Referential integrity validation
SELECT
    (SELECT COUNT(*) FROM order_items oi
     LEFT JOIN orders o ON oi.order_id = o.order_id
     WHERE o.order_id IS NULL) AS invalid_order_ids,

    (SELECT COUNT(*) FROM order_items oi
     LEFT JOIN products p ON oi.product_id = p.product_id
     WHERE p.product_id IS NULL) AS invalid_product_ids,

    (SELECT COUNT(*) FROM order_items oi
     LEFT JOIN sellers s ON oi.seller_id = s.seller_id
     WHERE s.seller_id IS NULL) AS invalid_seller_ids,

    (SELECT COUNT(*) FROM orders o
     LEFT JOIN customers c ON o.customer_id = c.customer_id
     WHERE c.customer_id IS NULL) AS invalid_customer_ids,

    (SELECT COUNT(*) FROM order_payments p
     LEFT JOIN orders o ON p.order_id = o.order_id
     WHERE o.order_id IS NULL) AS invalid_payment_orders,

    (SELECT COUNT(*) FROM order_reviews r
     LEFT JOIN orders o ON r.order_id = o.order_id
     WHERE o.order_id IS NULL) AS invalid_review_orders;
