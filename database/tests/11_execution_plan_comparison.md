
# Execution Plan Comparison

## Project
Tourist Transport and Trip Management System

## Objective
To examine how Oracle chooses execution plans when searching the TRIP table using indexed columns.

## Test 1: VendorID Search

**Query:**

```sql
EXPLAIN PLAN FOR
SELECT *
FROM TRIP
WHERE VendorID = 1;
```

**Execution Plan Result:**
- Operation: TABLE ACCESS FULL
- Table: TRIP
- Estimated Rows: 297
- Cost: 5
- Estimated Time: 1 second

## Test 2: PickupDateTime Search

**Query:**

```sql
EXPLAIN PLAN FOR
SELECT *
FROM TRIP
WHERE PickupDateTime >= TIMESTAMP '2023-01-01 00:00:00'
AND PickupDateTime < TIMESTAMP '2023-01-02 00:00:00';
```

**Execution Plan Result:**
- Operation: TABLE ACCESS FULL
- Table: TRIP
- Estimated Rows: 818
- Cost: 5
- Estimated Time: 1 second

## Comparison

| Search Column | Execution Plan | Cost |
|---|---|---:|
| VendorID | TABLE ACCESS FULL | 5 |
| PickupDateTime | TABLE ACCESS FULL | 5 |

## Explanation

Oracle selected full table scans for both queries instead of using indexes.

This is reasonable because the TRIP table contains only 1,000 records. Oracle estimates that scanning the entire table can be cheaper than accessing an index and retrieving the matching rows.

The indexes remain useful as the database grows and queries become more selective.

## Conclusion

The execution plans demonstrate that Oracle's optimizer chooses the execution method based on estimated cost. Creating an index does not guarantee that Oracle will use it for every query.
