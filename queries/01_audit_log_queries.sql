/*
Name: Ishimwe Florence
ID: 20251SEN040
Group: C wednesday
Project: Tourist Transport and Trip Management System
Description: Phase VI - Audit Log Queries
*/

-- 1. Display all audit records
SELECT *
FROM AUDIT_LOG
ORDER BY ACTION_DATE DESC;

-- 2. Display denied operations
SELECT *
FROM AUDIT_LOG
WHERE RESULT = 'DENIED'
ORDER BY ACTION_DATE DESC;

-- 3. Display allowed operations
SELECT *
FROM AUDIT_LOG
WHERE RESULT = 'ALLOWED'
ORDER BY ACTION_DATE DESC;

-- 4. Count operations by result
SELECT RESULT, COUNT(*) AS TOTAL
FROM AUDIT_LOG
GROUP BY RESULT;

-- 5. Count operations by table and operation
SELECT TABLE_NAME, OPERATION, RESULT, COUNT(*) AS TOTAL
FROM AUDIT_LOG
GROUP BY TABLE_NAME, OPERATION, RESULT
ORDER BY TABLE_NAME, OPERATION, RESULT;

-- 6. Display denied operations by database user
SELECT DB_USERNAME, TABLE_NAME, OPERATION, ACTION_DATE, DETAILS
FROM AUDIT_LOG
WHERE RESULT = 'DENIED'
ORDER BY ACTION_DATE DESC;
