
# Phase V — PL/SQL Development

## Project
Tourist Transport and Trip Management System

## 1. Project Business Logic

The system manages taxi trip records, vendors, locations, rate codes and payment types.

PL/SQL will enforce business rules, perform trip operations, calculate trip information and analyse trip activity directly in Oracle.

## 2. Planned Procedures

| Procedure | Purpose | Parameters |
|---|---|---|
| PR_ADD_TRIP | Add a new trip record | IN trip details, OUT generated TripID |
| PR_UPDATE_TRIP_TIP | Update a trip's tip amount | IN TripID, IN OUT tip amount |
| PR_UPDATE_TRIP_PAYMENT | Change a trip's payment type | IN TripID, IN PaymentTypeID |
| PR_DELETE_TRIP | Delete a selected trip | IN TripID |
| PR_VENDOR_TRIP_REPORT | Process and report trips for a vendor | IN VendorID |

These procedures solve common database tasks. They belong in Oracle because the database can validate data and protect relationships regardless of which application accesses it.

## 3. Planned Functions

| Function | Purpose |
|---|---|
| FN_TRIP_DURATION | Calculate trip duration in minutes |
| FN_TRIP_TOTAL | Calculate a trip's total amount from its charges |
| FN_VENDOR_TRIP_COUNT | Return the number of trips for a vendor |
| FN_VENDOR_TRIP_REVENUE | Return the total recorded revenue for a vendor |

Functions will be used in SQL queries, reports and other PL/SQL programs.

## 4. Package

Package name: PKG_TRIP_MANAGEMENT

The package will group related trip procedures and functions.

Public subprograms will provide trip management operations. A private validation procedure will remain in the package body so users cannot call it directly.

## 5. Explicit Cursor and Bulk Processing

The procedure PR_VENDOR_TRIP_REPORT will use an explicit cursor to retrieve trips belonging to a selected vendor.

It will use BULK COLLECT with LIMIT to retrieve records in batches instead of processing one row at a time.

This is useful when a vendor has many trip records because batch processing can reduce communication between the PL/SQL and SQL engines.

## 6. Window Functions

Four analytical queries will answer these business questions:

1. RANK: Which vendors generate the highest trip revenue?
2. LAG: How does daily revenue compare with the previous day?
3. LEAD: What is the next trip's pickup time for a vendor?
4. Running total: How does cumulative trip revenue change over time?

These results can help management compare vendor performance, monitor revenue trends and understand trip schedules.

## 7. Exception Handling

Every procedure and function will handle relevant errors.

Examples include:

- NO_DATA_FOUND: The requested trip or vendor does not exist.
- DUP_VAL_ON_INDEX: A duplicate unique value was entered.
- VALUE_ERROR: An invalid value or conversion was encountered.
- INVALID_NUMBER: A value cannot be converted to a number.
- User-defined exceptions: Invalid trip dates, negative amounts or other business-rule violations.

Errors will be presented using understandable messages with RAISE_APPLICATION_ERROR where appropriate.

## 8. Transactions

COMMIT and ROLLBACK will normally be controlled by the program or script that calls a procedure.

This allows several related operations to succeed or fail together.

SAVEPOINT will be used when a transaction needs a partial rollback.

The tests will demonstrate that a failed operation does not leave unwanted changes in the database.

## 9. Design Questions

### 1. Why should the business logic live in the database?

Trip insertion, trip updates, calculations and validation are central operations of the system. Keeping these rules in Oracle ensures that they are applied consistently, even when different applications access the database.

### 2. How will the code adapt to column changes?

The code will use column-anchored declarations such as table.column%TYPE and table%ROWTYPE instead of repeating data types manually.

### 3. How will changing values be managed?

Values such as TripID, VendorID and PaymentTypeID will be supplied through parameters or retrieved from lookup tables. Reusable settings such as batch size will be declared as constants rather than repeated throughout the code.

### 4. Which errors can occur?

The code may encounter missing records, invalid values, duplicate values, foreign-key violations and other Oracle errors. Exception handlers will convert these into understandable messages.

### 5. Where should COMMIT happen?

COMMIT should normally happen in the calling program rather than inside individual procedures. This gives the caller control over the complete transaction and allows rollback if a later operation fails.

### 6. What do the window functions tell the business?

RANK identifies high-revenue vendors. LAG compares daily revenue with the previous day. LEAD helps examine the sequence of trips. Running totals show cumulative revenue over time.

### 7. How will compilation be verified?

USER_OBJECTS will be used to check object status. USER_ERRORS will be queried to identify compilation errors.

### 8. What naming convention will be used?

- Procedures: PR_
- Functions: FN_
- Packages: PKG_
- Cursors: CUR_
- Exceptions: EX_
- Parameters: P_
- Variables: V_
- Constants: C_

Consistent naming makes the code easier to understand, maintain and debug.

## 10. Testing Strategy

Every procedure and function will be tested with:

- Normal valid inputs.
- Boundary and edge-case inputs.
- Invalid inputs.
- Expected results compared with actual results.
- Transaction tests using COMMIT, ROLLBACK and SAVEPOINT.

Test results will be recorded in the tests folder, with screenshots showing the Oracle PDB connection.

## 11. Project Tables

The PL/SQL programs will use the existing Phase IV tables:

- VENDOR
- LOCATION
- RATE_CODE
- PAYMENT_TYPE
- TRIP
