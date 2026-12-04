-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C wednesday
-- Project: Tourist Transport and Trip Management System
-- Phase VI: Employee Access Control
-- File: 08_employee_access_control.sql

-- Create employee role
CREATE ROLE TTM_EMPLOYEE_ROLE;

-- Allow employees to connect
GRANT CREATE SESSION TO TTM_EMPLOYEE_ROLE;

-- Allow employees to view trips
GRANT SELECT ON TRIP TO TTM_EMPLOYEE_ROLE;

-- Allow employees to perform DML operations
GRANT INSERT, UPDATE, DELETE
ON TRIP TO TTM_EMPLOYEE_ROLE;

-- Allow employees to view public holidays
GRANT SELECT ON HOLIDAYS TO TTM_EMPLOYEE_ROLE;

-- Verify role privileges
SELECT ROLE
FROM DBA_ROLES
WHERE ROLE = 'TTM_EMPLOYEE_ROLE';

SELECT GRANTEE, PRIVILEGE, TABLE_NAME
FROM USER_TAB_PRIVS_MADE
WHERE GRANTEE = 'TTM_EMPLOYEE_ROLE'
ORDER BY TABLE_NAME, PRIVILEGE;
