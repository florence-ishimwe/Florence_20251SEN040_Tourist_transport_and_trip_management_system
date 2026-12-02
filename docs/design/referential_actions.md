
# Referential Actions

## Project
Tourist Transport and Trip Management System

## Introduction
Referential actions define what happens to related records when a parent record is deleted.

The project uses three different delete behaviors.

## 1. ON DELETE CASCADE

**Relationship:** VENDOR to TRIP

When a vendor is deleted, all trips associated with that vendor are automatically deleted.

**Reason:** This demonstrates cascading deletion for dependent trip records in the test database.

## 2. ON DELETE SET NULL

**Relationship:** RATE_CODE to TRIP

When a rate code is deleted, the RatecodeID in the related trip is automatically changed to NULL.

**Reason:** A trip record can remain even when its rate code is no longer available.

## 3. Default NO ACTION

**Relationships:**
- LOCATION to TRIP through PickupLocationID.
- LOCATION to TRIP through DropoffLocationID.
- PAYMENT_TYPE to TRIP through PaymentTypeID.

Oracle prevents deleting a parent record while a trip still references it.

**Reason:** This protects important trip information and maintains referential integrity.

## 4. ON UPDATE CASCADE

Oracle Database does not support ON UPDATE CASCADE as a foreign-key action.

If a referenced key needs to change, the operation must be handled separately while preserving referential integrity.

## Conclusion

The project uses CASCADE, SET NULL, and NO ACTION to demonstrate different ways of maintaining referential integrity. All three behaviors were tested successfully using temporary records and rollback.
