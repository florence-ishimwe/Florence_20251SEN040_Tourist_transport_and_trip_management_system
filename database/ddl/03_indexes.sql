/*
Name: Ishimwe Florence
ID: 20251SEN040
Group: C Wednesday
Project: Tourist Transport and Trip Management System
Phase IV: Index Creation
*/

-- Indexes on foreign keys
CREATE INDEX idx_trip_vendor
ON TRIP(VendorID)
TABLESPACE TTM_IDX;

CREATE INDEX idx_trip_rate_code
ON TRIP(RatecodeID)
TABLESPACE TTM_IDX;

CREATE INDEX idx_trip_pickup_location
ON TRIP(PickupLocationID)
TABLESPACE TTM_IDX;

CREATE INDEX idx_trip_dropoff_location
ON TRIP(DropoffLocationID)
TABLESPACE TTM_IDX;

CREATE INDEX idx_trip_payment_type
ON TRIP(PaymentTypeID)
TABLESPACE TTM_IDX;

-- Frequently searched date column
CREATE INDEX idx_trip_pickup_datetime
ON TRIP(PickupDateTime)
TABLESPACE TTM_IDX;

-- Composite index
CREATE INDEX idx_trip_date_payment
ON TRIP(PickupDateTime, PaymentTypeID)
TABLESPACE TTM_IDX;
