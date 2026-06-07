-- 1. Products
CREATE TABLE orders (
    pk_order_id        VARCHAR(50) PRIMARY KEY,
    fk_date            TIMESTAMPTZ NOT NULL,
    platform           VARCHAR(50) NOT NULL,
    fk_product_sku     TEXT NOT NULL,
    currency           CHAR(3),
    quantity           TEXT NOT NULL,
    items_cost         NUMERIC(12,2) NOT NULL,
    shipping_cost      NUMERIC(12,2),
    taxes              NUMERIC(12,2),
    discount_code      VARCHAR(100),
    discount_amount    NUMERIC(12,2),
    total              NUMERIC(12,2) NOT NULL,
    billing_city       VARCHAR(150),
    billing_country    VARCHAR(100),
    shipping_city      VARCHAR(150),
    shipping_country   VARCHAR(100),
    is_cancelled       INTEGER,
    is_refunded        INTEGER, --0:False, 1:True, -1:MISSING
    refunded_amount    NUMERIC(12,2)
);

CREATE TABLE products (
    variant_sku    VARCHAR(100) PRIMARY KEY,
    handle         VARCHAR(255) NOT NULL,
    title          VARCHAR(255) NOT NULL,
    type           VARCHAR(100),
    variant        VARCHAR(255),
    variant_price  NUMERIC(12,2) NOT NULL
);

CREATE TABLE order_items (
    order_item_id      BIGSERIAL PRIMARY KEY,
    pk_order_id        VARCHAR(50) NOT NULL,
    fk_product_sku     VARCHAR(100) NOT NULL,
    platform           VARCHAR(50) NOT NULL,
    fk_date            TIMESTAMPTZ NOT NULL,
    quantity           INTEGER NOT NULL DEFAULT 1,
    is_cancelled       BOOLEAN NOT NULL DEFAULT FALSE,
    is_refunded        INTEGER NOT NULL DEFAULT -1,
    refunded_amount    NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_order_items_order FOREIGN KEY (pk_order_id) REFERENCES orders (pk_order_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_items_product FOREIGN KEY (fk_product_sku) REFERENCES products (variant_sku) ON DELETE RESTRICT,
	CONSTRAINT uq_order_product UNIQUE (pk_order_id, fk_product_sku)
);


-- 2. Customer
CREATE TABLE customers_age (
    snapshot_date DATE NOT NULL,
    platform VARCHAR(50) NOT NULL,
    age_group VARCHAR(20) NOT NULL,
    buyers_pct DECIMAL(5,2) NOT NULL,
    currency CHAR(3) NOT NULL,
    avg_order_value DECIMAL(10,2) NOT NULL,
    avg_orders_per_buyer DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (snapshot_date, platform, age_group)
);

CREATE TABLE customers_gender (
    snapshot_date DATE NOT NULL,
    platform VARCHAR(50) NOT NULL,
    gender VARCHAR(20) NOT NULL,
    buyers_pct DECIMAL(5,2) NOT NULL,
    currency CHAR(3) NOT NULL,
    avg_order_value DECIMAL(10,2) NOT NULL,
    avg_orders_per_buyer DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (snapshot_date, platform, gender)
);

CREATE TABLE customers_geo (
    snapshot_date DATE NOT NULL,
    platform VARCHAR(50) NOT NULL,
    country VARCHAR(100) NOT NULL,
    buyers_pct DECIMAL(5,2) NOT NULL,
    currency CHAR(3) NOT NULL,
    avg_order_value DECIMAL(10,2) NOT NULL,
    avg_orders_per_buyer DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (snapshot_date, platform, country)
);

CREATE TABLE customers_returning (
    snapshot_date DATE NOT NULL,
    platform VARCHAR(50) NOT NULL,
    buyer_segment VARCHAR(20) NOT NULL,
    buyers_pct DECIMAL(5,2) NOT NULL,
    currency CHAR(3) NOT NULL,
    avg_order_value DECIMAL(10,2) NOT NULL,
    avg_orders_per_buyer DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (snapshot_date, platform, buyer_segment)
);

-- 3. GA4 Data
CREATE TABLE ga4_fact_site_kpis_daily (
    date DATE NOT NULL,
    users INT NOT NULL,
    new_users INT NOT NULL,
    sessions INT NOT NULL,
    avg_session_duration DECIMAL(10,2) NOT NULL,
    pages_per_session DECIMAL(10,2) NOT NULL,
    engaged_sessions INT NOT NULL,
    engagement_rate DECIMAL(6,4) NOT NULL,
    bounce_rate DECIMAL(6,4) NOT NULL,
    transactions INT NOT NULL,
    conversion_rate DECIMAL(6,4) NOT NULL,
    avg_order_value DECIMAL(12,2) NOT NULL,
    total_revenue DECIMAL(14,2) NOT NULL,
    PRIMARY KEY (date)
);

CREATE TABLE ga4_fact_acquisition_daily (
    date DATE NOT NULL,
    source VARCHAR(100) NOT NULL,
    medium VARCHAR(100) NOT NULL,
    campaign VARCHAR(255) NOT NULL,
    sessions INT NOT NULL,
    users INT NOT NULL,
    purchases INT NOT NULL,
    revenue DECIMAL(14,2) NOT NULL,
    PRIMARY KEY (date, source, medium, campaign)
);

CREATE TABLE ga4_fact_funnel_daily (
    date DATE NOT NULL,
    sessions INT NOT NULL,
    view_item INT NOT NULL,
    add_to_cart INT NOT NULL,
    begin_checkout INT NOT NULL,
    purchase INT NOT NULL,
    cr_session_to_view_item DECIMAL(6,4) NOT NULL,
    cr_view_item_to_cart DECIMAL(6,4) NOT NULL,
    cr_cart_to_checkout DECIMAL(6,4) NOT NULL,
    cr_checkout_to_purchase DECIMAL(6,4) NOT NULL,
    overall_cvr DECIMAL(6,4) NOT NULL,
    revenue DECIMAL(14,2) NOT NULL,
    PRIMARY KEY (date)
);

CREATE TABLE ga4_fact_geo_daily (
    date DATE NOT NULL,
    country VARCHAR(100) NOT NULL,
    region VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    users INT NOT NULL,
    sessions INT NOT NULL,
    purchases INT NOT NULL,
    revenue DECIMAL(14,2) NOT NULL,
    PRIMARY KEY (date, country, region, city)
);

CREATE TABLE ga4_fact_pages_daily (
    date DATE NOT NULL,
    landing_page VARCHAR(500) NOT NULL,
    page_views INT NOT NULL,
    users INT NOT NULL,
    avg_engagement_time DECIMAL(10,2) NOT NULL,
    conversions INT NOT NULL,
    revenue DECIMAL(14,2) NOT NULL,
    PRIMARY KEY (date, landing_page)
);

-- 4. Organic Traffic
CREATE TABLE organic_traffic (
    snapshot_date DATE NOT NULL,
    search_term VARCHAR(255) NOT NULL,
    search_frequency_rank INT NOT NULL,
    click_share DECIMAL(6,4) NOT NULL,
    conversion_share DECIMAL(6,4) NOT NULL,
    your_brand_click_share DECIMAL(6,4) NOT NULL,
    PRIMARY KEY (snapshot_date, search_term)
);

-- 5. Ads Management
CREATE TABLE mkt_campaigns (
    pk_campaign_id VARCHAR(255) NOT NULL,
    fk_date DATE NOT NULL,
    platform VARCHAR(100) NOT NULL,
    day_created DATE NOT NULL,
    is_active BOOLEAN NOT NULL,
    amount_spent DECIMAL(14,2) NOT NULL,
    currency CHAR(3) NOT NULL,
    impressions INT NOT NULL,
    clicks INT NOT NULL,
    cpc DECIMAL(10,2) NOT NULL,
    ctr DECIMAL(6,2) NOT NULL,
    cpm DECIMAL(10,2) NOT NULL,
    cvr DECIMAL(6,2) NOT NULL,
    sales DECIMAL(14,2) NOT NULL,
    orders INT NOT NULL,
    aov DECIMAL(10,2) NOT NULL,
    roas DECIMAL(10,4) NOT NULL,
    acos DECIMAL(10,6) NOT NULL,
    PRIMARY KEY (pk_campaign_id, fk_date)
);

CREATE TABLE mkt_keywords (
    platform VARCHAR(100) NOT NULL,
    pk_keyword VARCHAR(255) NOT NULL,
    pk_match_type VARCHAR(50) NOT NULL,
    is_active BOOLEAN NOT NULL,
    amount_spent DECIMAL(14,2) NOT NULL,
    currency CHAR(3),
    impressions INT NOT NULL,
    clicks INT NOT NULL,
    cpc DECIMAL(10,2) NOT NULL,
    ctr DECIMAL(6,2) NOT NULL,
    cpm DECIMAL(10,2) NOT NULL,
    cvr DECIMAL(6,2) NOT NULL,
    sales DECIMAL(14,2) NOT NULL,
    orders INT NOT NULL,
    aov DECIMAL(10,2) NOT NULL,
    roas DECIMAL(10,4) NOT NULL,
    acos DECIMAL(10,6) NOT NULL,
    PRIMARY KEY (platform, pk_keyword, pk_match_type)
);

CREATE TABLE mkt_searchterms (
    platform VARCHAR(100) NOT NULL,
    pk_searchterm VARCHAR(255) NOT NULL,
    pk_match_type VARCHAR(50) NOT NULL,
    amount_spent DECIMAL(14,2) NOT NULL,
    currency CHAR(3),
    impressions INT NOT NULL,
    clicks INT NOT NULL,
    cpc DECIMAL(10,2) NOT NULL,
    ctr DECIMAL(6,2) NOT NULL,
    cpm DECIMAL(10,2) NOT NULL,
    cvr DECIMAL(6,2) NOT NULL,
    sales DECIMAL(14,2) NOT NULL,
    orders INT NOT NULL,
    aov DECIMAL(10,2) NOT NULL,
    roas DECIMAL(10,4) NOT NULL,
    acos DECIMAL(10,6) NOT NULL,
    PRIMARY KEY (platform, pk_searchterm, pk_match_type)
);

-- 6. Organic Content
CREATE TABLE orcontent_overview (
    fk_date DATE NOT NULL,
    platform VARCHAR(100) NOT NULL,
    total_followers INT NOT NULL,
    net_followers_change INT NOT NULL,
    impressions INT NOT NULL,
    reach INT NOT NULL,
    PRIMARY KEY (fk_date, platform)
);

CREATE TABLE orcontent_followers_age (
    snapshot_date DATE NOT NULL,
    platform VARCHAR(100) NOT NULL,
    age_bucket VARCHAR(20) NOT NULL,
    percentage DECIMAL(6,4) NOT NULL,
    follower_count INT NOT NULL,
    PRIMARY KEY (snapshot_date, platform, age_bucket)
);

CREATE TABLE orcontent_followers_gender (
    snapshot_date DATE NOT NULL,
    platform VARCHAR(100) NOT NULL,
    gender_bucket VARCHAR(20) NOT NULL,
    percentage DECIMAL(5,2) NOT NULL,
    follower_count INT NOT NULL,
    PRIMARY KEY (snapshot_date, platform, gender_bucket)
);

CREATE TABLE orcontent_followers_country (
    snapshot_date DATE NOT NULL,
    platform VARCHAR(100) NOT NULL,
    country_bucket VARCHAR(100) NOT NULL,
    percentage DECIMAL(6,4) NOT NULL,
    follower_count INT NOT NULL,
    PRIMARY KEY (snapshot_date, platform, country_bucket)
);