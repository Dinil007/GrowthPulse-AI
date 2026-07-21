CREATE OR REPLACE VIEW vw_product_performance AS
SELECT
    p.product_id,
    p.product_category_name,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    SUM(oi.price) AS total_revenue,
    SUM(oi.freight_value) AS total_freight,
    SUM(oi.price + oi.freight_value) AS total_sales,
    COUNT(*) AS units_sold,
    AVG(oi.price) AS average_price,
    MIN(oi.price) AS minimum_price,
    MAX(oi.price) AS maximum_price
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.product_category_name;