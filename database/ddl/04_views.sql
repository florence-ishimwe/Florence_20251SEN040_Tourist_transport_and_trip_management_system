/*
Name: Ishimwe Florence
ID: 20251SEN040
Group: C Wednesday
Project: Tourist Transport and Trip Management System
Phase IV: Views
*/

-- VIEW 1: Trip reporting view
CREATE OR REPLACE VIEW vw_trip_report AS
SELECT
    t.TripID,
    v.VendorID,
    t.PickupDateTime,
    t.DropoffDateTime,
    t.PassengerCount,
    t.TripDistance,
    t.FareAmount,
    t.TotalAmount,
    p.PaymentTypeID,
    t.PickupLocationID,
    t.DropoffLocationID
FROM TRIP t
JOIN VENDOR v
    ON t.VendorID = v.VendorID
LEFT JOIN PAYMENT_TYPE p
    ON t.PaymentTypeID = p.PaymentTypeID;


-- VIEW 2: Trip summary view
CREATE OR REPLACE VIEW vw_trip_summary AS
SELECT
    VendorID,
    COUNT(*) AS TotalTrips,
    SUM(TotalAmount) AS TotalRevenue,
    AVG(TripDistance) AS AverageDistance
FROM TRIP
GROUP BY VendorID;


-- VIEW 3: Protected view
CREATE OR REPLACE VIEW vw_trip_readonly AS
SELECT
    TripID,
    PickupDateTime,
    DropoffDateTime,
    PassengerCount,
    TripDistance,
    TotalAmount
FROM TRIP
WITH READ ONLY;
