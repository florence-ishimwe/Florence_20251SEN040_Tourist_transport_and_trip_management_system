-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group C wednesday
-- Project: Tourist Transport and Trip Management System
-- Purpose: Create the project Pluggable Database (PDB)

-- Run as SYSDBA from CDB$ROOT.

CREATE PLUGGABLE DATABASE your_pdb_name
ADMIN USER florence_admin
IDENTIFIED BY florence
ROLES = (DBA)
FILE_NAME_CONVERT = (
    'C:\APP\PC\PRODUCT\21C\ORADATA\XE\PDBSEED\',
    'C:\APP\PC\PRODUCT\21C\ORADATA\XE\wed_20251sen040_florence_ttm_db\'
);

ALTER PLUGGABLE DATABASE your_pdb_name OPEN;

ALTER PLUGGABLE DATABASE your_pdb_name SAVE STATE;
