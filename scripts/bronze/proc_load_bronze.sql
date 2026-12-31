/*

Stored Procedure: Load Bronze Layer (Source -> Bronze)
=======================================================================

Parameters:
  None.
  This stored procedure does not accept any parameters or return any values
*/

CALL bronze.load_bronze()

CREATE OR REPLACE PROCEDURE bronze.load_bronze() 
LANGUAGE plpgsql AS 
$$

DECLARE 
    start_time TIMESTAMP; 
    end_time TIMESTAMP;
BEGIN
    BEGIN

        RAISE NOTICE '================================================';
        RAISE NOTICE 'Loading Bronze Layer';
        RAISE NOTICE '================================================';

        RAISE NOTICE '------------------------------------------------';
        RAISE NOTICE 'Loading CRM Tables';
        RAISE NOTICE '------------------------------------------------';

        start_time := CLOCK_TIMESTAMP();
        TRUNCATE TABLE bronze.crm_cust_info;

        COPY bronze.crm_cust_info
        FROM 'C:\Users\Dell\Desktop\sql_power_bi\sql\sql-DataWarehouse-project\datasets\source_crm\cust_info.csv'
        WITH (
            FORMAT CSV,
            HEADER TRUE
        );
        end_time := CLOCK_TIMESTAMP();
        RAISE NOTICE '>> Load duration: % seconds',
            EXTRACT(EPOCH FROM (end_time - start_time));

        start_time := CLOCK_TIMESTAMP();
        TRUNCATE TABLE bronze.crm_prd_info;

        COPY bronze.crm_prd_info
        FROM 'C:\Users\Dell\Desktop\sql_power_bi\sql\sql-DataWarehouse-project\datasets\source_crm\prd_info.csv'
        WITH (
            FORMAT CSV,
            HEADER TRUE
        );
        end_time := CLOCK_TIMESTAMP();
        RAISE NOTICE '>> Load duration: % seconds',
            EXTRACT(EPOCH FROM (end_time - start_time));

        start_time := CLOCK_TIMESTAMP();
        TRUNCATE TABLE bronze.crm_sales_details;

        COPY bronze.crm_sales_details
        FROM 'C:\Users\Dell\Desktop\sql_power_bi\sql\sql-DataWarehouse-project\datasets\source_crm\sales_details.csv'
        WITH (
            FORMAT CSV,
            HEADER TRUE
        );
        end_time := CLOCK_TIMESTAMP();
        RAISE NOTICE '>> Load duration: % seconds',
            EXTRACT(EPOCH FROM (end_time - start_time));   

        RAISE NOTICE '------------------------------------------------';
        RAISE NOTICE 'Loading ERP Tables';
        RAISE NOTICE '------------------------------------------------';

        start_time := CLOCK_TIMESTAMP();
        TRUNCATE TABLE bronze.erp_loc_a101;

        COPY bronze.erp_loc_a101
        FROM 'C:\Users\Dell\Desktop\sql_power_bi\sql\sql-DataWarehouse-project\datasets\source_erp\loc_a101.csv'
        WITH (
            FORMAT CSV,
            HEADER TRUE
        );
        end_time := CLOCK_TIMESTAMP();
                RAISE NOTICE '>> Load duration: % seconds',
                    EXTRACT(EPOCH FROM (end_time - start_time));

        start_time := CLOCK_TIMESTAMP();
        TRUNCATE TABLE bronze.erp_cust_az12;

        COPY bronze.erp_cust_az12
        FROM 'C:\Users\Dell\Desktop\sql_power_bi\sql\sql-DataWarehouse-project\datasets\source_erp\cust_az12.csv'
        WITH (
            FORMAT CSV,
            HEADER TRUE
        );
        end_time := CLOCK_TIMESTAMP();
        RAISE NOTICE '>> Load duration: % seconds',
            EXTRACT(EPOCH FROM (end_time - start_time));

        start_time := CLOCK_TIMESTAMP();
        TRUNCATE TABLE bronze.erp_px_cat_g1v2;

        COPY bronze.erp_px_cat_g1v2
        FROM 'C:\Users\Dell\Desktop\sql_power_bi\sql\sql-DataWarehouse-project\datasets\source_erp\px_cat_g1v2.csv'
        WITH (
            FORMAT CSV,
            HEADER TRUE
        );
        end_time := CLOCK_TIMESTAMP();
        RAISE NOTICE '>> Load duration: % seconds',
            EXTRACT(EPOCH FROM (end_time - start_time));

    EXCEPTION
        WHEN OTHERS THEN
        
        RAISE NOTICE 'ERROR OCCURED DURING LOADING LAYER %' , SQLERRM;
    
    END;

END;
$$;
