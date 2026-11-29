
# Data Dictionary
## Tourist Transport and Trip Management System – Dataset Logical Design

This data dictionary describes the five entities, their columns, meanings, keys, and constraints. Oracle data types and column sizes will be added in Phase IV.

## 1. VENDOR

| Column | Meaning | Key | Requirement |
|---|---|---|---|
| VendorID | Identifies the taxi service provider | PK | Required, Unique |

## 2. LOCATION

| Column | Meaning | Key | Requirement |
|---|---|---|---|
| LocationID | Identifies a taxi pickup or drop-off location | PK | Required, Unique |

## 3. RATE_CODE

| Column | Meaning | Key | Requirement |
|---|---|---|---|
| RatecodeID | Identifies the trip rate category | PK | Required, Unique |

## 4. PAYMENT_TYPE

| Column | Meaning | Key | Requirement |
|---|---|---|---|
| PaymentTypeID | Identifies the payment method used for a trip | PK | Required, Unique |

## 5. TRIP

| Column | Meaning | Key | Requirement |
|---|---|---|---|
| TripID | Unique identifier for each trip | PK | Required, Unique |
| VendorID | Identifies the vendor providing the trip | FK | Required |
| PickupDateTime | Date and time when the trip started | — | Required |
| DropoffDateTime | Date and time when the trip ended | — | Required |
| PassengerCount | Number of passengers in the trip | — | Optional |
| TripDistance | Distance travelled during the trip | — | Required |
| RatecodeID | Identifies the rate category used | FK | Optional |
| StoreAndFwdFlag | Indicates whether the trip record was stored and forwarded | — | Optional |
| PickupLocationID | Identifies the trip's pickup location | FK | Required |
| DropoffLocationID | Identifies the trip's drop-off location | FK | Required |
| PaymentTypeID | Identifies the payment method | FK | Optional |
| FareAmount | Base fare charged for the trip | — | Optional |
| Extra | Additional charges | — | Optional |
| MTATax | MTA tax charged | — | Optional |
| TipAmount | Tip paid by the passenger | — | Optional |
| TollsAmount | Total toll charges | — | Optional |
| ImprovementSurcharge | Improvement surcharge charged | — | Optional |
| TotalAmount | Total amount charged for the trip | — | Optional |
| CongestionSurcharge | Congestion surcharge charged | — | Optional |
| AirportFee | Airport fee charged | — | Optional |

## 6. Relationships and Cardinality

| Parent Entity | Child Entity | Relationship | Description |
|---|---|---|---|
| VENDOR | TRIP | One-to-Many (1:M) | One vendor can provide many trips. |
| RATE_CODE | TRIP | One-to-Many (1:M) | One rate code can be used for many trips. |
| LOCATION | TRIP | One-to-Many (1:M) | One location can be the pickup location for many trips. |
| LOCATION | TRIP | One-to-Many (1:M) | One location can be the drop-off location for many trips. |
| PAYMENT_TYPE | TRIP | One-to-Many (1:M) | One payment type can be used for many trips. |

## 7. Key and Constraint Rules

- Each table has a primary key that uniquely identifies its records.
- Foreign keys in TRIP reference the primary keys of the related tables.
- A trip must have one vendor, one pickup location, and one drop-off location.
- Rate code and payment type may be optional where the source record does not provide them.
- Primary keys must be unique and cannot be NULL.
- Foreign key values must match existing records in their parent tables.

**Note:** Required and optional constraints are preliminary logical-design decisions. They must be checked against the complete dataset and lookup data before implementation in Oracle.

