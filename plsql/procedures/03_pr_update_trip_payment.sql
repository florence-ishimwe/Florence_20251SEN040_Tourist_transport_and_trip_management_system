
/*
Student Name: [Your Name]
Student ID: [Your Student ID]
Group: [Your Group]
Project: Tourist Transport and Trip Management System
Phase: V - PL/SQL Development
Object: PR_UPDATE_TRIP_PAYMENT
Description: Changes the payment type of an existing trip.
*/

CREATE OR REPLACE PROCEDURE PR_UPDATE_TRIP_PAYMENT (
    P_TRIP_ID IN TRIP.TRIPID%TYPE,
    P_PAYMENT_TYPE_ID IN TRIP.PAYMENTTYPEID%TYPE
)
IS
    V_TRIP_COUNT NUMBER;
    V_PAYMENT_COUNT NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO V_TRIP_COUNT
    FROM TRIP
    WHERE TRIPID = P_TRIP_ID;

    IF V_TRIP_COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20008,
            'Trip ID does not exist.'
        );
    END IF;

    SELECT COUNT(*)
    INTO V_PAYMENT_COUNT
    FROM PAYMENT_TYPE
    WHERE PAYMENTTYPEID = P_PAYMENT_TYPE_ID;

    IF V_PAYMENT_COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20009,
            'Payment type does not exist.'
        );
    END IF;

    UPDATE TRIP
    SET PAYMENTTYPEID = P_PAYMENT_TYPE_ID
    WHERE TRIPID = P_TRIP_ID;

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20999 AND -20000 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20010,
                'Unable to update payment type: ' || SQLERRM
            );
        END IF;
END;
/
