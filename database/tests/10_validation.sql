-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C Wednesday
-- Project: Tourist Transport and Trip Management System
-- Phase IV: Final Data Validation

-- 1. Compare staging and final records
SELECT
    (SELECT COUNT(*) FROM TRIP_STAGING) AS STAGING_RECORDS,
    (SELECT COUNT(*) FROM TRIP) AS FINAL_TRIPS
FROM DUAL;


-- 2. Check orphan vendor records
SELECT COUNT(*) AS MISSING_VENDORS
FROM TRIP t
WHERE NOT EXISTS (
    SELECT 1
    FROM VENDOR v
    WHERE v.VendorID = t.VendorID
);


-- 3. Check orphan location records
SELECT COUNT(*) AS MISSING_LOCATIONS
FROM TRIP t
WHERE NOT EXISTS (
    SELECT 1
    FROM LOCATION l
    WHERE l.LocationID = t.PickupLocationID
)
OR NOT EXISTS (
    SELECT 1
    FROM LOCATION l
    WHERE l.LocationID = t.DropoffLocationID
);


-- 4. Check constraints
SELECT
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE,
    STATUS,
    VALIDATED
FROM USER_CONSTRAINTS
WHERE TABLE_NAME = 'TRIP'
ORDER BY CONSTRAINT_NAME;


-- 5. Check views
SELECT VIEW_NAME
FROM USER_VIEWS
WHERE VIEW_NAME IN (
    'VW_TRIP_REPORT',
    'VW_TRIP_SUMMARY',
    'VW_TRIP_READONLY'
);


-- 6. Check indexes
SELECT
    INDEX_NAME,
    TABLE_NAME,
    TABLESPACE_NAME
FROM USER_INDEXES
WHERE TABLE_NAME = 'TRIP'
ORDER BY INDEX_NAME;
