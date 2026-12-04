
-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C wednesday
-- Project: Tourist Transport and Trip Management System
-- Phase VI: SQL Injection Protection
-- File: 09_sql_injection_protection.sql

CREATE OR REPLACE PROCEDURE PR_SAFE_TRIP_SEARCH (
    P_TRIPID IN NUMBER
)
IS
    V_TOTAL_AMOUNT TRIP.TOTALAMOUNT%TYPE;
BEGIN
    SELECT TOTALAMOUNT
    INTO V_TOTAL_AMOUNT
    FROM TRIP
    WHERE TRIPID = P_TRIPID;

    DBMS_OUTPUT.PUT_LINE(
        'Trip ID: ' || P_TRIPID ||
        ' | Total Amount: ' || V_TOTAL_AMOUNT
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No trip found.');

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20130,
            'Trip search failed: ' || SQLERRM
        );
END;
/

-- VERIFY PROCEDURE

SELECT OBJECT_NAME, STATUS
FROM USER_OBJECTS
WHERE OBJECT_NAME = 'PR_SAFE_TRIP_SEARCH'
AND OBJECT_TYPE = 'PROCEDURE';

SELECT LINE, POSITION, TEXT
FROM USER_ERRORS
WHERE NAME = 'PR_SAFE_TRIP_SEARCH';
