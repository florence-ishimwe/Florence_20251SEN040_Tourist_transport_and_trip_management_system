
-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C Wednesday
-- Project: Tourist Transport and Trip Management System
-- Phase IV: Loading Data into Final Tables
-- Dataset: NYC TLC Yellow Taxi January 2023

-- 1. Load VENDOR
INSERT INTO VENDOR (VendorID)
SELECT DISTINCT TO_NUMBER(VendorID)
FROM TRIP_STAGING
WHERE VendorID IS NOT NULL;

-- 2. Load LOCATION
INSERT INTO LOCATION (LocationID)
SELECT DISTINCT LocationID
FROM (
    SELECT TO_NUMBER(PickupLocationID) AS LocationID
    FROM TRIP_STAGING
    WHERE PickupLocationID IS NOT NULL

    UNION

    SELECT TO_NUMBER(DropoffLocationID) AS LocationID
    FROM TRIP_STAGING
    WHERE DropoffLocationID IS NOT NULL
);

-- 3. Load RATE_CODE
INSERT INTO RATE_CODE (RatecodeID)
SELECT DISTINCT TO_NUMBER(RatecodeID)
FROM TRIP_STAGING
WHERE RatecodeID IS NOT NULL;

-- 4. Load PAYMENT_TYPE
INSERT INTO PAYMENT_TYPE (PaymentTypeID)
SELECT DISTINCT TO_NUMBER(PaymentTypeID)
FROM TRIP_STAGING
WHERE PaymentTypeID IS NOT NULL;

-- 5. Load TRIP
INSERT INTO TRIP (
    VendorID, PickupDateTime, DropoffDateTime,
    PassengerCount, TripDistance, RatecodeID,
    StoreAndFwdFlag, PickupLocationID, DropoffLocationID,
    PaymentTypeID, FareAmount, Extra, MTATax, TipAmount,
    TollsAmount, ImprovementSurcharge, TotalAmount,
    CongestionSurcharge, AirportFee
)
SELECT
    TO_NUMBER(VendorID),
    TO_DATE(PickupDateTime, 'MM/DD/RR HH24:MI'),
    TO_DATE(DropoffDateTime, 'MM/DD/RR HH24:MI'),
    TO_NUMBER(PassengerCount),
    TO_NUMBER(TripDistance),
    TO_NUMBER(RatecodeID),
    StoreAndFwdFlag,
    TO_NUMBER(PickupLocationID),
    TO_NUMBER(DropoffLocationID),
    TO_NUMBER(PaymentTypeID),
    TO_NUMBER(FareAmount),
    TO_NUMBER(Extra),
    TO_NUMBER(MTATax),
    TO_NUMBER(TipAmount),
    TO_NUMBER(TollsAmount),
    TO_NUMBER(ImprovementSurcharge),
    TO_NUMBER(TotalAmount),
    TO_NUMBER(CongestionSurcharge),
    TO_NUMBER(AirportFee)
FROM TRIP_STAGING;

COMMIT;

-- 6. Verify loaded records
SELECT COUNT(*) AS TOTAL_TRIPS
FROM TRIP;

