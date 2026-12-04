
/*
Student Name: [Your Name]
Student ID: [Your Student ID]
Group: [Your Group]
Project: Tourist Transport and Trip Management System
Phase: V - PL/SQL Development
Object: PR_VENDOR_TRIP_REPORT
Description: Displays trips belonging to a vendor using
             an explicit cursor and BULK COLLECT.
*/

CREATE OR REPLACE PROCEDURE PR_VENDOR_TRIP_REPORT (
    P_VENDOR_ID IN TRIP.VENDORID%TYPE
)
IS
    CURSOR CUR_VENDOR_TRIPS IS
        SELECT
            TRIPID,
            PICKUPDATETIME,
            DROPOFFDATETIME,
            TOTALAMOUNT
        FROM TRIP
        WHERE VENDORID = P_VENDOR_ID
        ORDER BY PICKUPDATETIME;

    TYPE T_TRIP_LIST IS TABLE OF CUR_VENDOR_TRIPS%ROWTYPE;

    V_TRIPS T_TRIP_LIST;
BEGIN
    IF P_VENDOR_ID IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20014,
            'Vendor ID cannot be NULL.'
        );
    END IF;

    OPEN CUR_VENDOR_TRIPS;

    LOOP
        FETCH CUR_VENDOR_TRIPS
        BULK COLLECT INTO V_TRIPS
        LIMIT 100;

        EXIT WHEN V_TRIPS.COUNT = 0;

        FOR I IN 1 .. V_TRIPS.COUNT LOOP
            DBMS_OUTPUT.PUT_LINE(
                'Trip ID: ' || V_TRIPS(I).TRIPID ||
                ' | Pickup: ' || V_TRIPS(I).PICKUPDATETIME ||
                ' | Dropoff: ' || V_TRIPS(I).DROPOFFDATETIME ||
                ' | Total: ' || V_TRIPS(I).TOTALAMOUNT
            );
        END LOOP;
    END LOOP;

    CLOSE CUR_VENDOR_TRIPS;

EXCEPTION
    WHEN OTHERS THEN
        IF CUR_VENDOR_TRIPS%ISOPEN THEN
            CLOSE CUR_VENDOR_TRIPS;
        END IF;

        IF SQLCODE BETWEEN -20999 AND -20000 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20015,
                'Unable to generate vendor trip report: ' || SQLERRM
            );
        END IF;
END;
/
