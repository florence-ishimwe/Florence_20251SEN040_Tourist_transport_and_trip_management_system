
-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C wednesday
-- Project: Tourist Transport and Trip Management System
-- Phase VI: Update Triggers for Date Simulation
-- File: 07_update_triggers_test_date.sql

-- =========================================
-- 1. VENDOR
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
    ELSE
        V_OPERATION := 'DELETE';
    END IF;

    V_RESULT := FN_CHECK_WORKDAY(
        PKG_PHASE6_TEST.GET_CHECK_DATE
    );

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
-- 2. LOCATION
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
    ELSE
        V_OPERATION := 'DELETE';
    END IF;

    V_RESULT := FN_CHECK_WORKDAY(
        PKG_PHASE6_TEST.GET_CHECK_DATE
    );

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
-- 3. RATE_CODE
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
    ELSE
        V_OPERATION := 'DELETE';
    END IF;

    V_RESULT := FN_CHECK_WORKDAY(
        PKG_PHASE6_TEST.GET_CHECK_DATE
    );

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
-- 4. PAYMENT_TYPE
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
    ELSE
        V_OPERATION := 'DELETE';
    END IF;

    V_RESULT := FN_CHECK_WORKDAY(
        PKG_PHASE6_TEST.GET_CHECK_DATE
    );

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
-- 5. TRIP COMPOUND TRIGGER
-- =========================================

CREATE OR REPLACE TRIGGER TRG_TRIP_COMPOUND_RULE
FOR INSERT OR UPDATE OR DELETE ON TRIP
COMPOUND TRIGGER

    V_RESULT VARCHAR2(30);
    V_OPERATION VARCHAR2(10);

    BEFORE STATEMENT IS
    BEGIN
        IF INSERTING THEN
            V_OPERATION := 'INSERT';
        ELSIF UPDATING THEN
            V_OPERATION := 'UPDATE';
        ELSE
            V_OPERATION := 'DELETE';
        END IF;

        V_RESULT := FN_CHECK_WORKDAY(
            PKG_PHASE6_TEST.GET_CHECK_DATE
        );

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

-- =========================================
-- 6. VERIFY ALL FIVE TRIGGERS
-- =========================================

SELECT TRIGGER_NAME, TABLE_NAME, STATUS
FROM USER_TRIGGERS
WHERE TRIGGER_NAME IN (
    'TRG_VENDOR_RULE',
    'TRG_LOCATION_RULE',
    'TRG_RATE_CODE_RULE',
    'TRG_PAYMENT_TYPE_RULE',
    'TRG_TRIP_COMPOUND_RULE'
)
ORDER BY TABLE_NAME;

-- CHECK ERRORS

SELECT NAME, LINE, TEXT
FROM USER_ERRORS
WHERE TYPE = 'TRIGGER'
AND NAME IN (
    'TRG_VENDOR_RULE',
    'TRG_LOCATION_RULE',
    'TRG_RATE_CODE_RULE',
    'TRG_PAYMENT_TYPE_RULE',
    'TRG_TRIP_COMPOUND_RULE'
);
