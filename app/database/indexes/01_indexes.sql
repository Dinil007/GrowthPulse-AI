-- =========================
-- ORDERS
-- =========================
CREATE INDEX idx_orders_customer
ON orders(customer_id);

CREATE INDEX idx_orders_status
ON orders(order_status);

CREATE INDEX idx_orders_purchase_timestamp
ON orders(order_purchase_timestamp);

-- =========================
-- ORDER ITEMS
-- =========================
CREATE INDEX idx_order_items_order
ON order_items(order_id);

CREATE INDEX idx_order_items_product
ON order_items(product_id);

CREATE INDEX idx_order_items_seller
ON order_items(seller_id);

-- =========================
-- PAYMENTS
-- =========================
CREATE INDEX idx_payments_order
ON payments(order_id);

-- =========================
-- REVIEWS
-- =========================
CREATE INDEX idx_reviews_order
ON reviews(order_id);

-- =========================
-- PRODUCTS
-- =========================
CREATE INDEX idx_products_category
ON products(product_category_name);

-- =========================
-- CUSTOMERS
-- =========================
CREATE INDEX idx_customers_state
ON customers(customer_state);

CREATE INDEX idx_customers_city
ON customers(customer_city);

-- =========================
-- SELLERS
-- =========================
CREATE INDEX idx_sellers_state
ON sellers(seller_state);

CREATE INDEX idx_sellers_city
ON sellers(seller_city);

-- =========================
-- GEOLOCATION
-- =========================
CREATE INDEX idx_geo_zip
ON geolocation(geolocation_zip_code_prefix);

CREATE INDEX idx_geo_state
ON geolocation(geolocation_state);