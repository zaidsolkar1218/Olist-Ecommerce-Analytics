USE olist_ecommerce;

-- ==========================================
-- 1. EXECUTIVE BUSINESS KPIs
-- ==========================================

SELECT * FROM vw_business_kpis;
SELECT * FROM vw_revenue_overview;


-- ==========================================
-- 2. SALES AND REVENUE ANALYSIS
-- ==========================================

SELECT * FROM vw_monthly_revenue;
SELECT * FROM vw_monthly_orders;
SELECT * FROM vw_category_sales;
SELECT * FROM vw_state_performance;
SELECT * FROM vw_seller_performance;
SELECT * FROM vw_order_value;


-- ==========================================
-- 3. CUSTOMER ANALYSIS
-- ==========================================

SELECT * FROM vw_customer_purchase_behavior;


-- ==========================================
-- 4. ORDER AND PAYMENT ANALYSIS
-- ==========================================

SELECT * FROM vw_order_performance;
SELECT * FROM vw_payment_analysis;


-- ==========================================
-- 5. DELIVERY AND CUSTOMER EXPERIENCE
-- ==========================================

SELECT * FROM vw_delivery_performance;
SELECT * FROM vw_review_analysis;
SELECT * FROM vw_review_delivery;
