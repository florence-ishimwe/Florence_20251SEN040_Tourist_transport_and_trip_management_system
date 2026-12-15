# Oracle APEX Innovation – Tourist Transport and Trip Management System

## 1. Introduction

Oracle Application Express (APEX) was selected as the innovation component of the Tourist Transport and Trip Management System.

The application provides a web-based interface connected to the Oracle database. It allows users to view transport trip records, vendor information, locations, payment types and analytical results.

The application demonstrates how an Oracle database can be accessed through an interactive web interface.

## 2. Technology Used

| Component | Version / Details |
|---|---|
| Oracle Database | Oracle Database 21c XE |
| Oracle APEX | 24.2 |
| Oracle REST Data Services (ORDS) | 26.3.2 |
| Java | 17.0.12 |
| Workspace | TTM_WORKSPACE |
| Application ID | 102 |
| Database Schema | FLORENCE_ADMIN |
| PDB | WED_20251SEN040_FLORENCE_TTM_DB |

## 3. Application Features

The application currently contains the following pages:

| Page | Description |
|---|---|
| Home | Displays a welcome message and system overview. |
| Trips | Displays trip records using an interactive report. |
| Vendors | Displays vendor information. |
| Locations | Displays location records. |
| Payment Types | Displays available payment types. |
| Dashboard | Displays summary cards and analytical charts. |

## 4. Dashboard Information

The dashboard presents the following summary information:

- Total trips: 1,000
- Total vendors: 2
- Total locations: 115
- Total revenue: 25,193.74

It also provides charts showing:

- Trips by payment type.
- Trips by vendor.
- Revenue by payment type.

## 5. Database Connection

The APEX application uses the `FLORENCE_ADMIN` database schema in the project PDB.

Oracle REST Data Services (ORDS) provides the connection between the APEX application and the Oracle Database.

The application reads information from the project's database tables and presents it through reports and charts.

## 6. Business Rules and Database Logic

The main business rules are implemented in Oracle PL/SQL.

These include:

- Trip validation.
- Date and working-day validation.
- Holiday-related restrictions.
- Database triggers.
- Audit logging.
- Access control.
- SQL injection protection.

The APEX interface is not intended to replace database-level validation. Database rules remain enforced in Oracle.

## 7. How to Run the Application

### Prerequisites

- Oracle Database 21c XE must be running.
- The project PDB must be available.
- Oracle APEX must be installed.
- ORDS must be configured.

### Starting ORDS

On the Windows computer where ORDS is installed, open Command Prompt and run:

```cmd
C:\ords\bin\ords.exe --config C:\ords_config serve
