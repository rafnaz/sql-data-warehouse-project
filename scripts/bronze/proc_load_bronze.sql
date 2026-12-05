/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze) [PostgreSQL]
===============================================================================
Script Purpose:
    This procedure loads data into the 'bronze' schema from external CSV files.
    It performs the following actions:
      - Truncates each bronze table before loading data (idempotent reload).
      - Uses server-side SQL COPY to load data from CSV files into bronze tables.
      - Logs progress, individual load durations, total batch duration, and errors.

Parameters:
    None.
    This procedure does not accept any parameters or return any values.

Usage Example:
    CALL bronze.load_bronze();
===============================================================================
*/
CREATE OR REPLACE PROCEDURE bronze.load_bronze()
LANGUAGE plpgsql
AS $$
DECLARE
    v_start_time       TIMESTAMP;
    v_end_time         TIMESTAMP;
    v_batch_start_time TIMESTAMP;
    v_batch_end_time   TIMESTAMP;
    v_err_state        TEXT;
    v_err_msg          TEXT;
    v_err_detail       TEXT;
BEGIN
    v_batch_start_time := clock_timestamp();
    RAISE NOTICE '================================================';
    RAISE NOTICE 'Loading Bronze Layer';
    RAISE NOTICE '================================================';

    RAISE NOTICE '------------------------------------------------';
    RAISE NOTICE 'Loading CRM Tables';
    RAISE NOTICE '------------------------------------------------';

    -- 1. bronze.crm_cust_info
    v_start_time := clock_timestamp();
    RAISE NOTICE '>> Truncating Table: bronze.crm_cust_info';
    TRUNCATE TABLE bronze.crm_cust_info;

    RAISE NOTICE '>> Inserting Data Into: bronze.crm_cust_info';
    COPY bronze.crm_cust_info (
        cst_id,
        cst_key,
        cst_firstname,
        cst_lastname,
        cst_marital_status,
        cst_gndr,
        cst_create_date
    )
    FROM '/home/lenovo/rafnas/SQL/sql-data-warehouse-project-Barra-refer/datasets/source_crm/cust_info.csv'
    WITH (
        FORMAT csv,
        HEADER true,
        DELIMITER ',',
        NULL ''
    );

    v_end_time := clock_timestamp();
    RAISE NOTICE '>> Load Duration: % seconds', ROUND(EXTRACT(EPOCH FROM (v_end_time - v_start_time)))::INT;
    RAISE NOTICE '>> -------------';

    -- 2. bronze.crm_prd_info
    v_start_time := clock_timestamp();
    RAISE NOTICE '>> Truncating Table: bronze.crm_prd_info';
    TRUNCATE TABLE bronze.crm_prd_info;

    RAISE NOTICE '>> Inserting Data Into: bronze.crm_prd_info';
    COPY bronze.crm_prd_info (
        prd_id,
        prd_key,
        prd_nm,
        prd_cost,
        prd_line,
        prd_start_dt,
        prd_end_dt
    )
    FROM '/home/lenovo/rafnas/SQL/sql-data-warehouse-project-Barra-refer/datasets/source_crm/prd_info.csv'
    WITH (
        FORMAT csv,
        HEADER true,
        DELIMITER ',',
        NULL ''
    );

    v_end_time := clock_timestamp();
    RAISE NOTICE '>> Load Duration: % seconds', ROUND(EXTRACT(EPOCH FROM (v_end_time - v_start_time)))::INT;
    RAISE NOTICE '>> -------------';

    -- 3. bronze.crm_sales_details
    v_start_time := clock_timestamp();
    RAISE NOTICE '>> Truncating Table: bronze.crm_sales_details';
    TRUNCATE TABLE bronze.crm_sales_details;

    RAISE NOTICE '>> Inserting Data Into: bronze.crm_sales_details';
    COPY bronze.crm_sales_details (
        sls_ord_num,
        sls_prd_key,
        sls_cust_id,
        sls_order_dt,
        sls_ship_dt,
        sls_due_dt,
        sls_sales,
        sls_quantity,
        sls_price
    )
    FROM '/home/lenovo/rafnas/SQL/sql-data-warehouse-project-Barra-refer/datasets/source_crm/sales_details.csv'
    WITH (
        FORMAT csv,
        HEADER true,
        DELIMITER ',',
        NULL ''
    );

    v_end_time := clock_timestamp();
    RAISE NOTICE '>> Load Duration: % seconds', ROUND(EXTRACT(EPOCH FROM (v_end_time - v_start_time)))::INT;
    RAISE NOTICE '>> -------------';

    RAISE NOTICE '------------------------------------------------';
    RAISE NOTICE 'Loading ERP Tables';
    RAISE NOTICE '------------------------------------------------';

    -- 4. bronze.erp_loc_a101
    v_start_time := clock_timestamp();
    RAISE NOTICE '>> Truncating Table: bronze.erp_loc_a101';
    TRUNCATE TABLE bronze.erp_loc_a101;

    RAISE NOTICE '>> Inserting Data Into: bronze.erp_loc_a101';
    COPY bronze.erp_loc_a101 (
        cid,
        cntry
    )
    FROM '/home/lenovo/rafnas/SQL/sql-data-warehouse-project-Barra-refer/datasets/source_erp/LOC_A101.csv'
    WITH (
        FORMAT csv,
        HEADER true,
        DELIMITER ',',
        NULL ''
    );

    v_end_time := clock_timestamp();
    RAISE NOTICE '>> Load Duration: % seconds', ROUND(EXTRACT(EPOCH FROM (v_end_time - v_start_time)))::INT;
    RAISE NOTICE '>> -------------';

    -- 5. bronze.erp_cust_az12
    v_start_time := clock_timestamp();
    RAISE NOTICE '>> Truncating Table: bronze.erp_cust_az12';
    TRUNCATE TABLE bronze.erp_cust_az12;

    RAISE NOTICE '>> Inserting Data Into: bronze.erp_cust_az12';
    COPY bronze.erp_cust_az12 (
        cid,
        bdate,
        gen
    )
    FROM '/home/lenovo/rafnas/SQL/sql-data-warehouse-project-Barra-refer/datasets/source_erp/CUST_AZ12.csv'
    WITH (
        FORMAT csv,
        HEADER true,
        DELIMITER ',',
        NULL ''
    );

    v_end_time := clock_timestamp();
    RAISE NOTICE '>> Load Duration: % seconds', ROUND(EXTRACT(EPOCH FROM (v_end_time - v_start_time)))::INT;
    RAISE NOTICE '>> -------------';

    -- 6. bronze.erp_px_cat_g1v2
    v_start_time := clock_timestamp();
    RAISE NOTICE '>> Truncating Table: bronze.erp_px_cat_g1v2';
    TRUNCATE TABLE bronze.erp_px_cat_g1v2;

    RAISE NOTICE '>> Inserting Data Into: bronze.erp_px_cat_g1v2';
    COPY bronze.erp_px_cat_g1v2 (
        id,
        cat,
        subcat,
        maintenance
    )
    FROM '/home/lenovo/rafnas/SQL/sql-data-warehouse-project-Barra-refer/datasets/source_erp/PX_CAT_G1V2.csv'
    WITH (
        FORMAT csv,
        HEADER true,
        DELIMITER ',',
        NULL ''
    );

    v_end_time := clock_timestamp();
    RAISE NOTICE '>> Load Duration: % seconds', ROUND(EXTRACT(EPOCH FROM (v_end_time - v_start_time)))::INT;
    RAISE NOTICE '>> -------------';

    v_batch_end_time := clock_timestamp();
    RAISE NOTICE '==========================================';
    RAISE NOTICE 'Loading Bronze Layer is Completed';
    RAISE NOTICE '   - Total Load Duration: % seconds', ROUND(EXTRACT(EPOCH FROM (v_batch_end_time - v_batch_start_time)))::INT;
    RAISE NOTICE '==========================================';

EXCEPTION
    WHEN OTHERS THEN
        GET STACKED DIAGNOSTICS
            v_err_state  = RETURNED_SQLSTATE,
            v_err_msg    = MESSAGE_TEXT,
            v_err_detail = PG_EXCEPTION_DETAIL;

        RAISE NOTICE '==========================================';
        RAISE NOTICE 'ERROR OCCURED DURING LOADING BRONZE LAYER';
        RAISE NOTICE 'Error Message: %', v_err_msg;
        RAISE NOTICE 'Error SQLSTATE: %', v_err_state;
        RAISE NOTICE 'Error Detail: %', COALESCE(v_err_detail, 'N/A');
        RAISE NOTICE '==========================================';
        RAISE;
END;
$$;
