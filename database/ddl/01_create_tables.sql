/*
Name: Ishimwe Florence
ID: 20251SEN040
Group: C Wednesday
Project: Tourist Transport and Trip Management System
Phase IV: Create Tables
*/

-- 1. VENDOR
CREATE TABLE VENDOR (
    VendorID NUMBER(10),
    CONSTRAINT pk_vendor PRIMARY KEY (VendorID)
)
TABLESPACE TTM_DATA;

-- 2. LOCATION
CREATE TABLE LOCATION (
    LocationID NUMBER(10),
    CONSTRAINT pk_location PRIMARY KEY (LocationID)
)
TABLESPACE TTM_DATA;

-- 3. RATE_CODE
CREATE TABLE RATE_CODE (
    RatecodeID NUMBER(10),
    CONSTRAINT pk_rate_code PRIMARY KEY (RatecodeID)
)
TABLESPACE TTM_DATA;

-- 4. PAYMENT_TYPE
CREATE TABLE PAYMENT_TYPE (
    PaymentTypeID NUMBER(10),
    CONSTRAINT pk_payment_type PRIMARY KEY (PaymentTypeID)
)
TABLESPACE TTM_DATA;
