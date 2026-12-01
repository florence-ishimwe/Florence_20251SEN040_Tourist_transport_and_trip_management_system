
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


## Phase IV 

## 1. VENDOR Table

**Purpose:** Stores taxi service providers identified in the NYC TLC dataset.

**Normalization:** Vendor information is separated from trip records to avoid repeating provider details.

**Primary Key:** VendorID, taken from the source dataset.

| Column | Data Type | NULL? | Constraint | Why / Description |
|---|---|---|---|---|
| VendorID | NUMBER(10) | No | PK | Uniquely identifies each taxi provider. |

## 2. LOCATION Table

**Purpose:** Stores taxi pickup and drop-off location identifiers.

**Normalization:** Location information is stored once and referenced by TRIP, avoiding repeated location records.

**Primary Key:** LocationID, taken from the source dataset.

| Column | Data Type | NULL? | Constraint | Why / Description |
|---|---|---|---|---|
| LocationID | NUMBER(10) | No | PK | Uniquely identifies each taxi zone. |

## 3. RATE_CODE Table

**Purpose:** Stores the rate categories used for taxi trips.

**Normalization:** Rate categories are separated from trip records to avoid repeating the same category information.

**Primary Key:** RatecodeID, taken from the source dataset.

| Column | Data Type | NULL? | Constraint | Why / Description |
|---|---|---|---|---|
| RatecodeID | NUMBER(10) | No | PK | Uniquely identifies a trip rate category. |

## 4. PAYMENT_TYPE Table

**Purpose:** Stores payment method identifiers used in taxi trips.

**Normalization:** Payment methods are separated from trip records to reduce repeated values.

**Primary Key:** PaymentTypeID, taken from the source dataset.

| Column | Data Type | NULL? | Constraint | Why / Description |
|---|---|---|---|---|
| PaymentTypeID | NUMBER(10) | No | PK | Uniquely identifies a payment method. |

## 5. TRIP Table

**Purpose:** Stores individual taxi trip records, including pickup and drop-off times, passenger information, distance, payment and fare details.

**Normalization:** TRIP references VENDOR, LOCATION, RATE_CODE and PAYMENT_TYPE through foreign keys. This reduces repeated reference information and supports Third Normal Form (3NF).

**Primary Key:** TripID is a generated surrogate key because the source dataset does not provide a unique trip identifier.

| Column | Data Type | NULL? | Constraint | Why / Description |
|---|---|---|---|---|
| TripID | NUMBER(10) | No | PK | Generated unique identifier for each trip. |
| VendorID | NUMBER(10) | No | FK | Identifies the taxi service provider. |
| PickupDateTime | TIMESTAMP | No | CK | Records when the trip started. |
| DropoffDateTime | TIMESTAMP | No | CK | Records when the trip ended. |
| PassengerCount | NUMBER(5) | Yes | CK | Records the number of passengers. |
| TripDistance | NUMBER(10,2) | No | CK | Records the distance travelled. |
| RatecodeID | NUMBER(10) | Yes | FK | Identifies the rate category. |
| StoreAndFwdFlag | CHAR(1) | Yes | CK | Indicates whether trip data was stored and forwarded. |
| PickupLocationID | NUMBER(10) | No | FK | Identifies the pickup taxi zone. |
| DropoffLocationID | NUMBER(10) | No | FK | Identifies the drop-off taxi zone. |
| PaymentTypeID | NUMBER(10) | Yes | FK | Identifies the payment method. |
| FareAmount | NUMBER(10,2) | No | CK | Records the base fare. |
| Extra | NUMBER(10,2) | Yes | — | Records additional charges. |
| MTATax | NUMBER(10,2) | Yes | — | Records the MTA tax. |
| TipAmount | NUMBER(10,2) | Yes | CK | Records the passenger tip. |
| TollsAmount | NUMBER(10,2) | Yes | CK | Records toll charges. |
| ImprovementSurcharge | NUMBER(10,2) | Yes | CK | Records the improvement surcharge. |
| TotalAmount | NUMBER(10,2) | No | CK | Records the total trip charge. |
| CongestionSurcharge | NUMBER(10,2) | Yes | CK | Records the congestion surcharge. |
| AirportFee | NUMBER(10,2) | Yes | CK | Records the airport fee. |

## 6. Relationships

| Parent Table | Child Table | Relationship | Foreign Key |
|---|---|---|---|
| VENDOR | TRIP | One-to-Many | VendorID |
| RATE_CODE | TRIP | One-to-Many | RatecodeID |
| LOCATION | TRIP | One-to-Many | PickupLocationID |
| LOCATION | TRIP | One-to-Many | DropoffLocationID |
| PAYMENT_TYPE | TRIP | One-to-Many | PaymentTypeID |

## 7. Normalization Summary

The database is designed to follow Third Normal Form (3NF):

- Each table has a primary key.
- Each column stores one value.
- Non-key attributes depend on the whole primary key.
- Reference information is separated into parent tables.
- Trip details are stored in the TRIP table.

**Note:** Data types, NULL rules and constraints are preliminary. They must be checked against the actual staging data before final table creation.
