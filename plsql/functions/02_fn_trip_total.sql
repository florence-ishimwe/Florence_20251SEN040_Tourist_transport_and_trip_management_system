
/*
Name: Ishimwe Florence
ID: 20251SEN040
Group: C wednesday
Project: Tourist Transport and Trip Management System
Phase: V - PL/SQL Development
Object: FN_TRIP_TOTAL
Description: Returns the total amount charged for a trip.
*/

CREATE OR REPLACE FUNCTION FN_TRIP_TOTAL (
    P_TRIP_ID IN TRIP.TRIPID%TYPE
)
RETURN TRIP.TOTALAMOUNT%TYPE
IS
    V_TOTAL TRIP.TOTALAMOUNT%TYPE;
BEGIN
    SELECT TOTALAMOUNT
    INTO V_TOTAL
    FROM TRIP
    WHERE TRIPID = P_TRIP_ID;

    IF V_TOTAL IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20018,
            'Total amount is not available for this trip.'
        );
    END IF;

    RETURN V_TOTAL;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20019,
            'Trip ID does not exist.'
        );

    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20999 AND -20000 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20020,
                'Unable to retrieve trip total: ' || SQLERRM
            );
        END IF;
END;
/
