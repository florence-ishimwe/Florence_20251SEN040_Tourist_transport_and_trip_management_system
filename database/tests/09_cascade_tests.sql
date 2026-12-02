-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C Wednesday
-- Project: Tourist Transport and Trip Management System
-- Phase IV: ON DELETE Rule Tests

-- 1. ON DELETE CASCADE
SAVEPOINT before_cascade_test;

INSERT INTO VENDOR (VendorID)
VALUES (999);

INSERT INTO TRIP (
    VendorID, PickupDateTime, DropoffDateTime,
    PickupLocationID, DropoffLocationID
)
VALUES (
    999,
    TIMESTAMP '2023-01-01 10:00:00',
    TIMESTAMP '2023-01-01 10:30:00',
    4, 4
);

DELETE FROM VENDOR WHERE VendorID = 999;

SELECT COUNT(*) AS REMAINING_TEST_TRIPS
FROM TRIP WHERE VendorID = 999;

ROLLBACK TO before_cascade_test;


-- 2. ON DELETE SET NULL
SAVEPOINT before_setnull_test;

INSERT INTO RATE_CODE (RatecodeID)
VALUES (999);

INSERT INTO TRIP (
    VendorID, PickupDateTime, DropoffDateTime,
    PickupLocationID, DropoffLocationID, RatecodeID
)
VALUES (
    1,
    TIMESTAMP '2023-01-01 10:00:00',
    TIMESTAMP '2023-01-01 10:30:00',
    4, 4, 999
);

DELETE FROM RATE_CODE WHERE RatecodeID = 999;

SELECT RatecodeID
FROM TRIP
WHERE PickupDateTime = TIMESTAMP '2023-01-01 10:00:00'
  AND DropoffDateTime = TIMESTAMP '2023-01-01 10:30:00'
  AND RatecodeID IS NULL;

ROLLBACK TO before_setnull_test;


-- 3. Default NO ACTION
SAVEPOINT before_noaction_test;

INSERT INTO LOCATION (LocationID)
VALUES (999);

INSERT INTO TRIP (
    VendorID, PickupDateTime, DropoffDateTime,
    PickupLocationID, DropoffLocationID
)
VALUES (
    1,
    TIMESTAMP '2023-01-01 11:00:00',
    TIMESTAMP '2023-01-01 11:30:00',
    999, 999
);

DELETE FROM LOCATION WHERE LocationID = 999;

-- Expected: ORA-02292

ROLLBACK TO before_noaction_test;
