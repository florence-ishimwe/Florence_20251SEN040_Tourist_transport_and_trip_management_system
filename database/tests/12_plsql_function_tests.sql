-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C wednesday
-- Project: Tourist Transport and Trip Management System

SET SERVEROUTPUT ON;

-- TEST 1: Trip duration
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Trip duration: ' || FN_TRIP_DURATION(3) || ' minutes'
    );
END;
/

-- TEST 2: Trip total
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Trip total: ' || FN_TRIP_TOTAL(3)
    );
END;
/

-- TEST 3: Vendor trip count
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Vendor trip count: ' || FN_VENDOR_TRIP_COUNT(1)
    );
END;
/

-- TEST 4: Vendor revenue
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Vendor revenue: ' || FN_VENDOR_TRIP_REVENUE(1)
    );
END;
/
