-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C wednesday
-- Project: Tourist Transport and Trip Management System

SET SERVEROUTPUT ON;

SAVEPOINT BEFORE_TEST;

-- First operation succeeds
UPDATE TRIP
SET TIPAMOUNT = NVL(TIPAMOUNT, 0) + 5
WHERE TRIPID = 3;

-- Second operation deliberately fails because this ID does not exist
BEGIN
    UPDATE TRIP
    SET TIPAMOUNT = 100
    WHERE TRIPID = 999999;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20050, 'Trip not found.');
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO BEFORE_TEST;
        DBMS_OUTPUT.PUT_LINE('Failure detected. Changes rolled back.');
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;
/

-- Confirm the first update was also undone
SELECT TRIPID, TIPAMOUNT
FROM TRIP
WHERE TRIPID = 3;
