-- =============================================
-- 1. Tabela: customer (Clientes)
-- =============================================
CREATE TABLE IF NOT EXISTS customer(
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_unique_id VARCHAR(50) NOT NULL,
    customer_zip_code_prefix INT,
    customer_city TEXT,
    customer_state CHAR(2)
);

-- =============================================
-- 2. Tabela: geolocation (Geolocalização por CEP)
-- =============================================
CREATE TABLE IF NOT EXISTS geolocation (
    geolocation_zip_code_prefix INT,
    geolocation_lat NUMERIC(10, 8),
    geolocation_lng NUMERIC(11, 8),
    geolocation_city TEXT,
    geolocation_state CHAR(2)
);

-- =============================================
-- 3. Tabela: seller (Vendedores)
-- =============================================
CREATE TABLE IF NOT EXISTS seller(
    seller_id VARCHAR(50) PRIMARY KEY,
    seller_zip_code_prefix INT,
    seller_city TEXT,
    seller_state CHAR(2)
);

-- =============================================
-- 4. Tabela: product (Produtos)
-- =============================================
CREATE TABLE IF NOT EXISTS product(
    product_id VARCHAR(50) PRIMARY KEY,
    product_category_name TEXT,
    product_name_lenght NUMERIC,
    product_description_lenght NUMERIC,
    product_photos_qty NUMERIC,
    product_weight_g NUMERIC,
    product_length_cm NUMERIC,
    product_height_cm NUMERIC,
    product_width_cm NUMERIC
);

-- =============================================
-- 5. Tabela: orders (Pedidos)
-- =============================================
CREATE TABLE IF NOT EXISTS orders(
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50) NOT NULL,
    order_status TEXT,
    order_purchase_timestamp TIMESTAMP,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

-- =============================================
-- 6. Tabela: order_item (Itens do Pedido)
-- =============================================
CREATE TABLE IF NOT EXISTS order_item(
    order_id VARCHAR(50) NOT NULL,
    order_item_id INT NOT NULL,
    product_id VARCHAR(50) NOT NULL,
    seller_id VARCHAR(50) NOT NULL,
    shipping_limit_date TIMESTAMP,
    price NUMERIC(10,2),
    freight_value NUMERIC(10,2),
    PRIMARY KEY (order_id, order_item_id),
    CONSTRAINT fk_order_item_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_order_item_product FOREIGN KEY (product_id) REFERENCES product(product_id),
    CONSTRAINT fk_order_item_seller FOREIGN KEY (seller_id) REFERENCES seller(seller_id)
);

-- =============================================
-- 7. Tabela: payment (Pagamentos)
-- =============================================
CREATE TABLE IF NOT EXISTS payment(
    order_id VARCHAR(50) NOT NULL,
    payment_sequential INT NOT NULL,
    payment_type TEXT,
    payment_installments INT,
    payment_value NUMERIC(10,2),
    PRIMARY KEY (order_id, payment_sequential),
    CONSTRAINT fk_payment_order FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- =============================================
-- 8. Tabela: review (Avaliações)
-- =============================================
CREATE TABLE IF NOT EXISTS review(
    review_id VARCHAR(50) PRIMARY KEY,
    order_id VARCHAR(50) NOT NULL,
    review_score INT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date TIMESTAMP,
    review_answer_timestamp TIMESTAMP,
    CONSTRAINT fk_review_order FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- =============================================
-- 9. Tabela: product_category_translation (Tradução de categorias)
-- =============================================
CREATE TABLE IF NOT EXISTS product_category_translation(
    product_category_name TEXT PRIMARY KEY,
    product_category_name_english TEXT
);