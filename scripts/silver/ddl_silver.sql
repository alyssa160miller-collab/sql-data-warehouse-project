/*
===============================================================================
DDL Script: Create Silver Tables
===============================================================================
Purpose:
    Creates tables in the Silver schema for storing cleaned and
    transformed CRM and ERP data from the Bronze layer.

    DROP TABLE IF EXISTS allows the script to be rerun without
    errors by removing existing tables before recreating them.

Warning:
    Running this script removes existing Silver tables and their data.
===============================================================================
*/

USE DataWarehouse;
GO

-- =============================================================================
-- CRM Source Tables
-- =============================================================================

-- Customer Information
DROP TABLE IF EXISTS silver.crm_cust_info;
GO

CREATE TABLE silver.crm_cust_info (
    cst_id             INT,
    cst_key            NVARCHAR(50),
    cst_firstname      NVARCHAR(50),
    cst_lastname       NVARCHAR(50),
    cst_marital_status NVARCHAR(50),
    cst_gndr           NVARCHAR(50),
    cst_create_date    DATE
);
GO

-- Product Information
DROP TABLE IF EXISTS silver.crm_prd_info;
GO

CREATE TABLE silver.crm_prd_info (
    prd_id       INT,
    cat_id       NVARCHAR(50), -- Added category ID
    prd_key      NVARCHAR(50),
    prd_nm       NVARCHAR(50),
    prd_cost     INT,
    prd_line     NVARCHAR(50),
    prd_start_dt DATE,
    prd_end_dt   DATE
);
GO

-- Sales Details
DROP TABLE IF EXISTS silver.crm_sales_details;
GO

CREATE TABLE silver.crm_sales_details (
    sls_ord_num  NVARCHAR(50),
    sls_prd_key  NVARCHAR(50),
    sls_cust_id  INT,
    sls_order_dt DATE, -- Changed from INT to DATE
    sls_ship_dt  DATE, -- Changed from INT to DATE
    sls_due_dt   DATE, -- Changed from INT to DATE
    sls_sales    INT,
    sls_quantity INT,
    sls_price    INT
);
GO

-- =============================================================================
-- ERP Source Tables
-- =============================================================================

-- Customer Demographics
DROP TABLE IF EXISTS silver.erp_cust_az12;
GO

CREATE TABLE silver.erp_cust_az12 (
    cid   NVARCHAR(50),
    bdate DATE,
    gen   NVARCHAR(50)
);
GO

-- Customer Location
DROP TABLE IF EXISTS silver.erp_loc_a101;
GO

CREATE TABLE silver.erp_loc_a101 (
    cid   NVARCHAR(50),
    cntry NVARCHAR(50)
);
GO

-- Product Categories
DROP TABLE IF EXISTS silver.erp_px_cat_g1v2;
GO

CREATE TABLE silver.erp_px_cat_g1v2 (
    id          NVARCHAR(50),
    cat         NVARCHAR(50),
    subcat      NVARCHAR(50),
    maintenance NVARCHAR(50)
);
GO
