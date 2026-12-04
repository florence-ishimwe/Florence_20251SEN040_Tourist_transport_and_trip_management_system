-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C wednesday
-- Project: Tourist Transport and Trip Management System

CREATE OR REPLACE PACKAGE BODY PKG_TRIP_MANAGEMENT AS

    -- Private procedure: validates a trip ID
    PROCEDURE VALIDATE_TRIP(
        P_TRIP_ID IN TRIP.TRIPID%TYPE
    )
    IS
        V_COUNT NUMBER;
    BEGIN
        IF P_TRIP_ID IS NULL THEN
            RAISE_APPLICATION_ERROR(-20030, 'Trip ID cannot be NULL.');
        END IF;

        SELECT COUNT(*)
        INTO V_COUNT
        FROM TRIP
        WHERE TRIPID = P_TRIP_ID;

        IF V_COUNT = 0 THEN
            RAISE_APPLICATION_ERROR(-20031, 'Trip does not exist.');
        END IF;
    END VALIDATE_TRIP;


    -- Public procedure
    PROCEDURE ADD_TRIP(
        P_TRIP_ID OUT TRIP.TRIPID%TYPE
    )
    IS
    BEGIN
        PR_ADD_TRIP(
            P_TRIP_ID => P_TRIP_ID
        );
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20032,
                'Package could not add trip: ' || SQLERRM
            );
    END ADD_TRIP;


    -- Public function
    FUNCTION GET_TRIP_DURATION(
        P_TRIP_ID IN TRIP.TRIPID%TYPE
    ) RETURN NUMBER
    IS
    BEGIN
        VALIDATE_TRIP(P_TRIP_ID);
        RETURN FN_TRIP_DURATION(P_TRIP_ID);
    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END GET_TRIP_DURATION;


    -- Public function
    FUNCTION GET_TRIP_TOTAL(
        P_TRIP_ID IN TRIP.TRIPID%TYPE
    ) RETURN NUMBER
    IS
    BEGIN
        VALIDATE_TRIP(P_TRIP_ID);
        RETURN FN_TRIP_TOTAL(P_TRIP_ID);
    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END GET_TRIP_TOTAL;


    -- Public function
    FUNCTION GET_VENDOR_REVENUE(
        P_VENDOR_ID IN TRIP.VENDORID%TYPE
    ) RETURN NUMBER
    IS
    BEGIN
        IF P_VENDOR_ID IS NULL THEN
            RAISE_APPLICATION_ERROR(-20033, 'Vendor ID cannot be NULL.');
        END IF;

        RETURN FN_VENDOR_TRIP_REVENUE(P_VENDOR_ID);
    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END GET_VENDOR_REVENUE;

END PKG_TRIP_MANAGEMENT;
/
