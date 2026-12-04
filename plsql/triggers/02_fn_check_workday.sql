
-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C wednesday
-- Project: Tourist Transport and Trip Management System
-- Phase VI: Workday and Holiday Checking Function
-- File: 02_fn_check_workday.sql

CREATE OR REPLACE FUNCTION FN_CHECK_WORKDAY (
    P_CHECK_DATE IN DATE DEFAULT TRUNC(SYSDATE)
)
RETURN VARCHAR2
IS
    V_HOLIDAY_COUNT NUMBER;
    V_DAY VARCHAR2(3);
BEGIN
    -- Check whether the date is a public holiday
    SELECT COUNT(*)
    INTO V_HOLIDAY_COUNT
    FROM HOLIDAYS
    WHERE HOLIDAY_DATE = TRUNC(P_CHECK_DATE);

    IF V_HOLIDAY_COUNT > 0 THEN
        RETURN 'DENIED_HOLIDAY';
    END IF;

    -- Check whether the date is Monday to Friday
    V_DAY := TO_CHAR(
        P_CHECK_DATE,
        'DY',
        'NLS_DATE_LANGUAGE=ENGLISH'
    );

    IF V_DAY IN ('MON', 'TUE', 'WED', 'THU', 'FRI') THEN
        RETURN 'DENIED_WEEKDAY';
    END IF;

    -- Weekend and not a public holiday
    RETURN 'ALLOWED';

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20101,
            'Unable to check workday rule: ' || SQLERRM
        );
END;
/
