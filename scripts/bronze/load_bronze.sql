/*
===============================================================================
Load Bronze Layer (Full Load)
===============================================================================
Purpose:
    Loads raw CRM and ERP data from CSV files into the Bronze tables.

Load Method:
    Full Load (Truncate and Insert)

    TRUNCATE TABLE removes existing records while preserving the table
    structure, preventing duplicates from accumulating across loads.

    BULK INSERT imports all records from the source CSV files.

    SELECT COUNT(*) checks the number of records loaded.

Warning:
    Existing records are removed before each load.
===============================================================================
*/

USE DataWarehouse;
GO

-- =============================================================================
-- CRM Source Tables
-- =============================================================================

-- Customer Information
TRUNCATE TABLE bronze.crm_cust_info;

BULK INSERT bronze.crm_cust_info
FROM 'C:\Users\alyss\OneDrive\Documents\GitHub\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    TABLOCK
);

SELECT COUNT(*) FROM bronze.crm_cust_info;


-- Product Information
TRUNCATE TABLE bronze.crm_prd_info;

BULK INSERT bronze.crm_prd_info
FROM 'C:\Users\alyss\OneDrive\Documents\GitHub\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    TABLOCK
);

SELECT COUNT(*) FROM bronze.crm_prd_info;


-- Sales Details
TRUNCATE TABLE bronze.crm_sales_details;

BULK INSERT bronze.crm_sales_details
FROM 'C:\Users\alyss\OneDrive\Documents\GitHub\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    TABLOCK
);

SELECT COUNT(*) FROM bronze.crm_sales_details;


-- =============================================================================
-- ERP Source Tables
-- =============================================================================

-- Customer Demographics
TRUNCATE TABLE bronze.erp_cust_az12;

BULK INSERT bronze.erp_cust_az12
FROM 'C:\Users\alyss\OneDrive\Documents\GitHub\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    TABLOCK
);

SELECT COUNT(*) FROM bronze.erp_cust_az12;


-- Customer Location
TRUNCATE TABLE bronze.erp_loc_a101;

BULK INSERT bronze.erp_loc_a101
FROM 'C:\Users\alyss\OneDrive\Documents\GitHub\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    TABLOCK
);

SELECT COUNT(*) FROM bronze.erp_loc_a101;


-- Product Categories
TRUNCATE TABLE bronze.erp_px_cat_g1v2;

BULK INSERT bronze.erp_px_cat_g1v2
FROM 'C:\Users\alyss\OneDrive\Documents\GitHub\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    TABLOCK
);

SELECT COUNT(*) FROM bronze.erp_px_cat_g1v2;
