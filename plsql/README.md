# Phase V — PL/SQL Implementation

## Project
Tourist Transport and Trip Management System

## 1. Business Problems Solved

The system uses PL/SQL to manage trip records, update trip information,
calculate trip duration and revenue, and generate vendor reports.

Database-side logic helps maintain data consistency and enforce business
rules close to the stored data.

## 2. Procedures

Five procedures were created:

1. PR_ADD_TRIP — Adds a new trip.
2. PR_UPDATE_TRIP_TIP — Updates a trip's tip amount.
3. PR_UPDATE_TRIP_PAYMENT — Changes a trip's payment type.
4. PR_DELETE_TRIP — Deletes a trip.
5. PR_VENDOR_TRIP_REPORT — Displays trips belonging to a vendor.

The procedures use IN, OUT and IN OUT parameters.

## 3. Functions

Four functions were created:

1. FN_TRIP_DURATION — Calculates trip duration in minutes.
2. FN_TRIP_TOTAL — Retrieves a trip's total amount.
3. FN_VENDOR_TRIP_COUNT — Counts trips for a vendor.
4. FN_VENDOR_TRIP_REVENUE — Calculates total revenue for a vendor.

## 4. Package

PKG_TRIP_MANAGEMENT groups related trip operations.

It contains:
- ADD_TRIP
- GET_TRIP_DURATION
- GET_TRIP_TOTAL
- GET_VENDOR_REVENUE

It also contains a private validation procedure named VALIDATE_TRIP.

## 5. Cursor and Bulk Processing

PR_VENDOR_TRIP_REPORT uses an explicit cursor and BULK COLLECT
with LIMIT 100 to retrieve vendor trip records in batches.

## 6. Window Functions

Four analytical queries were implemented:

1. RANK — Ranks vendors by total revenue.
2. LAG — Compares daily revenue with the previous day.
3. LEAD — Identifies the next trip pickup time for each vendor.
4. SUM OVER — Calculates running revenue over time.

These analyses help understand vendor performance, daily revenue
changes and trip scheduling patterns.

## 7. Exception Handling

Exception handling was implemented to manage errors such as:

- NO_DATA_FOUND
- DUP_VAL_ON_INDEX
- Invalid input values
- Missing trip records
- Other unexpected errors

User-friendly error messages are provided.

## 8. Transactions

The project demonstrates:

- COMMIT to save changes permanently.
- ROLLBACK to undo changes.
- SAVEPOINT to mark a transaction point.
- ROLLBACK TO SAVEPOINT to undo selected changes.

A partial-failure test demonstrated that earlier changes could be
rolled back when a later operation failed.

## 9. Testing and Compilation

The procedures, functions and package were tested.

Tests included successful operations, invalid inputs, missing records,
and transaction handling.

All PL/SQL objects were checked using USER_OBJECTS and showed
VALID status.

## 10. Data Type and Maintenance

Parameters use column-anchored types such as %TYPE to reduce
dependence on hardcoded data types.

The implementation retrieves business values from database tables
rather than relying on fixed values wherever possible.

## 11. Commit Placement

COMMIT is controlled by the calling transaction rather than being
placed inside every procedure. This allows the caller to decide
whether to save or roll back changes.
