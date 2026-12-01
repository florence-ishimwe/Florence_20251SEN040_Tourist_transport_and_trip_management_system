/*
Name: Ishimwe Florence
ID: 20251SEN040
Group: C Wednesday
Project: Tourist Transport and Trip Management System
Phase IV: constraints
*/

-- 1. Vendor: ON DELETE CASCADE
ALTER TABLE TRIP
DROP CONSTRAINT fk_trip_vendor;

ALTER TABLE TRIP
ADD CONSTRAINT fk_trip_vendor
FOREIGN KEY (VendorID)
REFERENCES VENDOR(VendorID)
ON DELETE CASCADE;


-- 2. Rate code: ON DELETE SET NULL
ALTER TABLE TRIP
DROP CONSTRAINT fk_trip_rate_code;

ALTER TABLE TRIP
ADD CONSTRAINT fk_trip_rate_code
FOREIGN KEY (RatecodeID)
REFERENCES RATE_CODE(RatecodeID)
ON DELETE SET NULL;
