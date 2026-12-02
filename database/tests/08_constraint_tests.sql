-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C Wednesday
-- Project: Tourist Transport and Trip Management System
-- Phase IV: Constraint Testing

-- 1. Primary Key Test
INSERT INTO VENDOR (VendorID)
VALUES (1);

-- Expected: ORA-00001

-- 2. Foreign Key Test
INSERT INTO TRIP (
    VendorID, PickupDateTime, DropoffDateTime,
    PickupLocationID, DropoffLocationID
)
VALUES (
    999,
    TIMESTAMP '2023-01-01 10:00:00',
    TIMESTAMP '2023-01-01 10:30:00',
    1, 1
);

-- Expected: ORA-02291

-- 3. CHECK Constraint Test
INSERT INTO TRIP (
    VendorID, PickupDateTime, DropoffDateTime,
    PickupLocationID, DropoffLocationID, StoreAndFwdFlag
)
VALUES (
    1,
    TIMESTAMP '2023-01-01 10:00:00',
    TIMESTAMP '2023-01-01 10:30:00',
    4, 4, 'X'
);

-- Expected: ORA-02290

-- 4. NOT NULL Test
INSERT INTO TRIP (
    VendorID, PickupDateTime, DropoffDateTime,
    PickupLocationID, DropoffLocationID
)
VALUES (
    NULL,
    TIMESTAMP '2023-01-01 10:00:00',
    TIMESTAMP '2023-01-01 10:30:00',
    4, 4
);

-- Expected: ORA-01400
