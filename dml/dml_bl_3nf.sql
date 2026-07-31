/* ============================================================
   SPRINT 1 - TASK 5
   BL_3NF DATA LOAD
   PostgreSQL 15
   ============================================================ */

BEGIN;


/* ============================================================
   1. DEFAULT ROWS
   ============================================================ */

INSERT INTO bl_3nf.ce_countries
(
    country_id,
    country_name,
    source_system,
    source_entity,
    source_id,
    insert_dt,
    update_dt
)
VALUES
(
    -1,
    'n.a.',
    'MANUAL',
    'MANUAL',
    'n.a.',
    TIMESTAMP '1900-01-01 00:00:00',
    TIMESTAMP '1900-01-01 00:00:00'
)
ON CONFLICT (country_id) DO NOTHING;


INSERT INTO bl_3nf.ce_regions
(
    region_id,
    country_id,
    region_name,
    source_system,
    source_entity,
    source_id,
    insert_dt,
    update_dt
)
VALUES
(
    -1,
    -1,
    'n.a.',
    'MANUAL',
    'MANUAL',
    'n.a.',
    TIMESTAMP '1900-01-01 00:00:00',
    TIMESTAMP '1900-01-01 00:00:00'
)
ON CONFLICT (region_id) DO NOTHING;


INSERT INTO bl_3nf.ce_states
(
    state_id,
    region_id,
    state_name,
    source_system,
    source_entity,
    source_id,
    insert_dt,
    update_dt
)
VALUES
(
    -1,
    -1,
    'n.a.',
    'MANUAL',
    'MANUAL',
    'n.a.',
    TIMESTAMP '1900-01-01 00:00:00',
    TIMESTAMP '1900-01-01 00:00:00'
)
ON CONFLICT (state_id) DO NOTHING;


INSERT INTO bl_3nf.ce_cities
(
    city_id,
    state_id,
    city_name,
    source_system,
    source_entity,
    source_id,
    insert_dt,
    update_dt
)
VALUES
(
    -1,
    -1,
    'n.a.',
    'MANUAL',
    'MANUAL',
    'n.a.',
    TIMESTAMP '1900-01-01 00:00:00',
    TIMESTAMP '1900-01-01 00:00:00'
)
ON CONFLICT (city_id) DO NOTHING;


INSERT INTO bl_3nf.ce_addresses
(
    address_id,
    city_id,
    postal_code,
    source_system,
    source_entity,
    source_id,
    insert_dt,
    update_dt
)
VALUES
(
    -1,
    -1,
    'n.a.',
    'MANUAL',
    'MANUAL',
    'n.a.',
    TIMESTAMP '1900-01-01 00:00:00',
    TIMESTAMP '1900-01-01 00:00:00'
)
ON CONFLICT (address_id) DO NOTHING;


INSERT INTO bl_3nf.ce_customer_segments
(
    customer_segment_id,
    customer_segment_name,
    source_system,
    source_entity,
    source_id,
    insert_dt,
    update_dt
)
VALUES
(
    -1,
    'n.a.',
    'MANUAL',
    'MANUAL',
    'n.a.',
    TIMESTAMP '1900-01-01 00:00:00',
    TIMESTAMP '1900-01-01 00:00:00'
)
ON CONFLICT (customer_segment_id) DO NOTHING;


INSERT INTO bl_3nf.ce_customers_scd
(
    customer_id,
    customer_segment_id,
    address_id,
    customer_name,
    start_dt,
    end_dt,
    is_active,
    source_system,
    source_entity,
    source_id,
    insert_dt,
    update_dt
)
VALUES
(
    -1,
    -1,
    -1,
    'n.a.',
    DATE '1900-01-01',
    DATE '9999-12-31',
    'Y',
    'MANUAL',
    'MANUAL',
    'n.a.',
    TIMESTAMP '1900-01-01 00:00:00',
    TIMESTAMP '1900-01-01 00:00:00'
)
ON CONFLICT (customer_id) DO NOTHING;


INSERT INTO bl_3nf.ce_product_categories
(
    product_category_id,
    product_category_name,
    source_system,
    source_entity,
    source_id,
    insert_dt,
    update_dt
)
VALUES
(
    -1,
    'n.a.',
    'MANUAL',
    'MANUAL',
    'n.a.',
    TIMESTAMP '1900-01-01 00:00:00',
    TIMESTAMP '1900-01-01 00:00:00'
)
ON CONFLICT (product_category_id) DO NOTHING;


INSERT INTO bl_3nf.ce_product_subcategories
(
    product_subcategory_id,
    product_category_id,
    product_subcategory_name,
    source_system,
    source_entity,
    source_id,
    insert_dt,
    update_dt
)
VALUES
(
    -1,
    -1,
    'n.a.',
    'MANUAL',
    'MANUAL',
    'n.a.',
    TIMESTAMP '1900-01-01 00:00:00',
    TIMESTAMP '1900-01-01 00:00:00'
)
ON CONFLICT (product_subcategory_id) DO NOTHING;


INSERT INTO bl_3nf.ce_products
(
    product_id,
    product_subcategory_id,
    product_src_id,
    product_name,
    source_system,
    source_entity,
    source_id,
    insert_dt,
    update_dt
)
VALUES
(
    -1,
    -1,
    'n.a.',
    'n.a.',
    'MANUAL',
    'MANUAL',
    'n.a.',
    TIMESTAMP '1900-01-01 00:00:00',
    TIMESTAMP '1900-01-01 00:00:00'
)
ON CONFLICT (product_id) DO NOTHING;


INSERT INTO bl_3nf.ce_employees
(
    employee_id,
    employee_src_id,
    employee_name,
    source_system,
    source_entity,
    source_id,
    insert_dt,
    update_dt
)
VALUES
(
    -1,
    'n.a.',
    'n.a.',
    'MANUAL',
    'MANUAL',
    'n.a.',
    TIMESTAMP '1900-01-01 00:00:00',
    TIMESTAMP '1900-01-01 00:00:00'
)
ON CONFLICT (employee_id) DO NOTHING;


INSERT INTO bl_3nf.ce_ship_modes
(
    ship_mode_id,
    ship_mode_name,
    source_system,
    source_entity,
    source_id,
    insert_dt,
    update_dt
)
VALUES
(
    -1,
    'n.a.',
    'MANUAL',
    'MANUAL',
    'n.a.',
    TIMESTAMP '1900-01-01 00:00:00',
    TIMESTAMP '1900-01-01 00:00:00'
)
ON CONFLICT (ship_mode_id) DO NOTHING;


INSERT INTO bl_3nf.ce_payment_types
(
    payment_type_id,
    payment_type_name,
    source_system,
    source_entity,
    source_id,
    insert_dt,
    update_dt
)
VALUES
(
    -1,
    'n.a.',
    'MANUAL',
    'MANUAL',
    'n.a.',
    TIMESTAMP '1900-01-01 00:00:00',
    TIMESTAMP '1900-01-01 00:00:00'
)
ON CONFLICT (payment_type_id) DO NOTHING;


INSERT INTO bl_3nf.ce_orders
(
    order_id,
    order_src_id,
    customer_id,
    employee_id,
    ship_mode_id,
    order_dt,
    ship_dt,
    source_system,
    source_entity,
    source_id,
    insert_dt,
    update_dt
)
VALUES
(
    -1,
    'n.a.',
    -1,
    -1,
    -1,
    DATE '1900-01-01',
    DATE '1900-01-01',
    'MANUAL',
    'MANUAL',
    'n.a.',
    TIMESTAMP '1900-01-01 00:00:00',
    TIMESTAMP '1900-01-01 00:00:00'
)
ON CONFLICT (order_id) DO NOTHING;


INSERT INTO bl_3nf.ce_payments
(
    payment_id,
    payment_src_id,
    order_id,
    payment_type_id,
    source_system,
    source_entity,
    source_id,
    insert_dt,
    update_dt
)
VALUES
(
    -1,
    'n.a.',
    -1,
    -1,
    'MANUAL',
    'MANUAL',
    'n.a.',
    TIMESTAMP '1900-01-01 00:00:00',
    TIMESTAMP '1900-01-01 00:00:00'
)
ON CONFLICT (payment_id) DO NOTHING;


/* ============================================================
   2. LOAD COUNTRIES
   ============================================================ */

INSERT INTO bl_3nf.ce_countries
(
    country_name,
    source_system,
    source_entity,
    source_id
)
SELECT DISTINCT
    COALESCE(src.country, 'n.a.'),
    'SALES',
    'SRC_SALES',
    COALESCE(src.country, 'n.a.')
FROM
(
    SELECT country
    FROM sa_card_sales.src_card_sales

    UNION ALL

    SELECT country
    FROM sa_cash_sales.src_cash_sales
) AS src
WHERE NOT EXISTS
(
    SELECT 1
    FROM bl_3nf.ce_countries AS target
    WHERE target.source_system = 'SALES'
      AND target.source_entity = 'SRC_SALES'
      AND target.source_id = COALESCE(src.country, 'n.a.')
);


/* ============================================================
   3. LOAD REGIONS
   ============================================================ */

INSERT INTO bl_3nf.ce_regions
(
    country_id,
    region_name,
    source_system,
    source_entity,
    source_id
)
SELECT DISTINCT
    COALESCE(c.country_id, -1),
    COALESCE(src.region, 'n.a.'),
    'SALES',
    'SRC_SALES',
    COALESCE(src.country, 'n.a.') || '|' ||
    COALESCE(src.region, 'n.a.')
FROM
(
    SELECT country, region
    FROM sa_card_sales.src_card_sales

    UNION ALL

    SELECT country, region
    FROM sa_cash_sales.src_cash_sales
) AS src
LEFT JOIN bl_3nf.ce_countries AS c
    ON c.source_system = 'SALES'
   AND c.source_entity = 'SRC_SALES'
   AND c.source_id = COALESCE(src.country, 'n.a.')
WHERE NOT EXISTS
(
    SELECT 1
    FROM bl_3nf.ce_regions AS target
    WHERE target.source_system = 'SALES'
      AND target.source_entity = 'SRC_SALES'
      AND target.source_id =
          COALESCE(src.country, 'n.a.') || '|' ||
          COALESCE(src.region, 'n.a.')
);


/* ============================================================
   4. LOAD STATES
   ============================================================ */

INSERT INTO bl_3nf.ce_states
(
    region_id,
    state_name,
    source_system,
    source_entity,
    source_id
)
SELECT DISTINCT
    COALESCE(r.region_id, -1),
    COALESCE(src.state, 'n.a.'),
    'SALES',
    'SRC_SALES',
    COALESCE(src.country, 'n.a.') || '|' ||
    COALESCE(src.region, 'n.a.') || '|' ||
    COALESCE(src.state, 'n.a.')
FROM
(
    SELECT country, region, state
    FROM sa_card_sales.src_card_sales

    UNION ALL

    SELECT country, region, state
    FROM sa_cash_sales.src_cash_sales
) AS src
LEFT JOIN bl_3nf.ce_regions AS r
    ON r.source_system = 'SALES'
   AND r.source_entity = 'SRC_SALES'
   AND r.source_id =
       COALESCE(src.country, 'n.a.') || '|' ||
       COALESCE(src.region, 'n.a.')
WHERE NOT EXISTS
(
    SELECT 1
    FROM bl_3nf.ce_states AS target
    WHERE target.source_system = 'SALES'
      AND target.source_entity = 'SRC_SALES'
      AND target.source_id =
          COALESCE(src.country, 'n.a.') || '|' ||
          COALESCE(src.region, 'n.a.') || '|' ||
          COALESCE(src.state, 'n.a.')
);


/* ============================================================
   5. LOAD CITIES
   ============================================================ */

INSERT INTO bl_3nf.ce_cities
(
    state_id,
    city_name,
    source_system,
    source_entity,
    source_id
)
SELECT DISTINCT
    COALESCE(s.state_id, -1),
    COALESCE(src.city, 'n.a.'),
    'SALES',
    'SRC_SALES',
    COALESCE(src.country, 'n.a.') || '|' ||
    COALESCE(src.region, 'n.a.') || '|' ||
    COALESCE(src.state, 'n.a.') || '|' ||
    COALESCE(src.city, 'n.a.')
FROM
(
    SELECT country, region, state, city
    FROM sa_card_sales.src_card_sales

    UNION ALL

    SELECT country, region, state, city
    FROM sa_cash_sales.src_cash_sales
) AS src
LEFT JOIN bl_3nf.ce_states AS s
    ON s.source_system = 'SALES'
   AND s.source_entity = 'SRC_SALES'
   AND s.source_id =
       COALESCE(src.country, 'n.a.') || '|' ||
       COALESCE(src.region, 'n.a.') || '|' ||
       COALESCE(src.state, 'n.a.')
WHERE NOT EXISTS
(
    SELECT 1
    FROM bl_3nf.ce_cities AS target
    WHERE target.source_system = 'SALES'
      AND target.source_entity = 'SRC_SALES'
      AND target.source_id =
          COALESCE(src.country, 'n.a.') || '|' ||
          COALESCE(src.region, 'n.a.') || '|' ||
          COALESCE(src.state, 'n.a.') || '|' ||
          COALESCE(src.city, 'n.a.')
);


/* ============================================================
   6. LOAD ADDRESSES
   ============================================================ */

INSERT INTO bl_3nf.ce_addresses
(
    city_id,
    postal_code,
    source_system,
    source_entity,
    source_id
)
SELECT DISTINCT
    COALESCE(c.city_id, -1),
    COALESCE(src.postal_code, 'n.a.'),
    'SALES',
    'SRC_SALES',
    COALESCE(src.country, 'n.a.') || '|' ||
    COALESCE(src.region, 'n.a.') || '|' ||
    COALESCE(src.state, 'n.a.') || '|' ||
    COALESCE(src.city, 'n.a.') || '|' ||
    COALESCE(src.postal_code, 'n.a.')
FROM
(
    SELECT country, region, state, city, postal_code
    FROM sa_card_sales.src_card_sales

    UNION ALL

    SELECT country, region, state, city, postal_code
    FROM sa_cash_sales.src_cash_sales
) AS src
LEFT JOIN bl_3nf.ce_cities AS c
    ON c.source_system = 'SALES'
   AND c.source_entity = 'SRC_SALES'
   AND c.source_id =
       COALESCE(src.country, 'n.a.') || '|' ||
       COALESCE(src.region, 'n.a.') || '|' ||
       COALESCE(src.state, 'n.a.') || '|' ||
       COALESCE(src.city, 'n.a.')
WHERE NOT EXISTS
(
    SELECT 1
    FROM bl_3nf.ce_addresses AS target
    WHERE target.source_system = 'SALES'
      AND target.source_entity = 'SRC_SALES'
      AND target.source_id =
          COALESCE(src.country, 'n.a.') || '|' ||
          COALESCE(src.region, 'n.a.') || '|' ||
          COALESCE(src.state, 'n.a.') || '|' ||
          COALESCE(src.city, 'n.a.') || '|' ||
          COALESCE(src.postal_code, 'n.a.')
);


/* ============================================================
   7. LOAD CUSTOMER SEGMENTS
   ============================================================ */

INSERT INTO bl_3nf.ce_customer_segments
(
    customer_segment_name,
    source_system,
    source_entity,
    source_id
)
SELECT DISTINCT
    COALESCE(src.segment, 'n.a.'),
    'SALES',
    'SRC_SALES',
    COALESCE(src.segment, 'n.a.')
FROM
(
    SELECT segment
    FROM sa_card_sales.src_card_sales

    UNION ALL

    SELECT segment
    FROM sa_cash_sales.src_cash_sales
) AS src
WHERE NOT EXISTS
(
    SELECT 1
    FROM bl_3nf.ce_customer_segments AS target
    WHERE target.source_system = 'SALES'
      AND target.source_entity = 'SRC_SALES'
      AND target.source_id = COALESCE(src.segment, 'n.a.')
);


/* ============================================================
   8. LOAD CUSTOMERS SCD TYPE 2
   ============================================================ */

CALL bl_3nf.load_ce_customers_scd();


/* ============================================================
   9. LOAD PRODUCT CATEGORIES
   ============================================================ */

INSERT INTO bl_3nf.ce_product_categories
(
    product_category_name,
    source_system,
    source_entity,
    source_id
)
SELECT DISTINCT
    COALESCE(src.category, 'n.a.'),
    'SALES',
    'SRC_SALES',
    COALESCE(src.category, 'n.a.')
FROM
(
    SELECT category
    FROM sa_card_sales.src_card_sales

    UNION ALL

    SELECT category
    FROM sa_cash_sales.src_cash_sales
) AS src
WHERE NOT EXISTS
(
    SELECT 1
    FROM bl_3nf.ce_product_categories AS target
    WHERE target.source_system = 'SALES'
      AND target.source_entity = 'SRC_SALES'
      AND target.source_id = COALESCE(src.category, 'n.a.')
);


/* ============================================================
   10. LOAD PRODUCT SUBCATEGORIES
   ============================================================ */

INSERT INTO bl_3nf.ce_product_subcategories
(
    product_category_id,
    product_subcategory_name,
    source_system,
    source_entity,
    source_id
)
SELECT DISTINCT
    COALESCE(pc.product_category_id, -1),
    COALESCE(src.sub_category, 'n.a.'),
    'SALES',
    'SRC_SALES',
    COALESCE(src.category, 'n.a.') || '|' ||
    COALESCE(src.sub_category, 'n.a.')
FROM
(
    SELECT category, sub_category
    FROM sa_card_sales.src_card_sales

    UNION ALL

    SELECT category, sub_category
    FROM sa_cash_sales.src_cash_sales
) AS src
LEFT JOIN bl_3nf.ce_product_categories AS pc
    ON pc.source_system = 'SALES'
   AND pc.source_entity = 'SRC_SALES'
   AND pc.source_id = COALESCE(src.category, 'n.a.')
WHERE NOT EXISTS
(
    SELECT 1
    FROM bl_3nf.ce_product_subcategories AS target
    WHERE target.source_system = 'SALES'
      AND target.source_entity = 'SRC_SALES'
      AND target.source_id =
          COALESCE(src.category, 'n.a.') || '|' ||
          COALESCE(src.sub_category, 'n.a.')
);


/* ============================================================
   11. LOAD PRODUCTS
   ============================================================ */

INSERT INTO bl_3nf.ce_products
(
    product_subcategory_id,
    product_src_id,
    product_name,
    source_system,
    source_entity,
    source_id
)
SELECT DISTINCT
    COALESCE(ps.product_subcategory_id, -1),
    COALESCE(src.product_id, 'n.a.'),
    COALESCE(src.product_name, 'n.a.'),
    'SALES',
    'SRC_SALES',
    COALESCE(src.product_id, 'n.a.')
FROM
(
    SELECT
        product_id,
        category,
        sub_category,
        product_name
    FROM sa_card_sales.src_card_sales

    UNION ALL

    SELECT
        product_id,
        category,
        sub_category,
        product_name
    FROM sa_cash_sales.src_cash_sales
) AS src
LEFT JOIN bl_3nf.ce_product_subcategories AS ps
    ON ps.source_system = 'SALES'
   AND ps.source_entity = 'SRC_SALES'
   AND ps.source_id =
       COALESCE(src.category, 'n.a.') || '|' ||
       COALESCE(src.sub_category, 'n.a.')
WHERE NOT EXISTS
(
    SELECT 1
    FROM bl_3nf.ce_products AS target
    WHERE target.source_system = 'SALES'
      AND target.source_entity = 'SRC_SALES'
      AND target.source_id = COALESCE(src.product_id, 'n.a.')
);


/* ============================================================
   12. LOAD EMPLOYEES
   ============================================================ */

INSERT INTO bl_3nf.ce_employees
(
    employee_src_id,
    employee_name,
    source_system,
    source_entity,
    source_id
)
SELECT DISTINCT
    COALESCE(src.employee_id, 'n.a.'),
    COALESCE(src.employee_name, 'n.a.'),
    'SALES',
    'SRC_SALES',
    COALESCE(src.employee_id, 'n.a.')
FROM
(
    SELECT employee_id, employee_name
    FROM sa_card_sales.src_card_sales

    UNION ALL

    SELECT employee_id, employee_name
    FROM sa_cash_sales.src_cash_sales
) AS src
WHERE NOT EXISTS
(
    SELECT 1
    FROM bl_3nf.ce_employees AS target
    WHERE target.source_system = 'SALES'
      AND target.source_entity = 'SRC_SALES'
      AND target.source_id = COALESCE(src.employee_id, 'n.a.')
);


/* ============================================================
   13. LOAD SHIP MODES
   ============================================================ */

INSERT INTO bl_3nf.ce_ship_modes
(
    ship_mode_name,
    source_system,
    source_entity,
    source_id
)
SELECT DISTINCT
    COALESCE(src.ship_mode, 'n.a.'),
    'SALES',
    'SRC_SALES',
    COALESCE(src.ship_mode, 'n.a.')
FROM
(
    SELECT ship_mode
    FROM sa_card_sales.src_card_sales

    UNION ALL

    SELECT ship_mode
    FROM sa_cash_sales.src_cash_sales
) AS src
WHERE NOT EXISTS
(
    SELECT 1
    FROM bl_3nf.ce_ship_modes AS target
    WHERE target.source_system = 'SALES'
      AND target.source_entity = 'SRC_SALES'
      AND target.source_id = COALESCE(src.ship_mode, 'n.a.')
);


/* ============================================================
   14. LOAD PAYMENT TYPES
   ============================================================ */

INSERT INTO bl_3nf.ce_payment_types
(
    payment_type_name,
    source_system,
    source_entity,
    source_id
)
SELECT DISTINCT
    COALESCE(src.payment_type, 'n.a.'),
    'SALES',
    'SRC_SALES',
    COALESCE(src.payment_type, 'n.a.')
FROM
(
    SELECT payment_type
    FROM sa_card_sales.src_card_sales

    UNION ALL

    SELECT payment_type
    FROM sa_cash_sales.src_cash_sales
) AS src
WHERE NOT EXISTS
(
    SELECT 1
    FROM bl_3nf.ce_payment_types AS target
    WHERE target.source_system = 'SALES'
      AND target.source_entity = 'SRC_SALES'
      AND target.source_id = COALESCE(src.payment_type, 'n.a.')
);


/* ============================================================
   15. LOAD ORDERS
   ============================================================ */

INSERT INTO bl_3nf.ce_orders
(
    order_src_id,
    customer_id,
    employee_id,
    ship_mode_id,
    order_dt,
    ship_dt,
    source_system,
    source_entity,
    source_id
)
SELECT
    src.order_id,
    COALESCE(cust.customer_id, -1),
    COALESCE(emp.employee_id, -1),
    COALESCE(sm.ship_mode_id, -1),
    src.order_date,
    src.ship_date,
    'SALES',
    'SRC_SALES',
    src.order_id
FROM
(
    SELECT DISTINCT
        order_id,
        customer_id,
        employee_id,
        ship_mode,
        order_date,
        ship_date
    FROM
    (
        SELECT
            order_id,
            customer_id,
            employee_id,
            ship_mode,
            order_date,
            ship_date
        FROM sa_card_sales.src_card_sales

        UNION ALL

        SELECT
            order_id,
            customer_id,
            employee_id,
            ship_mode,
            order_date,
            ship_date
        FROM sa_cash_sales.src_cash_sales
    ) AS combined_src
) AS src

LEFT JOIN bl_3nf.ce_customers_scd AS cust
    ON cust.source_system = 'SALES'
   AND cust.source_entity = 'SRC_SALES'
   AND cust.source_id = COALESCE(src.customer_id, 'n.a.')
   AND cust.is_active = 'Y'

LEFT JOIN bl_3nf.ce_employees AS emp
    ON emp.source_system = 'SALES'
   AND emp.source_entity = 'SRC_SALES'
   AND emp.source_id = COALESCE(src.employee_id, 'n.a.')

LEFT JOIN bl_3nf.ce_ship_modes AS sm
    ON sm.source_system = 'SALES'
   AND sm.source_entity = 'SRC_SALES'
   AND sm.source_id = COALESCE(src.ship_mode, 'n.a.')

WHERE NOT EXISTS
(
    SELECT 1
    FROM bl_3nf.ce_orders AS target
    WHERE target.source_system = 'SALES'
      AND target.source_entity = 'SRC_SALES'
      AND target.source_id = src.order_id
);


/* ============================================================
   16. LOAD ORDER ITEMS
   ============================================================ */

INSERT INTO bl_3nf.ce_order_items
(
    order_id,
    product_id,
    sales_amount,
    quantity,
    discount_rate,
    profit_amount,
    is_returned,
    source_system,
    source_entity,
    source_id
)
SELECT
    COALESCE(o.order_id, -1),
    COALESCE(p.product_id, -1),
    src.sales,
    src.quantity,
    src.discount,
    src.profit,
    CASE
        WHEN src.returned = 'Yes' THEN 'Y'
        WHEN src.returned = 'No' THEN 'N'
        ELSE NULL
    END,
    'SALES',
    'SRC_SALES',
    src.payment_id
FROM
(
    SELECT
        payment_id,
        order_id,
        product_id,
        sales,
        quantity,
        discount,
        profit,
        returned
    FROM sa_card_sales.src_card_sales

    UNION ALL

    SELECT
        payment_id,
        order_id,
        product_id,
        sales,
        quantity,
        discount,
        profit,
        returned
    FROM sa_cash_sales.src_cash_sales
) AS src

LEFT JOIN bl_3nf.ce_orders AS o
    ON o.source_system = 'SALES'
   AND o.source_entity = 'SRC_SALES'
   AND o.source_id = src.order_id

LEFT JOIN bl_3nf.ce_products AS p
    ON p.source_system = 'SALES'
   AND p.source_entity = 'SRC_SALES'
   AND p.source_id = src.product_id

WHERE NOT EXISTS
(
    SELECT 1
    FROM bl_3nf.ce_order_items AS target
    WHERE target.source_system = 'SALES'
      AND target.source_entity = 'SRC_SALES'
      AND target.source_id = src.payment_id
);


/* ============================================================
   17. LOAD PAYMENTS
   ============================================================ */

INSERT INTO bl_3nf.ce_payments
(
    payment_src_id,
    order_id,
    payment_type_id,
    source_system,
    source_entity,
    source_id
)
SELECT
    src.payment_id,
    COALESCE(o.order_id, -1),
    COALESCE(pt.payment_type_id, -1),
    'SALES',
    'SRC_SALES',
    src.payment_id
FROM
(
    SELECT
        payment_id,
        order_id,
        payment_type
    FROM sa_card_sales.src_card_sales

    UNION ALL

    SELECT
        payment_id,
        order_id,
        payment_type
    FROM sa_cash_sales.src_cash_sales
) AS src

LEFT JOIN bl_3nf.ce_orders AS o
    ON o.source_system = 'SALES'
   AND o.source_entity = 'SRC_SALES'
   AND o.source_id = src.order_id

LEFT JOIN bl_3nf.ce_payment_types AS pt
    ON pt.source_system = 'SALES'
   AND pt.source_entity = 'SRC_SALES'
   AND pt.source_id = COALESCE(src.payment_type, 'n.a.')

WHERE NOT EXISTS
(
    SELECT 1
    FROM bl_3nf.ce_payments AS target
    WHERE target.source_system = 'SALES'
      AND target.source_entity = 'SRC_SALES'
      AND target.source_id = src.payment_id
);


/* ============================================================
   END OF DATA LOAD
   ============================================================ */

COMMIT;
