
/*
Student Name: [Your Name]
Student ID: [Your Student ID]
Group: [Your Group]
Project: Tourist Transport and Trip Management System
Phase: V - PL/SQL Development
Object: FN_TRIP_DURATION
Description: Calculates trip duration in minutes.
*/

CREATE OR REPLACE FUNCTION FN_TRIP_DURATION (
    P_TRIP_ID IN TRIP.TRIPID%TYPE
)
RETURN NUMBER
IS
    V_PICKUP_TIME TRIP.PICKUPDATETIME%TYPE;
    V_DROPOFF_TIME TRIP.DROPOFFDATETIME%TYPE;
    V_DURATION NUMBER;
BEGIN
    SELECT PICKUPDATETIME, DROPOFFDATETIME
    INTO V_PICKUP_TIME, V_DROPOFF_TIME
    FROM TRIP
    WHERE TRIPID = P_TRIP_ID;

    V_DURATION :=
        (CAST(V_DROPOFF_TIME AS DATE) -
         CAST(V_PICKUP_TIME AS DATE)) * 1440;

    RETURN ROUND(V_DURATION, 2);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20016,
            'Trip ID does not exist.'
        );

    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20999 AND -20000 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20017,
                'Unable to calculate trip duration: ' || SQLERRM
            );
        END IF;
END;
/
