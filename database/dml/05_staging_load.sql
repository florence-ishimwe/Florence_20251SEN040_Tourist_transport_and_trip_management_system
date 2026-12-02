-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C Wednesday
-- Project: Tourist Transport and Trip Management System
-- Phase IV: Staging Data Load
-- Dataset: NYC TLC Yellow Taxi January 2023
-- Records: 1000

-- Create staging table
CREATE TABLE TRIP_STAGING (
    VendorID VARCHAR2(100),
    PickupDateTime VARCHAR2(100),
    DropoffDateTime VARCHAR2(100),
    PassengerCount VARCHAR2(100),
    TripDistance VARCHAR2(100),
    RatecodeID VARCHAR2(100),
    StoreAndFwdFlag VARCHAR2(100),
    PickupLocationID VARCHAR2(100),
    DropoffLocationID VARCHAR2(100),
    PaymentTypeID VARCHAR2(100),
    FareAmount VARCHAR2(100),
    Extra VARCHAR2(100),
    MTATax VARCHAR2(100),
    TipAmount VARCHAR2(100),
    TollsAmount VARCHAR2(100),
    ImprovementSurcharge VARCHAR2(100),
    TotalAmount VARCHAR2(100),
    CongestionSurcharge VARCHAR2(100),
    AirportFee VARCHAR2(100)
) TABLESPACE TTM_DATA;

-- Check imported records
SELECT COUNT(*) AS TOTAL_STAGING_RECORDS
FROM TRIP_STAGING;

-- Preview imported records
SELECT *
FROM TRIP_STAGING
FETCH FIRST 5 ROWS ONLY;
