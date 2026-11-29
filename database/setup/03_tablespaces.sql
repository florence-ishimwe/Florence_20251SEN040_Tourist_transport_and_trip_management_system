-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group C wednesday
-- Project: Tourist Transport and Trip Management System
-- Purpose: Create project tablespaces

-- 1. Data tablespace
CREATE TABLESPACE ttm_data
DATAFILE 'C:\APP\PC\PRODUCT\21C\ORADATA\XE\WED_20251SEN040_FLORENCE_TTM_DB\ttm_data01.dbf'
SIZE 100M
AUTOEXTEND ON NEXT 10M
MAXSIZE 1G;

-- 2. Index tablespace
CREATE TABLESPACE ttm_idx
DATAFILE 'C:\APP\PC\PRODUCT\21C\ORADATA\XE\WED_20251SEN040_FLORENCE_TTM_DB\ttm_idx01.dbf'
SIZE 50M
AUTOEXTEND ON NEXT 10M
MAXSIZE 500M;

-- 3. Temporary tablespace
CREATE TEMPORARY TABLESPACE ttm_temp
TEMPFILE 'C:\APP\PC\PRODUCT\21C\ORADATA\XE\WED_20251SEN040_FLORENCE_TTM_DB\ttm_temp01.dbf'
SIZE 50M
AUTOEXTEND ON NEXT 10M
MAXSIZE 500M;

-- 4. Set admin user's default and temporary tablespaces
ALTER USER florence_admin
DEFAULT TABLESPACE ttm_data
TEMPORARY TABLESPACE ttm_temp;

-- 5. Give unlimited quota
ALTER USER florence_admin QUOTA UNLIMITED ON ttm_data;
ALTER USER florence_admin QUOTA UNLIMITED ON ttm_idx;

