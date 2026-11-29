-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group C wednesday
-- Project: Tourist Transport and Trip Management System
-- Purpose: Enable ARCHIVELOG mode

-- Run as SYSDBA from CDB$ROOT.
-- ARCHIVELOG is configured at the CDB level.

ALTER SYSTEM SET db_recovery_file_dest_size = 10G SCOPE=BOTH;

ALTER SYSTEM SET db_recovery_file_dest =
'C:\APP\PC\PRODUCT\21C\ORADATA\XE\FRA'
SCOPE=BOTH;

-- Database must be restarted in MOUNT mode
-- to enable ARCHIVELOG.

-- SHUTDOWN IMMEDIATE;
-- STARTUP MOUNT;
-- ALTER DATABASE ARCHIVELOG;
-- ALTER DATABASE OPEN;

-- Verify:
SELECT LOG_MODE FROM V$DATABASE;
