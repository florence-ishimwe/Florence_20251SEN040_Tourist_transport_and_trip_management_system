
/*
Student Name: [Your Name]
Student ID: [Your Student ID]
Group: [Your Group]
Project: Tourist Transport and Trip Management System
Phase: V - PL/SQL Development
Object: PR_DELETE_TRIP
Description: Deletes an existing trip and returns the number of deleted rows.
*/

CREATE OR REPLACE PROCEDURE PR_DELETE_TRIP (
    P_TRIP_ID IN TRIP.TRIPID%TYPE,
    P_DELETED_COUNT OUT NUMBER
)
IS
BEGIN
    IF P_TRIP_ID IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20011,
            'Trip ID cannot be NULL.'
        );
    END IF;

    DELETE FROM TRIP
    WHERE TRIPID = P_TRIP_ID;

    P_DELETED_COUNT := SQL%ROWCOUNT;

    IF P_DELETED_COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20012,
            'Trip ID does not exist.'
        );
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20999 AND -20000 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20013,
                'Unable to delete trip: ' || SQLERRM
            );
        END IF;
END;
/
