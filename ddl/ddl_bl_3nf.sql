/* ============================================================
   SPRINT 1 - TASK 5
   BL_3NF PHYSICAL DATA MODEL
   PostgreSQL 15
   ============================================================ */


/* ============================================================
   1. SCHEMA
   ============================================================ */

CREATE SCHEMA IF NOT EXISTS bl_3nf;


/* ============================================================
   2. SEQUENCES
   ============================================================ */

CREATE SEQUENCE IF NOT EXISTS bl_3nf.seq_ce_countries
    START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS bl_3nf.seq_ce_regions
    START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS bl_3nf.seq_ce_states
    START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS bl_3nf.seq_ce_cities
    START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS bl_3nf.seq_ce_addresses
    START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS bl_3nf.seq_ce_customer_segments
    START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS bl_3nf.seq_ce_customers_scd
    START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS bl_3nf.seq_ce_product_categories
    START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS bl_3nf.seq_ce_product_subcategories
    START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS bl_3nf.seq_ce_products
    START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS bl_3nf.seq_ce_employees
    START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS bl_3nf.seq_ce_ship_modes
    START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS bl_3nf.seq_ce_payment_types
    START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS bl_3nf.seq_ce_orders
    START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS bl_3nf.seq_ce_order_items
    START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE IF NOT EXISTS bl_3nf.seq_ce_payments
    START WITH 1 INCREMENT BY 1;


/* ============================================================
   3. LOCATION HIERARCHY
   ============================================================ */

CREATE TABLE IF NOT EXISTS bl_3nf.ce_countries
(
    country_id BIGINT PRIMARY KEY
        DEFAULT nextval('bl_3nf.seq_ce_countries'),

    country_name VARCHAR(100) NOT NULL,

    source_system VARCHAR(50) NOT NULL,
    source_entity VARCHAR(50) NOT NULL,
    source_id VARCHAR(100) NOT NULL,

    insert_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_ce_countries_source
        UNIQUE (source_system, source_entity, source_id)
);


CREATE TABLE IF NOT EXISTS bl_3nf.ce_regions
(
    region_id BIGINT PRIMARY KEY
        DEFAULT nextval('bl_3nf.seq_ce_regions'),

    country_id BIGINT NOT NULL,
    region_name VARCHAR(100) NOT NULL,

    source_system VARCHAR(50) NOT NULL,
    source_entity VARCHAR(50) NOT NULL,
    source_id VARCHAR(200) NOT NULL,

    insert_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_ce_regions_country
        FOREIGN KEY (country_id)
        REFERENCES bl_3nf.ce_countries(country_id),

    CONSTRAINT uq_ce_regions_source
        UNIQUE (source_system, source_entity, source_id)
);


CREATE TABLE IF NOT EXISTS bl_3nf.ce_states
(
    state_id BIGINT PRIMARY KEY
        DEFAULT nextval('bl_3nf.seq_ce_states'),

    region_id BIGINT NOT NULL,
    state_name VARCHAR(100) NOT NULL,

    source_system VARCHAR(50) NOT NULL,
    source_entity VARCHAR(50) NOT NULL,
    source_id VARCHAR(300) NOT NULL,

    insert_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_ce_states_region
        FOREIGN KEY (region_id)
        REFERENCES bl_3nf.ce_regions(region_id),

    CONSTRAINT uq_ce_states_source
        UNIQUE (source_system, source_entity, source_id)
);


CREATE TABLE IF NOT EXISTS bl_3nf.ce_cities
(
    city_id BIGINT PRIMARY KEY
        DEFAULT nextval('bl_3nf.seq_ce_cities'),

    state_id BIGINT NOT NULL,
    city_name VARCHAR(100) NOT NULL,

    source_system VARCHAR(50) NOT NULL,
    source_entity VARCHAR(50) NOT NULL,
    source_id VARCHAR(400) NOT NULL,

    insert_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_ce_cities_state
        FOREIGN KEY (state_id)
        REFERENCES bl_3nf.ce_states(state_id),

    CONSTRAINT uq_ce_cities_source
        UNIQUE (source_system, source_entity, source_id)
);


CREATE TABLE IF NOT EXISTS bl_3nf.ce_addresses
(
    address_id BIGINT PRIMARY KEY
        DEFAULT nextval('bl_3nf.seq_ce_addresses'),

    city_id BIGINT NOT NULL,
    postal_code VARCHAR(20) NOT NULL,

    source_system VARCHAR(50) NOT NULL,
    source_entity VARCHAR(50) NOT NULL,
    source_id VARCHAR(500) NOT NULL,

    insert_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_ce_addresses_city
        FOREIGN KEY (city_id)
        REFERENCES bl_3nf.ce_cities(city_id),

    CONSTRAINT uq_ce_addresses_source
        UNIQUE (source_system, source_entity, source_id)
);


/* ============================================================
   4. CUSTOMER ENTITIES
   ============================================================ */

CREATE TABLE IF NOT EXISTS bl_3nf.ce_customer_segments
(
    customer_segment_id BIGINT PRIMARY KEY
        DEFAULT nextval('bl_3nf.seq_ce_customer_segments'),

    customer_segment_name VARCHAR(100) NOT NULL,

    source_system VARCHAR(50) NOT NULL,
    source_entity VARCHAR(50) NOT NULL,
    source_id VARCHAR(100) NOT NULL,

    insert_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_ce_customer_segments_source
        UNIQUE (source_system, source_entity, source_id)
);


CREATE TABLE IF NOT EXISTS bl_3nf.ce_customers_scd
(
    customer_id BIGINT PRIMARY KEY
        DEFAULT nextval('bl_3nf.seq_ce_customers_scd'),

    customer_segment_id BIGINT NOT NULL,
    address_id BIGINT NOT NULL,

    customer_name VARCHAR(150) NOT NULL,

    start_dt DATE NOT NULL,
    end_dt DATE NOT NULL,
    is_active CHAR(1) NOT NULL,

    source_system VARCHAR(50) NOT NULL,
    source_entity VARCHAR(50) NOT NULL,
    source_id VARCHAR(100) NOT NULL,

    insert_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_ce_customers_scd_segment
        FOREIGN KEY (customer_segment_id)
        REFERENCES bl_3nf.ce_customer_segments(customer_segment_id),

    CONSTRAINT fk_ce_customers_scd_address
        FOREIGN KEY (address_id)
        REFERENCES bl_3nf.ce_addresses(address_id),

    CONSTRAINT chk_ce_customers_scd_active
        CHECK (is_active IN ('Y', 'N')),

    CONSTRAINT chk_ce_customers_scd_dates
        CHECK (end_dt >= start_dt),

    CONSTRAINT uq_ce_customers_scd_version
        UNIQUE
        (
            source_system,
            source_entity,
            source_id,
            start_dt
        )
);


/* ============================================================
   5. PRODUCT HIERARCHY
   ============================================================ */

CREATE TABLE IF NOT EXISTS bl_3nf.ce_product_categories
(
    product_category_id BIGINT PRIMARY KEY
        DEFAULT nextval('bl_3nf.seq_ce_product_categories'),

    product_category_name VARCHAR(100) NOT NULL,

    source_system VARCHAR(50) NOT NULL,
    source_entity VARCHAR(50) NOT NULL,
    source_id VARCHAR(100) NOT NULL,

    insert_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_ce_product_categories_source
        UNIQUE (source_system, source_entity, source_id)
);


CREATE TABLE IF NOT EXISTS bl_3nf.ce_product_subcategories
(
    product_subcategory_id BIGINT PRIMARY KEY
        DEFAULT nextval('bl_3nf.seq_ce_product_subcategories'),

    product_category_id BIGINT NOT NULL,
    product_subcategory_name VARCHAR(100) NOT NULL,

    source_system VARCHAR(50) NOT NULL,
    source_entity VARCHAR(50) NOT NULL,
    source_id VARCHAR(200) NOT NULL,

    insert_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_ce_product_subcategories_category
        FOREIGN KEY (product_category_id)
        REFERENCES bl_3nf.ce_product_categories(product_category_id),

    CONSTRAINT uq_ce_product_subcategories_source
        UNIQUE (source_system, source_entity, source_id)
);


CREATE TABLE IF NOT EXISTS bl_3nf.ce_products
(
    product_id BIGINT PRIMARY KEY
        DEFAULT nextval('bl_3nf.seq_ce_products'),

    product_subcategory_id BIGINT NOT NULL,

    product_src_id VARCHAR(50) NOT NULL,
    product_name TEXT NOT NULL,

    source_system VARCHAR(50) NOT NULL,
    source_entity VARCHAR(50) NOT NULL,
    source_id VARCHAR(100) NOT NULL,

    insert_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_ce_products_subcategory
        FOREIGN KEY (product_subcategory_id)
        REFERENCES bl_3nf.ce_product_subcategories(product_subcategory_id),

    CONSTRAINT uq_ce_products_source
        UNIQUE (source_system, source_entity, source_id)
);


/* ============================================================
   6. REFERENCE ENTITIES
   ============================================================ */

CREATE TABLE IF NOT EXISTS bl_3nf.ce_employees
(
    employee_id BIGINT PRIMARY KEY
        DEFAULT nextval('bl_3nf.seq_ce_employees'),

    employee_src_id VARCHAR(50) NOT NULL,
    employee_name VARCHAR(150) NOT NULL,

    source_system VARCHAR(50) NOT NULL,
    source_entity VARCHAR(50) NOT NULL,
    source_id VARCHAR(100) NOT NULL,

    insert_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_ce_employees_source
        UNIQUE (source_system, source_entity, source_id)
);


CREATE TABLE IF NOT EXISTS bl_3nf.ce_ship_modes
(
    ship_mode_id BIGINT PRIMARY KEY
        DEFAULT nextval('bl_3nf.seq_ce_ship_modes'),

    ship_mode_name VARCHAR(100) NOT NULL,

    source_system VARCHAR(50) NOT NULL,
    source_entity VARCHAR(50) NOT NULL,
    source_id VARCHAR(100) NOT NULL,

    insert_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_ce_ship_modes_source
        UNIQUE (source_system, source_entity, source_id)
);


CREATE TABLE IF NOT EXISTS bl_3nf.ce_payment_types
(
    payment_type_id BIGINT PRIMARY KEY
        DEFAULT nextval('bl_3nf.seq_ce_payment_types'),

    payment_type_name VARCHAR(100) NOT NULL,

    source_system VARCHAR(50) NOT NULL,
    source_entity VARCHAR(50) NOT NULL,
    source_id VARCHAR(100) NOT NULL,

    insert_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_ce_payment_types_source
        UNIQUE (source_system, source_entity, source_id)
);


/* ============================================================
   7. TRANSACTION ENTITIES
   ============================================================ */

CREATE TABLE IF NOT EXISTS bl_3nf.ce_orders
(
    order_id BIGINT PRIMARY KEY
        DEFAULT nextval('bl_3nf.seq_ce_orders'),

    order_src_id VARCHAR(50) NOT NULL,

    customer_id BIGINT NOT NULL,
    employee_id BIGINT NOT NULL,
    ship_mode_id BIGINT NOT NULL,

    order_dt DATE,
    ship_dt DATE,

    source_system VARCHAR(50) NOT NULL,
    source_entity VARCHAR(50) NOT NULL,
    source_id VARCHAR(100) NOT NULL,

    insert_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES bl_3nf.ce_customers_scd(customer_id),

    CONSTRAINT fk_orders_employee
        FOREIGN KEY (employee_id)
        REFERENCES bl_3nf.ce_employees(employee_id),

    CONSTRAINT fk_orders_shipmode
        FOREIGN KEY (ship_mode_id)
        REFERENCES bl_3nf.ce_ship_modes(ship_mode_id),

    CONSTRAINT uq_ce_orders_source
        UNIQUE (source_system, source_entity, source_id)
);


CREATE TABLE IF NOT EXISTS bl_3nf.ce_order_items
(
    order_item_id BIGINT PRIMARY KEY
        DEFAULT nextval('bl_3nf.seq_ce_order_items'),

    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,

    sales_amount NUMERIC(18,4),
    quantity INTEGER,
    discount_rate NUMERIC(10,4),
    profit_amount NUMERIC(18,4),
    is_returned CHAR(1),

    source_system VARCHAR(50) NOT NULL,
    source_entity VARCHAR(50) NOT NULL,
    source_id VARCHAR(100) NOT NULL,

    insert_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_order_items_order
        FOREIGN KEY (order_id)
        REFERENCES bl_3nf.ce_orders(order_id),

    CONSTRAINT fk_order_items_product
        FOREIGN KEY (product_id)
        REFERENCES bl_3nf.ce_products(product_id),

    CONSTRAINT chk_order_items_returned
        CHECK (is_returned IN ('Y', 'N') OR is_returned IS NULL),

    CONSTRAINT uq_ce_order_items_source
        UNIQUE (source_system, source_entity, source_id)
);


CREATE TABLE IF NOT EXISTS bl_3nf.ce_payments
(
    payment_id BIGINT PRIMARY KEY
        DEFAULT nextval('bl_3nf.seq_ce_payments'),

    payment_src_id VARCHAR(50) NOT NULL,

    order_id BIGINT NOT NULL,
    payment_type_id BIGINT NOT NULL,

    source_system VARCHAR(50) NOT NULL,
    source_entity VARCHAR(50) NOT NULL,
    source_id VARCHAR(100) NOT NULL,

    insert_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_dt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_payments_order
        FOREIGN KEY (order_id)
        REFERENCES bl_3nf.ce_orders(order_id),

    CONSTRAINT fk_payments_type
        FOREIGN KEY (payment_type_id)
        REFERENCES bl_3nf.ce_payment_types(payment_type_id),

    CONSTRAINT uq_ce_payments_source
        UNIQUE (source_system, source_entity, source_id)
);


/* ============================================================
   END OF DDL SCRIPT
   ============================================================ */
