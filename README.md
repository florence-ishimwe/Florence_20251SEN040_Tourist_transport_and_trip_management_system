# Tourist Transport and Trip Management System

## 1. Project Information

| Item | Details |
|---|---|
| Project Title | Tourist Transport and Trip Management System |
| Student Name | Ishimwe Florence |
| Student ID | 20251SEN040 |
| Group | C |
| Oracle PDB | `WED_20251SEN040_FLORENCE_TTM_DB` |
| Database Schema | `FLORENCE_ADMIN` |
| Repository | [GitHub Project Repository](https://github.com/florence-ishimwe/Florence_20251SEN040_Tourist_transport_and_trip_management_system) |

## 2. Project Description

The Tourist Transport and Trip Management System is a database project designed to organize and manage transport trip records and related information.

The project uses Oracle Database, SQL and PL/SQL to store trip information, manage vendors and locations, validate operations, process transactions and generate analytical reports.

The project uses the NYC Taxi and Limousine Commission (TLC) January 2023 Yellow Taxi dataset as a reference dataset for transport records and database development.

## 3. Problem Statement

Transport operations require accurate management of trip records, vendors, locations, payment types and schedules. Poor data management can result in inconsistent records, incorrect calculations, reporting difficulties and operational errors.

This project addresses these challenges by developing a centralized Oracle database system with structured tables, constraints, PL/SQL business logic, triggers, auditing and an interactive Oracle APEX interface.

## 4. Project Objectives

### Main Objective

To develop an Oracle-based database system for managing transport trip information and supporting reliable database operations and reporting.

### Specific Objectives

1. Store and organize transport trip records.
2. Manage vendor, location, rate code and payment type information.
3. Apply constraints and validation rules to maintain data integrity.
4. Develop PL/SQL procedures, functions and packages for trip operations.
5. Use cursors and bulk processing to process trip records.
6. Apply analytical SQL functions to examine trip activity and revenue.
7. Use triggers to enforce business rules and support auditing.
8. Develop an Oracle APEX interface connected to the Oracle database.

## 5. Dataset and Data Source

The project uses the **NYC Yellow Taxi Trip Records – January 2023** dataset.

- Source: New York City Taxi and Limousine Commission (TLC).
- Dataset page: https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page
- Original format: Parquet.
- Original size: Approximately 3,066,766 records.
- Working sample: 1,000 records.
- Number of columns: 19.
- Working sample format: Excel workbook.

The dataset is publicly available from the NYC TLC. Its use is subject to the terms and conditions provided by the TLC.

The dataset is used as a reference for transport trip information. It does not represent actual customer, driver or vehicle records belonging to a Rwandan transport company.

See the [Dataset Card](data/dataset_card.md) for the dataset description, source, usage terms and data-quality report.

## 6. Business Process Modeling

The business process was modeled using **draw.io (diagrams.net)**.

The Phase I process focuses on trip scheduling and booking management. It describes the process of receiving a trip request, checking availability, handling scheduling decisions and confirming a trip.

- Modeling tool: draw.io.
- Notation: BPMN-style swimlane diagram.
- Documentation and diagram: [Business Process Documents](docs/bussiness_process/).

## 7. Database Design

The database was designed and implemented in Oracle Database.

The implemented project tables include:

| Table | Purpose |
|---|---|
| VENDOR | Stores vendor identifiers. |
| LOCATION | Stores pickup and drop-off location identifiers. |
| RATE_CODE | Stores trip rate code information. |
| PAYMENT_TYPE | Stores payment type information. |
| TRIP | Stores taxi trip records and related trip information. |

The project also uses supporting staging, holiday and auditing objects.

The main TRIP table contains trip dates, passenger count, distance, location identifiers, payment type and fare-related information.

Database design documentation, including the ERD and data dictionary, is maintained in [docs/design](docs/design/).

## 8. Database Environment

The project was implemented using:

| Component | Technology |
|---|---|
| Database | Oracle Database 21c Express Edition |
| Database Language | SQL |
| Procedural Language | PL/SQL |
| Database Interface | Oracle SQL Developer |
| Web Interface | Oracle APEX 24.2 |
| Web Deployment | Oracle REST Data Services (ORDS) 26.3.2 |
| Modeling Tool | draw.io |
| Repository | GitHub |

### Oracle Database Configuration

- PDB name: `WED_20251SEN040_FLORENCE_TTM_DB`
- Schema: `FLORENCE_ADMIN`
- Data tablespace: `TTM_DATA`
- Index tablespace: `TTM_IDX`
- Temporary tablespace: `TTM_TEMP`

## 9. How to Run the Project

### Prerequisites

Install and configure:

1. Oracle Database 21c XE.
2. Oracle SQL Developer.
3. Oracle APEX.
4. Oracle REST Data Services (ORDS).
5. Java, as required by the ORDS installation.

Connect to the project PDB using the project schema credentials. Do not publish database passwords or other credentials in GitHub.

### Step 1: Database Setup

The setup scripts are located in `database/setup/`.

Run them in the documented setup order when creating a fresh environment:

1. `01_create_pdb.sql`
2. `02_create_user.sql`
3. `03_tablespaces.sql`
4. `04_archive_log.sql`
5. `05_verify.sql`

**Important:** PDB creation, user creation and tablespace scripts are setup scripts. Do not rerun them against an existing working database without checking their effects.

### Step 2: Create Database Objects

The DDL scripts are in `database/ddl/`.

Run in this order:

1. `01_create_tables.sql`
2. `02_constraints.sql`
3. `03_indexes.sql`
4. `04_views.sql`

### Step 3: Load and Clean Data

The DML scripts are in `database/dml/`.

Run in this order:

1. `05_staging_load.sql`
2. `06_clean.sql`
3. `07_load_tables.sql`

### Step 4: Install PL/SQL Objects

The PL/SQL implementation is organized into:

- `plsql/procedures/`
- `plsql/functions/`
- `plsql/packages/`
- `plsql/analytics/`
- `plsql/triggers/`

Follow the installation order and dependencies documented in [plsql/README.md](plsql/README.md). Compile and verify the objects before running the tests.

### Step 5: Run Database Tests

The database test scripts are located in `database/tests/`.

The test files include:

1. `08_constraint_tests.sql`
2. `09_cascade_tests.sql`
3. `10_validation.sql`
4. `11_execution_plan_comparison.md` — documentation of the execution-plan comparison.
5. `12_plsql_function_tests.sql`
6. `13_invalid_input_tests.sql`
7. `14_transaction_tests.sql`
8. `15_partial_failure_rollback.sql`
9. `16_package_add_trip_test.sql`
10. `17_phase6_dml_operation_tests.sql`

Run the tests in an appropriate test environment and review their expected results. Some tests modify or delete data, so check their contents before executing them against the main project database.

## 10. PL/SQL Development

The project uses PL/SQL to implement database business logic.

### Procedures

Implemented procedures include:

- `PR_ADD_TRIP`
- `PR_UPDATE_TRIP_TIP`
- `PR_UPDATE_TRIP_PAYMENT`
- `PR_DELETE_TRIP`
- `PR_VENDOR_TRIP_REPORT`

### Functions

Implemented functions include:

- `FN_TRIP_DURATION`
- `FN_TRIP_TOTAL`
- `FN_VENDOR_TRIP_COUNT`
- `FN_VENDOR_TRIP_REVENUE`

### Package

The project includes `PKG_TRIP_MANAGEMENT`, which groups related trip management operations.

Its public subprograms include:

- `ADD_TRIP`
- `GET_TRIP_DURATION`
- `GET_TRIP_TOTAL`
- `GET_VENDOR_REVENUE`

It also contains a private validation procedure named `VALIDATE_TRIP`.

### Cursors and Bulk Processing

The vendor trip report uses an explicit cursor and `BULK COLLECT` with `LIMIT 100` to process records in batches.

### Analytical SQL

The project uses analytical window functions:

- `RANK` for comparing vendor revenue.
- `LAG` for comparing daily revenue.
- `LEAD` for examining trip sequences.
- Running totals for cumulative revenue analysis.

### Exception Handling and Transactions

Exception handling manages errors such as missing records, duplicate values, invalid values and business-rule violations.

Transaction tests demonstrate:

- `COMMIT`
- `ROLLBACK`
- `SAVEPOINT`
- `ROLLBACK TO SAVEPOINT`

The procedures generally leave transaction control to the calling program.

## 11. Triggers, Security and Auditing

Phase VI introduced database-level business rules, access control and auditing.

The implementation includes:

- Holiday records and working-day validation.
- Rules restricting certain database operations on weekdays and applicable holidays.
- Simple triggers for database rule enforcement.
- A compound trigger for trip-related validation.
- Audit logging for database operations.
- Employee access control.
- SQL injection protection.

The trigger implementation is maintained in `plsql/triggers/`.

Important files include:

- `01_create_holidays.sql`
- `02_fn_check_workday.sql`
- `03_pr_write_audit.sql`
- `04_simple_triggers.sql`
- `05_trip_compound_trigger.sql`
- `06_phase6_date_testing_package.sql`
- `07_update_triggers_test_date.sql`
- `08_employee_access_control.sql`
- `09_sql_injection_protection.sql`

The security implementation is designed to ensure that database rules are enforced at the Oracle database level rather than relying only on the user interface.

## 12. Innovation: Oracle APEX Application

Oracle APEX was selected as the project's innovation.

The application connects to the Oracle database and provides a web interface for viewing trip information and analytical results.

**Environment:**

- Oracle APEX version: 24.2.
- ORDS version: 26.3.2.
- Workspace: `TTM_WORKSPACE`.
- Parsing schema: `FLORENCE_ADMIN`.
- Application ID: `102`.

### Implemented Application Pages

| Page | Functionality |
|---|---|
| Home | Welcome page and system overview. |
| Trips | Interactive trip report. |
| Vendors | Vendor records report. |
| Locations | Location records report. |
| Payment Types | Payment type report. |
| Dashboard | Summary cards and analytical charts. |

### Dashboard Results

The current dashboard displays:

- Total trips: 1,000.
- Total vendors: 2.
- Total locations: 115.
- Total revenue: 25,193.74.

It also includes charts for trips by payment type, trips by vendor and revenue by payment type.

The database business rules remain implemented in Oracle PL/SQL.

See [innovation/README.md](innovation/README.md) for the application setup, connection and demonstration instructions.

## 13. Data Pipeline

The project pipeline follows these main stages:

1. Obtain the original NYC TLC dataset.
2. Select the 1,000-record working sample.
3. Examine data quality and prepare the dataset.
4. Create the Oracle PDB and tablespaces.
5. Create tables, constraints, indexes and views.
6. Load and clean the data.
7. Implement PL/SQL business logic and analytical queries.
8. Apply triggers, security and auditing.
9. Connect the database to Oracle APEX.
10. Display reports and dashboard results.

The pipeline diagram will be available at:

`docs/pipeline/data_pipeline.png`

## 14. Challenges and Solutions

| Challenge | Solution |
|---|---|
| The original dataset was too large for the repository upload limit. | A 1,000-record working sample was used. |
| Unusual values were identified in the dataset. | Data-quality checks and cleaning scripts were implemented. |
| Database operations needed consistent validation. | PL/SQL procedures, functions and triggers were developed. |
| Related operations needed transaction control. | COMMIT, ROLLBACK and SAVEPOINT tests were implemented. |
| Users needed a way to view database information. | An Oracle APEX application with reports and a dashboard was created. |

## 15. Future Improvements

Possible future improvements include:

- Adding APEX forms for controlled trip data entry and updates.
- Expanding the application with additional management reports.
- Improving role-based access and user administration.
- Adding more comprehensive audit reporting.
- Expanding the dataset and analytical capabilities.

## 16. Project Documentation and Evidence

| Resource | Location |
|---|---|
| Database scripts | [database/](database/) |
| PL/SQL implementation | [plsql/](plsql/) |
| SQL queries | [queries/](queries/) |
| Dataset and dataset card | [data/](data/) |
| Business process documents | [docs/bussiness_process/](docs/bussiness_process/) |
| Database design | [docs/design/](docs/design/) |
| Screenshots | [screenshots/](screenshots/) |
| Test evidence | [tests/](tests/) |
| Trace files | [trace/](trace/) |
| Innovation documentation | [innovation/](innovation/) |
| Pipeline diagram | [docs/pipeline/](docs/pipeline/) |
| Presentation | [docs/presentation/](docs/presentation/) |

## 17. References

Al-Hawari, F., Al-Sammarraie, M., & Al-Khaffaf, H. (2020). Design, validation, and comparative analysis of a private bus location tracking information system. *Journal of Advanced Transportation*. https://doi.org/10.1155/2020/8895927

Distinctive Systems. (n.d.). *Coach Manager*. https://www.distinctive-systems.com/

Hartleb, P., Friedrich, M., & Richter, B. (2022). Vehicle scheduling for on-demand vehicle fleets in macroscopic travel demand models. *Transportation*. https://doi.org/10.1007/s11116-021-10205-4

National Institute of Statistics of Rwanda. (2024). *Rwanda Statistical Yearbook 2024*.

New York City Taxi and Limousine Commission. (2023). *TLC Trip Record Data: Yellow Taxi Trip Records (January 2023)*. https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page

Oracle. (n.d.). *Oracle Database Documentation*. https://docs.oracle.com/en/database/

---

**Project Repository:** https://github.com/florence-ishimwe/Florence_20251SEN040_Tourist_transport_and_trip_management_system
