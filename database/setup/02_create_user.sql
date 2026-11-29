-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group C wednesday
-- Project: Tourist Transport and Trip Management System
-- Purpose: Configure the project administrator

-- The admin user was created during PDB creation.

ALTER USER florence_admin
IDENTIFIED BY florence;

GRANT DBA TO florence_admin;
