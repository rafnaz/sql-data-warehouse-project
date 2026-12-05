/*
===============================================================================
Script Purpose:
    Initializes the PostgreSQL data warehouse database ('datawarehouse') and
    creates the Medallion layer schemas ('bronze', 'silver', 'gold').

WARNING:
    Part 1 drops and recreates 'datawarehouse' if it already exists, permanently
    deleting all data in it. Only run Part 1 when initializing/resetting from
    scratch while connected to the 'postgres' database.

Usage:
    1. Connect to the 'postgres' database and execute Part 1.
    2. Switch connection to 'datawarehouse' and execute Part 2.
===============================================================================
*/

-- ============================================================================
-- PART 1: Drop and recreate 'datawarehouse' (Run while connected to 'postgres')
-- ============================================================================
SELECT pg_terminate_backend(pid)
FROM pg_stat_activity
WHERE datname = 'datawarehouse'
  AND pid <> pg_backend_pid();

DROP DATABASE IF EXISTS datawarehouse;

CREATE DATABASE datawarehouse;


-- ============================================================================
-- PART 2: Create Medallion schemas (Run while connected to 'datawarehouse')
-- ============================================================================
CREATE SCHEMA IF NOT EXISTS bronze;
CREATE SCHEMA IF NOT EXISTS silver;
CREATE SCHEMA IF NOT EXISTS gold;
