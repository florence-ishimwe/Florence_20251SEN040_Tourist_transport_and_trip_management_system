-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C wednesday
-- Project: Tourist Transport and Trip Management System

SET SERVEROUTPUT ON;

DECLARE
    V_NEW_TRIP_ID TRIP.TRIPID%TYPE;
BEGIN
    PKG_TRIP_MANAGEMENT.ADD_TRIP(
        P_VENDOR_ID       => 1,
        P_PICKUP          => TO_DATE('04-12-2026 10:00', 'DD-MM-YYYY HH24:MI'),
        P_DROPOFF         => TO_DATE('04-12-2026 10:30', 'DD-MM-YYYY HH24:MI'),
        P_PASSENGERS      => 1,
        P_DISTANCE        => 5,
        P_RATE_CODE       => 1,
        P_STORE_FLAG      => 'N',
        P_PICKUP_LOCATION => 4,
        P_DROPOFF_LOCATION=> 4,
        P_PAYMENT_TYPE    => 1,
        P_FARE            => 15,
        P_TOTAL            => 15,
        P_TRIP_ID          => V_NEW_TRIP_ID
    );

    DBMS_OUTPUT.PUT_LINE('Package test successful.');
    DBMS_OUTPUT.PUT_LINE('New Trip ID: ' || V_NEW_TRIP_ID);

    ROLLBACK;
    DBMS_OUTPUT.PUT_LINE('Test insertion rolled back.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Package test failed: ' || SQLERRM);
END;
/
