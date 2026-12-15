
# TOURIST TRANSPORT AND TRIP MANAGEMENT SYSTEM
## Final Project Presentation

### Slide 1: Title

**Tourist Transport and Trip Management System**

- Student Name: Ishimwe Florence
- Student ID: 20251SEN040
- Group: C
- Course: Database Management Systems
- Database: Oracle Database 21c XE
- PDB: WED_20251SEN040_FLORENCE_TTM_DB
- Instructor: Eric Maniraguha
- GitHub: https://github.com/florence-ishimwe/Florence_20251SEN040_Tourist_transport_management_system

**GitHub Repository:**

https://github.com/florence-ishimwe/Florence_20251SEN040_Tourist_transport_and_trip_management_system

---

### Slide 2: Background and Problem

**Project Context**

The project focuses on developing a centralized database solution for organizing and analyzing transport trip information.

**Problem Statement**

Transport operations require reliable management of trip records, vendors, pickup and drop-off locations, payment types and financial information.

Poorly organized records can lead to:

- Inconsistent or inaccurate trip information.
- Difficulties retrieving transport records.
- Limited reporting and analysis.
- Weak data validation and control.
- Challenges monitoring revenue and trip activity.

**Who Benefits?**

- Transport operators.
- Database administrators.
- Management and reporting staff.
- Users who need transport information.

---

### Slide 3: Solution and Objectives

**Proposed Solution**

An Oracle relational database system that stores, validates, manages and analyzes transport trip records.

**Main Objective**

To develop a centralized database system that improves transport data management, integrity, security and reporting.

**Specific Objectives**

1. Store and organize trip information.
2. Manage vendor, location and payment-type records.
3. Apply primary keys, foreign keys and constraints.
4. Implement PL/SQL procedures, functions and packages.
5. Apply triggers and auditing for business-rule enforcement.
6. Provide an interactive reporting interface using Oracle APEX.

---

### Slide 4: Data Source and Database Design

**Dataset Source**

New York City Taxi and Limousine Commission (NYC TLC).

Dataset: January 2023 Yellow Taxi Trip Records.

Source: https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page

**Dataset Information**

- Original dataset: 3,066,766 records.
- Working sample: 1,000 records.
- Original file format: Parquet.
- Working sample: Excel.
- Dataset columns: 19.

**Database Design**

Main tables:

- TRIP
- VENDOR
- LOCATION
- RATE_CODE
- PAYMENT_TYPE

Additional database objects support staging, holiday management and auditing.

**Database Environment**

- Oracle Database 21c XE.
- Schema: FLORENCE_ADMIN.
- Tablespaces: TTM_DATA, TTM_IDX and TTM_TEMP.

**ERD:** Insert your ERD image here.

---

### Slide 5: Business Process

**Main Process: Trip Data Management**

1. Obtain the original NYC TLC dataset.
2. Inspect and prepare the working dataset.
3. Design the relational database.
4. Create tables and integrity constraints.
5. Load the prepared trip records.
6. Apply PL/SQL business logic.
7. Enforce business rules using triggers.
8. Record database activities through auditing.
9. Display information through Oracle APEX reports and dashboards.

**Business Process Model:** Insert your Phase I BPM diagram here.

---

### Slide 6: PL/SQL Approach

**Implemented PL/SQL Features**

| Feature | Implementation |
|---|---|
| Procedures | Add, update and delete trips; vendor trip reporting |
| Functions | Calculate trip duration, trip totals and vendor statistics |
| Packages | PKG_TRIP_MANAGEMENT groups related trip operations |
| Cursors | Process vendor trip reports |
| Bulk processing | BULK COLLECT with LIMIT 100 |
| Exceptions | Handle invalid input and database errors |
| Transactions | COMMIT, ROLLBACK and SAVEPOINT |
| Analytics | RANK, LAG, LEAD and running revenue totals |

**Examples**

- PR_ADD_TRIP
- PR_UPDATE_TRIP_TIP
- PR_DELETE_TRIP
- FN_TRIP_DURATION
- FN_TRIP_TOTAL
- PKG_TRIP_MANAGEMENT

---

### Slide 7: Triggers, Security and Auditing

**Database Business Rules**

- Weekday and holiday restrictions.
- Validation of trip operations.
- Protection of important reference data.
- Trigger-based enforcement of business rules.

**Security**

- Employee role: TTM_EMPLOYEE_ROLE.
- Database privileges assigned through roles.
- SQL injection protection using safe SQL practices and bind variables.
- Unauthorized database access restricted by privileges.

**Auditing**

- Audit records for database operations.
- Capture of user, date, table, operation and result.
- Recording of denied operations.

**Demonstration Evidence**

- Show a denied DML operation.
- Display its corresponding audit record.
- Show the access-control and SQL injection protection tests.

**Screenshots:** Insert security and audit screenshots here.

---

### Slide 8: Innovation – Oracle APEX

**Innovation Tool**

Oracle Application Express (APEX) 24.2.

The application is connected to the Oracle database and provides an interactive interface for viewing transport information.

**Implemented Pages**

- Home – system overview.
- Trips – interactive trip report.
- Vendors – vendor report.
- Locations – location report.
- Payment Types – payment-type report.
- Dashboard – summary cards and charts.

**Dashboard Features**

- Total trips.
- Number of vendors.
- Number of locations.
- Revenue summary.
- Trips by payment type.
- Trips by vendor.
- Revenue by payment type.

**Innovation Demonstration**

Show the live APEX application and explain how its reports retrieve information from the Oracle database.

**Screenshots:** Insert APEX screenshots here.

---

### Slide 9: Results and Data Pipeline

**Implementation Results**

| Metric | Result |
|---|---:|
| Trips analyzed | 1,000 |
| Vendors | 2 |
| Locations | 115 |
| Payment types | 4 |
| Total revenue | 25,193.74 |

**Data Pipeline**

Raw Dataset → Data Quality and Preparation → Database Design → Oracle Storage → Data Loading and PL/SQL → Triggers, Security and Audit → Oracle APEX → Final Results.

**Data Pipeline Diagram:** Insert `docs/pipeline/data_pipeline.png` here.

**Outcome**

The project demonstrates relational database design, data integrity, PL/SQL programming, business-rule enforcement, auditing and interactive reporting.

---

### Slide 10: Conclusion and Future Work

**Conclusion**

The project demonstrates how Oracle Database 21c XE can be used to manage and analyze transport trip records.

The implementation includes:

- Relational database tables and constraints.
- PL/SQL procedures, functions and packages.
- Triggers and business-rule validation.
- Security controls and audit logging.
- Oracle APEX reports and dashboards.
- A documented data pipeline.

**Limitations**

- The dataset represents New York taxi trips, not actual Rwandan tourism company bookings.
- The current APEX application focuses on reporting and visualization.
- Live GPS tracking and online booking are not implemented.

**Future Improvements**

- Add customer, driver and vehicle management.
- Introduce booking and reservation functionality.
- Add controlled data-entry forms.
- Integrate GPS tracking and notifications.
- Expand reporting and analytics.

**Thank You!**

---

### References

- New York City Taxi and Limousine Commission. (2023). *TLC trip record data*. https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page
- Oracle. (n.d.). *Oracle Database documentation*. https://docs.oracle.com/en/database/
- Hartleb, P., Friedrich, M., & Richter, B. (2022). *Vehicle scheduling for on-demand vehicle fleets in macroscopic travel demand models*. Transportation.
- Al-Hawari, F., Al-Sammarraie, M., & Al-Khaffaf, H. (2020). *Design, validation, and comparative analysis of a private bus location tracking information system*. Journal of Advanced Transportation.
