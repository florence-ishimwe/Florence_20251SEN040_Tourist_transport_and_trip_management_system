-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group C wednesday
-- Project: Tourist Transport and Trip Management System
-- Purpose: Verify database configuration

-- 1. Check current PDB
SHOW CON_NAME;

-- 2. Check database mode
SELECT LOG_MODE FROM V$DATABASE;

-- 3. Check tablespaces
SELECT TABLESPACE_NAME
FROM DBA_TABLESPACES
WHERE TABLESPACE_NAME IN ('TTM_DATA', 'TTM_IDX', 'TTM_TEMP');

-- 4. Check admin user
SELECT USERNAME, DEFAULT_TABLESPACE, TEMPORARY_TABLESPACE
FROM DBA_USERS
WHERE USERNAME = 'FLORENCE_ADMIN';

-- 5. Check HTTPS port
SELECT DBMS_XDB_CONFIG.GETHTTPSPORT()
FROM DUAL;
