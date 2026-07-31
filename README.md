# Sprint 1 - Task 5

## BL_3NF Physical Data Model

### Overview
This project implements a complete BL_3NF layer in PostgreSQL 15.

## Folder Structure
- ddl/ddl_bl_3nf.sql
- dml/dml_bl_3nf.sql
- procedures/procedures.sql
- validation/validation_queries.sql

## Features
- 3NF Physical Data Model
- Surrogate Keys
- Source Tracking
- Default (-1 / n.a.) Records
- Foreign Keys
- Customer SCD Type 2
- Rerunnable DDL/DML Scripts

## Main Model

Location:
Countries -> Regions -> States -> Cities -> Addresses

Customer:
Customer Segments -> Customers (SCD Type 2)

Product:
Categories -> Subcategories -> Products

Sales:
Employees
Ship Modes
Payment Types
Orders
Order Items
Payments

## Validation
Validation script checks:
- Row counts
- Default records
- Foreign keys
- Duplicate business keys
- SCD Type 2 consistency
- Source vs Target counts
