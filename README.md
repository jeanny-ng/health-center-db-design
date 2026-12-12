# Health Center Database Management System

## Overview

This project focuses on the design and implementation of a relational database management system for a Health Center using **Microsoft SQL Server**. It aims to establish a structured, normalized, and efficient database architecture to manage healthcare-related information while maintaining data integrity, query performance, and operational consistency.

The project emphasizes practical database engineering concepts, including Entity-Relationship Modeling, database normalization, indexing strategies, advanced SQL queries, stored procedures, triggers, and database activity logging.

## Technical Stack

| Category | Technologies & Concepts |
|---|---|
| Database Management System | Microsoft SQL Server |
| Database Design | Entity-Relationship Diagram (ERD), Relational Data Modeling |
| Database Normalization | First Normal Form (1NF), Second Normal Form (2NF), Third Normal Form (3NF) |
| Querying | SQL, Joins, Subqueries, Aggregate Functions |
| Performance Optimization | Database Indexing, Query Optimization |
| Database Automation | Stored Procedures, Triggers |
| Data Integrity | Primary Keys, Foreign Keys, Constraints, Transactions |
| Auditing & Monitoring | Database Logging, Audit Trails |

## Database Architecture & ERD

The database architecture follows a relational data model designed to establish structured relationships between healthcare-related entities.

The Entity-Relationship Diagram (ERD) illustrates:
- Entities and their corresponding attributes.
- Primary and foreign key relationships.
- One-to-One, One-to-Many, and Many-to-Many relationships.
- Referential integrity between related tables.

### Entity-Relationship Diagram

![Health Center Database ERD](health-centre-erd.png)

### Database Design Principles

- Applied relational database modeling to organize healthcare information into logically connected entities.
- Established primary keys and foreign keys to maintain entity integrity and referential integrity.
- Designed relationships to minimize unnecessary data duplication and improve data consistency.
- Applied normalization principles up to Third Normal Form (3NF).

## Key Technical Implementations

### 1. Database Normalization (3NF)

Applied database normalization principles to improve data organization, reduce redundancy, and maintain data integrity.

Implementation includes:
- **1NF:** Ensured atomic attribute values and eliminated repeating groups.
- **2NF:** Eliminated partial dependencies by ensuring non-key attributes depend on the entire candidate key.
- **3NF:** Eliminated transitive dependencies to ensure non-key attributes depend only on candidate keys.

These practices help maintain consistency and simplify database maintenance.

### 2. Database Indexing & Query Optimization

Implemented indexing strategies to improve data retrieval efficiency and optimize query execution.

Technical considerations include:
- Created clustered and nonclustered indexes based on query requirements.
- Identified frequently queried columns as potential indexing candidates.
- Considered indexing strategies for primary keys and foreign keys.
- Evaluated query execution plans to identify potential performance bottlenecks.
- Analyzed the trade-offs between read performance, storage overhead, and write operations.

### 3. Advanced SQL Queries

Developed SQL queries to retrieve, manipulate, and analyze healthcare-related information.

SQL techniques include:
- INNER JOIN and other relational joins.
- Nested queries and correlated subqueries.
- Aggregate functions and GROUP BY operations.
- Conditional expressions using CASE WHEN.
- Data filtering, sorting, and grouping.

These queries support complex data retrieval and reporting requirements.

### 4. Stored Procedures

Implemented stored procedures to encapsulate frequently executed database operations and centralize business logic.

Key considerations include:
- Parameterized stored procedures.
- Reusable SQL operations.
- Input validation and error handling.
- Transaction management.
- Consistent execution of database operations.

### 5. Triggers & Automated Database Operations

Implemented database triggers to automatically execute predefined operations in response to specific database events.

Applications include:
- Monitoring INSERT, UPDATE, and DELETE operations.
- Maintaining data consistency across related operations.
- Automating selected database management tasks.
- Capturing changes for auditing purposes.

### 6. Database Logging & Auditing

Designed a logging mechanism to record relevant database activities and maintain an audit trail.

Logging considerations include:
- Recording INSERT, UPDATE, and DELETE operations.
- Capturing affected records and operation types.
- Tracking timestamps of database changes.
- Identifying the user or database session responsible for an operation, where available.
- Maintaining historical records to support auditing and troubleshooting.

The logging mechanism improves database traceability and provides visibility into data modifications.

## Project Structure

The repository contains the database design diagram, SQL scripts for database creation and configuration, and implementations of various database management functionalities.

```text
health-center-db-design/
│
├── README.md
├── health-centre-erd.png
│
├── healthcenter-drop-all-objects.sql
├── healthcenter-create-tables.sql
├── healthcenter-insert-data.sql
├── healthcenter-index.sql
├── healthcenter-query-and-trigger.sql
├── healthcenter-store-procedure.sql
└── healthcenter-log.sql
```

### File Descriptions

| File | Description |
|---|---|
| `README.md` | Project documentation, database architecture, and technical implementations. |
| `health-centre-erd.png` | Entity-Relationship Diagram illustrating database entities, attributes, and relationships. |
| `healthcenter-drop-all-objects.sql` | SQL script for removing existing database objects. |
| `healthcenter-create-tables.sql` | Creates database tables, primary keys, foreign keys, and constraints. |
| `healthcenter-insert-data.sql` | Populates database tables with sample healthcare-related records. |
| `healthcenter-index.sql` | Implements database indexing strategies to improve query performance. |
| `healthcenter-query-and-trigger.sql` | Contains SQL queries and database triggers for data retrieval and automated operations. |
| `healthcenter-store-procedure.sql` | Implements stored procedures for reusable database operations. |
| `healthcenter-log.sql` | Implements database logging mechanisms to track data modifications and maintain audit records. |

*The directory structure above is a suggested organization and should be adjusted to match the actual repository.*

## Learning Outcomes

Through this project, I developed practical knowledge and understanding of:

- Relational database architecture and Entity-Relationship Modeling.
- Database normalization and functional dependencies.
- SQL query development and relational data manipulation.
- Database indexing and query performance optimization.
- Stored procedures and trigger-based automation.
- Transaction management and data integrity.
- Database logging, auditing, and change tracking.

## Purpose

This project demonstrates practical application of relational database design and SQL development, with an emphasis on building structured, maintainable, and efficient database systems.

It also provides a foundation for understanding database technologies and data management practices relevant to Data Analytics, Business Intelligence, and backend data infrastructure.
