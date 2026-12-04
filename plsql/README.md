
# Phase V — PL/SQL Development

## Project

Tourist Transport and Trip Management System

## 1. Project Business Logic

The system manages taxi trip records, vendors, locations, rate codes and payment types.

PL/SQL enforces business rules, performs trip operations, calculates trip information and analyses trip activity directly in Oracle.

## 2. Implemented Procedures

| Procedure | Purpose | Parameters |
|---|---|---|
| PR_ADD_TRIP | Adds a new trip record | IN trip details, OUT generated TripID |
| PR_UPDATE_TRIP_TIP | Updates a trip's tip amount | IN TripID, IN OUT tip amount |
| PR_UPDATE_TRIP_PAYMENT | Changes a trip's payment type | IN TripID, IN PaymentTypeID |
| PR_DELETE_TRIP | Deletes a selected trip | IN TripID, OUT deleted count |
| PR_VENDOR_TRIP_REPORT | Processes and reports trips for a vendor | IN VendorID |

These procedures solve common database tasks. They belong in Oracle because the database can validate data and protect relationships regardless of which application accesses it.

## 3. Implemented Functions

| Function | Purpose |
|---|---|
| FN_TRIP_DURATION | Calculates trip duration in minutes |
| FN_TRIP_TOTAL | Retrieves the recorded total amount for a trip |
| FN_VENDOR_TRIP_COUNT | Returns the number of trips for a vendor |
| FN_VENDOR_TRIP_REVENUE | Returns the total recorded revenue for a vendor |

Functions can be used in SQL queries, reports and other PL/SQL programs.

## 4. Package

Package name: `PKG_TRIP_MANAGEMENT`

The package groups related trip management procedures and functions.

Its public subprograms are:

- ADD_TRIP
- GET_TRIP_DURATION
- GET_TRIP_TOTAL
- GET_VENDOR_REVENUE

A private validation procedure named `VALIDATE_TRIP` is included in the package body so users cannot call it directly.

The package specification and body were compiled successfully and tested.

## 5. Explicit Cursor and Bulk Processing

The procedure `PR_VENDOR_TRIP_REPORT` uses an explicit cursor to retrieve trips belonging to a selected vendor.

It uses `BULK COLLECT` with `LIMIT 100` to retrieve records in batches instead of processing one row at a time.

This is useful when a vendor has many trip records because batch processing can reduce communication between the PL/SQL and SQL engines.

## 6. Window Functions

Four analytical queries were implemented to answer these business questions:

1. **RANK:** Which vendors generate the highest trip revenue?
2. **LAG:** How does daily revenue compare with the previous day?
3. **LEAD:** What is the next trip's pickup time for a vendor?
4. **Running total:** How does cumulative trip revenue change over time?

These results can help management compare vendor performance, monitor revenue trends and understand trip schedules.

## 7. Exception Handling

Exception handling is included in the procedures and functions to manage relevant errors.

Examples include:

- `NO_DATA_FOUND`: The requested trip or vendor does not exist.
- `DUP_VAL_ON_INDEX`: A duplicate unique value was entered.
- `VALUE_ERROR`: An invalid value or conversion was encountered.
- User-defined exceptions: Invalid trip dates, negative amounts or other business-rule violations.

Errors are presented using understandable messages with `RAISE_APPLICATION_ERROR` where appropriate.

## 8. Transactions

COMMIT and ROLLBACK are normally controlled by the program or script that calls a procedure.

This allows several related operations to succeed or fail together.

SAVEPOINT is used when a transaction needs a partial rollback.

The tests demonstrate that a failed operation does not leave unwanted changes in the database.

The project demonstrates:

- COMMIT to save changes permanently.
- ROLLBACK to undo changes.
- SAVEPOINT to mark a transaction point.
- ROLLBACK TO SAVEPOINT to undo selected changes.

## 9. Design Questions

### 1. Why should the business logic live in the database?

Trip insertion, trip updates, calculations and validation are central operations of the system. Keeping these rules in Oracle ensures that they are applied consistently, even when different applications access the database.

### 2. How will the code adapt to column changes?

The code uses column-anchored declarations such as `table.column%TYPE` and `table%ROWTYPE` instead of repeating data types manually.

### 3. How will changing values be managed?

Values such as TripID, VendorID and PaymentTypeID are supplied through parameters or retrieved from lookup tables. Reusable settings such as batch size are declared as constants rather than repeated throughout the code.

### 4. Which errors can occur?

The code may encounter missing records, invalid values, duplicate values, foreign-key violations and other Oracle errors. Exception handlers provide understandable messages for relevant errors.

### 5. Where should COMMIT happen?

COMMIT normally happens in the calling program rather than inside individual procedures. This gives the caller control over the complete transaction and allows rollback if a later operation fails.

### 6. What do the window functions tell the business?

RANK identifies high-revenue vendors. LAG compares daily revenue with the previous day. LEAD helps examine the sequence of trips. Running totals show cumulative revenue over time.

### 7. How is compilation verified?

`USER_OBJECTS` is used to check object status, while `USER_ERRORS` can identify compilation errors.

All created PL/SQL objects were checked and showed `VALID` status.

### 8. What naming convention is used?

- Procedures: `PR_`
- Functions: `FN_`
- Packages: `PKG_`
- Cursors: `CUR_`
- Exceptions: `EX_`
- Parameters: `P_`
- Variables: `V_`
- Constants: `C_`

Consistent naming makes the code easier to understand, maintain and debug.

## 10. Testing Strategy

The procedures, functions and package were tested using:

- Normal valid inputs.
- Boundary and edge-case inputs.
- Invalid inputs.
- Expected results compared with actual results.
- Transaction tests using COMMIT, ROLLBACK and SAVEPOINT.
- Partial-failure rollback tests.
- Package insertion tests.

Test scripts include:

- `12_plsql_function_tests.sql`
- `13_invalid_input_tests.sql`
- `14_transaction_tests.sql`
- `15_partial_failure_rollback.sql`
- `16_package_add_trip_test.sql`

Test results are recorded in the tests folder. Screenshots provide evidence of successful execution and the Oracle PDB connection.

All PL/SQL objects were checked and compiled successfully with VALID status.

## 11. Project Tables

The PL/SQL programs use the existing Phase IV tables:

- VENDOR
- LOCATION
- RATE_CODE
- PAYMENT_TYPE
- TRIP
