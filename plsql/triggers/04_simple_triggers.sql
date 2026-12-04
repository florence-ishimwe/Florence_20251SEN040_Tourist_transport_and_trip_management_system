
-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C wednesday
-- Project: Tourist Transport and Trip Management System
-- Phase VI: Simple DML Audit and Security Triggers
-- File: 04_simple_triggers.sql

-- =========================================
-- 1. VENDOR TRIGGER
-- =========================================

CREATE OR REPLACE TRIGGER TRG_VENDOR_RULE
BEFORE INSERT OR UPDATE OR DELETE ON VENDOR
DECLARE
    V_RESULT VARCHAR2(30);
    V_OPERATION VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        V_OPERATION := 'INSERT';
    ELSIF UPDATING THEN
        V_OPERATION := 'UPDATE';
    ELSIF DELETING THEN
        V_OPERATION := 'DELETE';
    END IF;

    V_RESULT := FN_CHECK_WORKDAY(TRUNC(SYSDATE));

    IF V_RESULT = 'ALLOWED' THEN
        PR_WRITE_AUDIT('VENDOR', V_OPERATION, 'ALLOWED',
                       'Operation passed date rule');
    ELSE
        PR_WRITE_AUDIT('VENDOR', V_OPERATION, 'DENIED',
                       'Operation rejected: ' || V_RESULT);

        RAISE_APPLICATION_ERROR(
            -20110,
            'Operation denied on VENDOR: ' || V_RESULT
        );
    END IF;
END;
/

-- =========================================
-- 2. LOCATION TRIGGER
-- =========================================

CREATE OR REPLACE TRIGGER TRG_LOCATION_RULE
BEFORE INSERT OR UPDATE OR DELETE ON LOCATION
DECLARE
    V_RESULT VARCHAR2(30);
    V_OPERATION VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        V_OPERATION := 'INSERT';
    ELSIF UPDATING THEN
        V_OPERATION := 'UPDATE';
    ELSIF DELETING THEN
        V_OPERATION := 'DELETE';
    END IF;

    V_RESULT := FN_CHECK_WORKDAY(TRUNC(SYSDATE));

    IF V_RESULT = 'ALLOWED' THEN
        PR_WRITE_AUDIT('LOCATION', V_OPERATION, 'ALLOWED',
                       'Operation passed date rule');
    ELSE
        PR_WRITE_AUDIT('LOCATION', V_OPERATION, 'DENIED',
                       'Operation rejected: ' || V_RESULT);

        RAISE_APPLICATION_ERROR(
            -20111,
            'Operation denied on LOCATION: ' || V_RESULT
        );
    END IF;
END;
/

-- =========================================
-- 3. RATE_CODE TRIGGER
-- =========================================

CREATE OR REPLACE TRIGGER TRG_RATE_CODE_RULE
BEFORE INSERT OR UPDATE OR DELETE ON RATE_CODE
DECLARE
    V_RESULT VARCHAR2(30);
    V_OPERATION VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        V_OPERATION := 'INSERT';
    ELSIF UPDATING THEN
        V_OPERATION := 'UPDATE';
    ELSIF DELETING THEN
        V_OPERATION := 'DELETE';
    END IF;

    V_RESULT := FN_CHECK_WORKDAY(TRUNC(SYSDATE));

    IF V_RESULT = 'ALLOWED' THEN
        PR_WRITE_AUDIT('RATE_CODE', V_OPERATION, 'ALLOWED',
                       'Operation passed date rule');
    ELSE
        PR_WRITE_AUDIT('RATE_CODE', V_OPERATION, 'DENIED',
                       'Operation rejected: ' || V_RESULT);

        RAISE_APPLICATION_ERROR(
            -20112,
            'Operation denied on RATE_CODE: ' || V_RESULT
        );
    END IF;
END;
/

-- =========================================
-- 4. PAYMENT_TYPE TRIGGER
-- =========================================

CREATE OR REPLACE TRIGGER TRG_PAYMENT_TYPE_RULE
BEFORE INSERT OR UPDATE OR DELETE ON PAYMENT_TYPE
DECLARE
    V_RESULT VARCHAR2(30);
    V_OPERATION VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        V_OPERATION := 'INSERT';
    ELSIF UPDATING THEN
        V_OPERATION := 'UPDATE';
    ELSIF DELETING THEN
        V_OPERATION := 'DELETE';
    END IF;

    V_RESULT := FN_CHECK_WORKDAY(TRUNC(SYSDATE));

    IF V_RESULT = 'ALLOWED' THEN
        PR_WRITE_AUDIT('PAYMENT_TYPE', V_OPERATION, 'ALLOWED',
                       'Operation passed date rule');
    ELSE
        PR_WRITE_AUDIT('PAYMENT_TYPE', V_OPERATION, 'DENIED',
                       'Operation rejected: ' || V_RESULT);

        RAISE_APPLICATION_ERROR(
            -20113,
            'Operation denied on PAYMENT_TYPE: ' || V_RESULT
        );
    END IF;
END;
/

-- =========================================
-- 5. VERIFY TRIGGERS
-- =========================================

SELECT TRIGGER_NAME, TABLE_NAME, STATUS
FROM USER_TRIGGERS
WHERE TRIGGER_NAME IN (
    'TRG_VENDOR_RULE',
    'TRG_LOCATION_RULE',
    'TRG_RATE_CODE_RULE',
    'TRG_PAYMENT_TYPE_RULE'
)
ORDER BY TABLE_NAME;

-- Check compilation errors
SELECT NAME, LINE, POSITION, TEXT
FROM USER_ERRORS
WHERE TYPE = 'TRIGGER'
AND NAME IN (
    'TRG_VENDOR_RULE',
    'TRG_LOCATION_RULE',
    'TRG_RATE_CODE_RULE',
    'TRG_PAYMENT_TYPE_RULE'
)
ORDER BY NAME, SEQUENCE;
