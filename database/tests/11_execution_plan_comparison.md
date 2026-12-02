# Execution Plan Comparison

## Project
Tourist Transport and Trip Management System

## Objective
To examine how Oracle chooses execution plans when searching
the TRIP table using indexed columns.

## Test 1: VendorID Search

Query:
```sql
SELECT *
FROM TRIP
WHERE VendorID = 1;
