
/*
Student Name: [Your Name]
Student ID: [Your Student ID]
Group: [Your Group]
Project: Tourist Transport and Trip Management System
Phase: V - PL/SQL Development
Object: PR_UPDATE_TRIP_TIP
Description: Updates the tip amount for an existing trip.
*/

CREATE OR REPLACE PROCEDURE PR_UPDATE_TRIP_TIP (
    P_TRIP_ID IN TRIP.TRIPID%TYPE,
    P_TIP_AMOUNT IN OUT TRIP.TIPAMOUNT%TYPE
)
IS
    V_OLD_TIP TRIP.TIPAMOUNT%TYPE;
BEGIN
    IF P_TIP_AMOUNT IS NULL OR P_TIP_AMOUNT < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20005,
            'Tip amount cannot be NULL or negative.'
        );
    END IF;

    SELECT TIPAMOUNT
    INTO V_OLD_TIP
    FROM TRIP
    WHERE TRIPID = P_TRIP_ID
    FOR UPDATE;

    UPDATE TRIP
    SET TIPAMOUNT = P_TIP_AMOUNT
    WHERE TRIPID = P_TRIP_ID;

    P_TIP_AMOUNT := V_OLD_TIP;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20006,
            'Trip ID does not exist.'
        );

    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20999 AND -20000 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20007,
                'Unable to update tip: ' || SQLERRM
            );
        END IF;
END;
/
