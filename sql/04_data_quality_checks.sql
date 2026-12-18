USE olist_ecommerce;

-- ==========================================
-- 1. ORDER DATA QUALITY
-- ==========================================

SELECT
    SUM(delivered_missing_timestamp_flag) AS missing_delivery_timestamps,
    SUM(carrier_before_approval_flag) AS carrier_before_approval,
    SUM(delivery_before_carrier_flag) AS delivery_before_carrier,
    SUM(canceled_with_delivery_timestamp_flag) AS canceled_with_delivery_timestamp
FROM orders;


-- ==========================================
-- 2. PAYMENT DATA QUALITY
-- ==========================================

SELECT
    SUM(zero_payment_flag) AS zero_payment_records,
    SUM(invalid_installment_flag) AS invalid_installment_records,
    SUM(undefined_payment_type_flag) AS undefined_payment_types
FROM order_payments;


-- ==========================================
-- 3. REVIEW DATA QUALITY
-- ==========================================

SELECT
    COUNT(*) AS total_reviews,
    COUNT(DISTINCT review_id) AS unique_review_ids,
    COUNT(DISTINCT order_id) AS unique_orders,
    SUM(review_score IS NULL) AS missing_scores,
    SUM(review_comment_title IS NULL) AS missing_titles,
    SUM(review_comment_message IS NULL) AS missing_messages
FROM order_reviews;

-- Duplicate review-order combinations
SELECT
    review_id,
    order_id,
    COUNT(*) AS occurrences
FROM order_reviews
GROUP BY review_id, order_id
HAVING COUNT(*) > 1;


-- ==========================================
-- 4. PRODUCT DATA QUALITY
-- ==========================================

SELECT
    COUNT(*) AS total_products,
    SUM(product_category_name IS NULL) AS missing_categories,
    SUM(product_weight_g IS NULL) AS missing_weights,
    SUM(
        product_length_cm IS NULL
        OR product_height_cm IS NULL
        OR product_width_cm IS NULL
    ) AS missing_dimensions
FROM products;


-- ==========================================
-- 5. GEOLOCATION DATA QUALITY
-- ==========================================

SELECT
    COUNT(*) AS total_zip_prefixes,
    SUM(invalid_coordinate_flag) AS invalid_coordinates,
    SUM(state_conflict_flag) AS state_conflicts,
    SUM(likely_state_error_flag) AS likely_state_errors
FROM geolocation_zip;


-- ==========================================
-- 6. ORDER ITEM FINANCIAL VALIDATION
-- ==========================================

SELECT
    COUNT(*) AS total_order_items,
    SUM(
        ABS(item_total_value - (price + freight_value)) > 0.01
    ) AS incorrect_item_totals,
    SUM(price < 0) AS negative_prices,
    SUM(freight_value < 0) AS negative_freight_values
FROM order_items;
