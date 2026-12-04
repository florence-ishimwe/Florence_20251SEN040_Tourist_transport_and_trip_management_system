
-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C wednesday
-- Project: Tourist Transport and Trip Management System
-- Phase VI: Audit Logging Procedure
-- File: 03_pr_write_audit.sql

CREATE OR REPLACE PROCEDURE PR_WRITE_AUDIT (
    P_TABLE_NAME IN VARCHAR2,
    P_OPERATION IN VARCHAR2,
    P_RESULT IN VARCHAR2,
    P_DETAILS IN VARCHAR2 DEFAULT NULL
)
IS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO AUDIT_LOG (
        DB_USERNAME,
        ACTION_DATE,
        TABLE_NAME,
        OPERATION,
        RESULT,
        DETAILS
    )
    VALUES (
        SYS_CONTEXT('USERENV', 'SESSION_USER'),
        SYSTIMESTAMP,
        UPPER(P_TABLE_NAME),
        UPPER(P_OPERATION),
        UPPER(P_RESULT),
        P_DETAILS
    );

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/
