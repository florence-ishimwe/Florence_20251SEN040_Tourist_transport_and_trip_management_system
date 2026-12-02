
-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C Wednesday
-- Project: Tourist Transport and Trip Management System
-- Phase IV: Data Cleaning and Quality Checks
-- Dataset: NYC TLC Yellow Taxi January 2023

-- 1. Check total staging records
SELECT COUNT(*) AS TOTAL_RECORDS
FROM TRIP_STAGING;

-- 2. Check missing values in important columns
SELECT
    COUNT(*) AS TOTAL_RECORDS,
    SUM(CASE WHEN VendorID IS NULL THEN 1 ELSE 0 END) AS MISSING_VENDOR,
    SUM(CASE WHEN PickupDateTime IS NULL THEN 1 ELSE 0 END) AS MISSING_PICKUP_DATE,
    SUM(CASE WHEN DropoffDateTime IS NULL THEN 1 ELSE 0 END) AS MISSING_DROPOFF_DATE
FROM TRIP_STAGING;

-- 3. Check negative fares
SELECT COUNT(*) AS NEGATIVE_FARES
FROM TRIP_STAGING
WHERE TO_NUMBER(FareAmount) < 0;

-- 4. Check zero passenger counts
SELECT COUNT(*) AS ZERO_PASSENGERS
FROM TRIP_STAGING
WHERE TO_NUMBER(PassengerCount) = 0;

-- 5. Check zero trip distances
SELECT COUNT(*) AS ZERO_DISTANCES
FROM TRIP_STAGING
WHERE TO_NUMBER(TripDistance) = 0;

-- 6. Check invalid date order
SELECT COUNT(*) AS INVALID_DATES
FROM TRIP_STAGING
WHERE TO_DATE(PickupDateTime, 'MM/DD/RR HH24:MI') >
      TO_DATE(DropoffDateTime, 'MM/DD/RR HH24:MI');

-- 7. Check exact duplicate records
SELECT COUNT(*) AS DUPLICATE_GROUPS
FROM (
    SELECT VendorID, PickupDateTime, DropoffDateTime,
           PassengerCount, TripDistance, RatecodeID,
           StoreAndFwdFlag, PickupLocationID, DropoffLocationID,
           PaymentTypeID, FareAmount, Extra, MTATax, TipAmount,
           TollsAmount, ImprovementSurcharge, TotalAmount,
           CongestionSurcharge, AirportFee
    FROM TRIP_STAGING
    GROUP BY VendorID, PickupDateTime, DropoffDateTime,
             PassengerCount, TripDistance, RatecodeID,
             StoreAndFwdFlag, PickupLocationID, DropoffLocationID,
             PaymentTypeID, FareAmount, Extra, MTATax, TipAmount,
             TollsAmount, ImprovementSurcharge, TotalAmount,
             CongestionSurcharge, AirportFee
    HAVING COUNT(*) > 1
);

-- 8. Create cleaned staging table
-- ROW_NUMBER removes exact duplicate records.
CREATE TABLE TRIP_STAGING_CLEAN AS
SELECT *
FROM (
    SELECT S.*,
           ROW_NUMBER() OVER (
               PARTITION BY VendorID, PickupDateTime, DropoffDateTime,
                            PassengerCount, TripDistance, RatecodeID,
                            StoreAndFwdFlag, PickupLocationID,
                            DropoffLocationID, PaymentTypeID,
                            FareAmount, Extra, MTATax, TipAmount,
                            TollsAmount, ImprovementSurcharge,
                            TotalAmount, CongestionSurcharge, AirportFee
               ORDER BY VendorID
           ) AS RN
    FROM TRIP_STAGING S
)
WHERE RN = 1;

-- 9. Check cleaned records
SELECT COUNT(*) AS CLEAN_RECORDS
FROM TRIP_STAGING_CLEAN;

