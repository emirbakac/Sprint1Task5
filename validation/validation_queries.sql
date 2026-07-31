/* ============================================================
   SPRINT 1 - TASK 5
   BL_3NF VALIDATION QUERIES
   PostgreSQL 15
   ============================================================ */


/* ============================================================
   1. TABLE ROW COUNTS
   ============================================================ */

SELECT 'ce_countries' AS table_name, COUNT(*) AS row_count
FROM bl_3nf.ce_countries

UNION ALL

SELECT 'ce_regions', COUNT(*)
FROM bl_3nf.ce_regions

UNION ALL

SELECT 'ce_states', COUNT(*)
FROM bl_3nf.ce_states

UNION ALL

SELECT 'ce_cities', COUNT(*)
FROM bl_3nf.ce_cities

UNION ALL

SELECT 'ce_addresses', COUNT(*)
FROM bl_3nf.ce_addresses

UNION ALL

SELECT 'ce_customer_segments', COUNT(*)
FROM bl_3nf.ce_customer_segments

UNION ALL

SELECT 'ce_customers_scd', COUNT(*)
FROM bl_3nf.ce_customers_scd

UNION ALL

SELECT 'ce_product_categories', COUNT(*)
FROM bl_3nf.ce_product_categories

UNION ALL

SELECT 'ce_product_subcategories', COUNT(*)
FROM bl_3nf.ce_product_subcategories

UNION ALL

SELECT 'ce_products', COUNT(*)
FROM bl_3nf.ce_products

UNION ALL

SELECT 'ce_employees', COUNT(*)
FROM bl_3nf.ce_employees

UNION ALL

SELECT 'ce_ship_modes', COUNT(*)
FROM bl_3nf.ce_ship_modes

UNION ALL

SELECT 'ce_payment_types', COUNT(*)
FROM bl_3nf.ce_payment_types

UNION ALL

SELECT 'ce_orders', COUNT(*)
FROM bl_3nf.ce_orders

UNION ALL

SELECT 'ce_order_items', COUNT(*)
FROM bl_3nf.ce_order_items

UNION ALL

SELECT 'ce_payments', COUNT(*)
FROM bl_3nf.ce_payments

ORDER BY table_name;


/* ============================================================
   2. SOURCE AND TARGET ROW COUNT COMPARISON
   ============================================================ */

SELECT
    (
        SELECT COUNT(*)
        FROM
        (
            SELECT payment_id
            FROM sa_card_sales.src_card_sales

            UNION ALL

            SELECT payment_id
            FROM sa_cash_sales.src_cash_sales
        ) AS src
    ) AS source_rows,

    (
        SELECT COUNT(*)
        FROM bl_3nf.ce_order_items
    ) AS order_item_rows,

    (
        SELECT COUNT(*)
        FROM bl_3nf.ce_payments
        WHERE payment_id <> -1
    ) AS payment_rows;


SELECT
    (
        SELECT COUNT(DISTINCT order_id)
        FROM
        (
            SELECT order_id
            FROM sa_card_sales.src_card_sales

            UNION ALL

            SELECT order_id
            FROM sa_cash_sales.src_cash_sales
        ) AS src
    ) AS source_distinct_orders,

    (
        SELECT COUNT(*)
        FROM bl_3nf.ce_orders
        WHERE order_id <> -1
    ) AS target_orders;


/* ============================================================
   3. DEFAULT ROW VALIDATION
   ============================================================ */

SELECT 'ce_countries' AS table_name, COUNT(*) AS default_row_count
FROM bl_3nf.ce_countries
WHERE country_id = -1

UNION ALL

SELECT 'ce_regions', COUNT(*)
FROM bl_3nf.ce_regions
WHERE region_id = -1

UNION ALL

SELECT 'ce_states', COUNT(*)
FROM bl_3nf.ce_states
WHERE state_id = -1

UNION ALL

SELECT 'ce_cities', COUNT(*)
FROM bl_3nf.ce_cities
WHERE city_id = -1

UNION ALL

SELECT 'ce_addresses', COUNT(*)
FROM bl_3nf.ce_addresses
WHERE address_id = -1

UNION ALL

SELECT 'ce_customer_segments', COUNT(*)
FROM bl_3nf.ce_customer_segments
WHERE customer_segment_id = -1

UNION ALL

SELECT 'ce_customers_scd', COUNT(*)
FROM bl_3nf.ce_customers_scd
WHERE customer_id = -1

UNION ALL

SELECT 'ce_product_categories', COUNT(*)
FROM bl_3nf.ce_product_categories
WHERE product_category_id = -1

UNION ALL

SELECT 'ce_product_subcategories', COUNT(*)
FROM bl_3nf.ce_product_subcategories
WHERE product_subcategory_id = -1

UNION ALL

SELECT 'ce_products', COUNT(*)
FROM bl_3nf.ce_products
WHERE product_id = -1

UNION ALL

SELECT 'ce_employees', COUNT(*)
FROM bl_3nf.ce_employees
WHERE employee_id = -1

UNION ALL

SELECT 'ce_ship_modes', COUNT(*)
FROM bl_3nf.ce_ship_modes
WHERE ship_mode_id = -1

UNION ALL

SELECT 'ce_payment_types', COUNT(*)
FROM bl_3nf.ce_payment_types
WHERE payment_type_id = -1

UNION ALL

SELECT 'ce_orders', COUNT(*)
FROM bl_3nf.ce_orders
WHERE order_id = -1

UNION ALL

SELECT 'ce_payments', COUNT(*)
FROM bl_3nf.ce_payments
WHERE payment_id = -1

ORDER BY table_name;


/* ============================================================
   4. FOREIGN KEY LOOKUP VALIDATION
   ============================================================ */

SELECT
    COUNT(*) FILTER
    (
        WHERE customer_id = -1
          AND order_id <> -1
    ) AS unmatched_customers,

    COUNT(*) FILTER
    (
        WHERE employee_id = -1
          AND order_id <> -1
    ) AS unmatched_employees,

    COUNT(*) FILTER
    (
        WHERE ship_mode_id = -1
          AND order_id <> -1
    ) AS unmatched_ship_modes
FROM bl_3nf.ce_orders;


SELECT
    COUNT(*) FILTER
    (
        WHERE order_id = -1
    ) AS unmatched_orders,

    COUNT(*) FILTER
    (
        WHERE product_id = -1
    ) AS unmatched_products
FROM bl_3nf.ce_order_items;


SELECT
    COUNT(*) FILTER
    (
        WHERE order_id = -1
          AND payment_id <> -1
    ) AS unmatched_orders,

    COUNT(*) FILTER
    (
        WHERE payment_type_id = -1
          AND payment_id <> -1
    ) AS unmatched_payment_types
FROM bl_3nf.ce_payments;


/* ============================================================
   5. DUPLICATE BUSINESS KEY VALIDATION
   ============================================================ */

SELECT
    source_system,
    source_entity,
    source_id,
    COUNT(*) AS duplicate_count
FROM bl_3nf.ce_orders
GROUP BY
    source_system,
    source_entity,
    source_id
HAVING COUNT(*) > 1;


SELECT
    source_system,
    source_entity,
    source_id,
    COUNT(*) AS duplicate_count
FROM bl_3nf.ce_order_items
GROUP BY
    source_system,
    source_entity,
    source_id
HAVING COUNT(*) > 1;


SELECT
    source_system,
    source_entity,
    source_id,
    COUNT(*) AS duplicate_count
FROM bl_3nf.ce_payments
GROUP BY
    source_system,
    source_entity,
    source_id
HAVING COUNT(*) > 1;


/* ============================================================
   6. SCD TYPE 2 VALIDATION
   ============================================================ */

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) FILTER
    (
        WHERE is_active = 'Y'
    ) AS active_rows,
    COUNT(*) FILTER
    (
        WHERE is_active = 'N'
    ) AS historical_rows
FROM bl_3nf.ce_customers_scd;


SELECT
    source_id,
    COUNT(*) AS active_version_count
FROM bl_3nf.ce_customers_scd
WHERE is_active = 'Y'
  AND customer_id <> -1
GROUP BY source_id
HAVING COUNT(*) > 1;


SELECT
    source_id,
    start_dt,
    COUNT(*) AS duplicate_version_count
FROM bl_3nf.ce_customers_scd
GROUP BY
    source_id,
    start_dt
HAVING COUNT(*) > 1;


/* ============================================================
   7. RETURNED VALUE DISTRIBUTION
   ============================================================ */

SELECT
    is_returned,
    COUNT(*) AS row_count
FROM bl_3nf.ce_order_items
GROUP BY is_returned
ORDER BY is_returned;


/* ============================================================
   8. PAYMENT TYPE DISTRIBUTION
   ============================================================ */

SELECT
    pt.payment_type_name,
    COUNT(*) AS payment_count
FROM bl_3nf.ce_payments AS p
LEFT JOIN bl_3nf.ce_payment_types AS pt
    ON p.payment_type_id = pt.payment_type_id
WHERE p.payment_id <> -1
GROUP BY pt.payment_type_name
ORDER BY pt.payment_type_name;


/* ============================================================
   END OF VALIDATION SCRIPT
   ============================================================ */
