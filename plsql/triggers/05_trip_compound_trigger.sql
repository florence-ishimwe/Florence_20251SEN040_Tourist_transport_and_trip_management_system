
-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C wednesday
-- Project: Tourist Transport and Trip Management System
-- Phase VI: TRIP Compound Trigger
-- File: 05_trip_compound_trigger.sql

CREATE OR REPLACE TRIGGER TRG_TRIP_COMPOUND_RULE
FOR INSERT OR UPDATE OR DELETE ON TRIP
COMPOUND TRIGGER

    V_RESULT VARCHAR2(30);
    V_OPERATION VARCHAR2(10);

    BEFORE STATEMENT IS
    BEGIN
        -- Identify the operation
        IF INSERTING THEN
            V_OPERATION := 'INSERT';
        ELSIF UPDATING THEN
            V_OPERATION := 'UPDATE';
        ELSIF DELETING THEN
            V_OPERATION := 'DELETE';
        END IF;

        -- Check the current date
        V_RESULT := FN_CHECK_WORKDAY(TRUNC(SYSDATE));

        -- Record and allow or deny the operation
        IF V_RESULT = 'ALLOWED' THEN

            PR_WRITE_AUDIT(
                'TRIP',
                V_OPERATION,
                'ALLOWED',
                'Operation passed date rule'
            );

        ELSE

            PR_WRITE_AUDIT(
                'TRIP',
                V_OPERATION,
                'DENIED',
                'Operation rejected: ' || V_RESULT
            );

            RAISE_APPLICATION_ERROR(
                -20120,
                'TRIP operation denied: ' || V_RESULT
            );

        END IF;

    END BEFORE STATEMENT;

END TRG_TRIP_COMPOUND_RULE;
/

-- VERIFY THE COMPOUND TRIGGER

SELECT TRIGGER_NAME, TABLE_NAME, STATUS
FROM USER_TRIGGERS
WHERE TRIGGER_NAME = 'TRG_TRIP_COMPOUND_RULE';

-- CHECK COMPILATION ERRORS

SELECT LINE, POSITION, TEXT
FROM USER_ERRORS
WHERE NAME = 'TRG_TRIP_COMPOUND_RULE'
AND TYPE = 'TRIGGER';
