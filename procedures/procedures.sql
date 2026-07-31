/* ============================================================
   SPRINT 1 - TASK 5
   BL_3NF PROCEDURES
   PostgreSQL 15
   ============================================================ */


/* ============================================================
   LOAD CE_CUSTOMERS_SCD
   SCD TYPE 2 PROCEDURE
   ============================================================ */

CREATE OR REPLACE PROCEDURE bl_3nf.load_ce_customers_scd()
LANGUAGE plpgsql
AS $$
BEGIN

    /* --------------------------------------------------------
       1. Build the current customer snapshot
       -------------------------------------------------------- */

    DROP TABLE IF EXISTS tmp_current_customers;

    CREATE TEMP TABLE tmp_current_customers
    ON COMMIT DROP
    AS
    WITH combined_src AS
    (
        SELECT
            payment_id,
            order_id,
            order_date,
            customer_id,
            customer_name,
            segment,
            country,
            region,
            state,
            city,
            postal_code
        FROM sa_card_sales.src_card_sales

        UNION ALL

        SELECT
            payment_id,
            order_id,
            order_date,
            customer_id,
            customer_name,
            segment,
            country,
            region,
            state,
            city,
            postal_code
        FROM sa_cash_sales.src_cash_sales
    ),
    ranked_customers AS
    (
        SELECT
            *,
            ROW_NUMBER() OVER
            (
                PARTITION BY customer_id
                ORDER BY
                    order_date DESC NULLS LAST,
                    order_id DESC NULLS LAST,
                    payment_id DESC
            ) AS rn
        FROM combined_src
    )
    SELECT
        COALESCE(src.customer_id, 'n.a.') AS source_id,
        COALESCE(src.customer_name, 'n.a.') AS customer_name,
        COALESCE(seg.customer_segment_id, -1) AS customer_segment_id,
        COALESCE(addr.address_id, -1) AS address_id
    FROM ranked_customers AS src

    LEFT JOIN bl_3nf.ce_customer_segments AS seg
        ON seg.source_system = 'SALES'
       AND seg.source_entity = 'SRC_SALES'
       AND seg.source_id = COALESCE(src.segment, 'n.a.')

    LEFT JOIN bl_3nf.ce_addresses AS addr
        ON addr.source_system = 'SALES'
       AND addr.source_entity = 'SRC_SALES'
       AND addr.source_id =
           COALESCE(src.country, 'n.a.') || '|' ||
           COALESCE(src.region, 'n.a.') || '|' ||
           COALESCE(src.state, 'n.a.') || '|' ||
           COALESCE(src.city, 'n.a.') || '|' ||
           COALESCE(src.postal_code, 'n.a.')

    WHERE src.rn = 1;


    /* --------------------------------------------------------
       2. Close changed active customer versions
       -------------------------------------------------------- */

    UPDATE bl_3nf.ce_customers_scd AS target
    SET
        end_dt = CURRENT_DATE - 1,
        is_active = 'N',
        update_dt = CURRENT_TIMESTAMP
    FROM tmp_current_customers AS src
    WHERE target.source_system = 'SALES'
      AND target.source_entity = 'SRC_SALES'
      AND target.source_id = src.source_id
      AND target.is_active = 'Y'
      AND target.customer_id <> -1
      AND
      (
          target.customer_name
              IS DISTINCT FROM src.customer_name

          OR target.customer_segment_id
              IS DISTINCT FROM src.customer_segment_id

          OR target.address_id
              IS DISTINCT FROM src.address_id
      );


    /* --------------------------------------------------------
       3. Insert new or changed active customer versions
       -------------------------------------------------------- */

    INSERT INTO bl_3nf.ce_customers_scd
    (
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
    SELECT
        src.customer_segment_id,
        src.address_id,
        src.customer_name,
        CURRENT_DATE,
        DATE '9999-12-31',
        'Y',
        'SALES',
        'SRC_SALES',
        src.source_id,
        CURRENT_TIMESTAMP,
        CURRENT_TIMESTAMP
    FROM tmp_current_customers AS src
    WHERE NOT EXISTS
    (
        SELECT 1
        FROM bl_3nf.ce_customers_scd AS target
        WHERE target.source_system = 'SALES'
          AND target.source_entity = 'SRC_SALES'
          AND target.source_id = src.source_id
          AND target.is_active = 'Y'
    );

END;
$$;


/* ============================================================
   END OF PROCEDURES SCRIPT
   ============================================================ */
