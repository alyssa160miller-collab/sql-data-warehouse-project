/*
===============================================================================
Create Database and Schemas
===============================================================================
Purpose:
    Creates the DataWarehouse database and initializes the Bronze, Silver,
    and Gold schemas for the medallion architecture.

Warning:
    Running this script will delete the existing DataWarehouse database
    and all of its contents if it already exists.
===============================================================================
*/

USE master;
GO

-- Drop the database if it already exists
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
    ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataWarehouse;
END;
GO

-- Create the DataWarehouse database
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

-- Create schemas for the medallion architecture
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
