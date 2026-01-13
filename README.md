# Relational Business Reporting System (RBR)

## Overview

The Relational Business Reporting System (RBR) is a SQL-based analytics project designed to simulate real-world business reporting requirements.

The system models customers, orders, products, order items, and payments using a normalized relational schema and generates actionable business insights through optimized SQL queries.

## Problem Statement

Small businesses often store transactional data but lack structured reporting systems to analyze revenue, customer behavior, and product performance efficiently.

This project solves that problem by designing a relational database and building optimized SQL queries to support operational and analytical reporting.

## Tech Stack

- MySQL
- SQL (DDL, DML, Joins, Aggregations, Window Functions)
- Git & GitHub

## Database Design

The database follows a normalized relational design with the following entities:

- Customers
- Products
- Orders
- OrderItems
- Payments

Primary keys, foreign keys, constraints, are used to ensure data integrity and performance.

## Key Features

- Normalized relational schema with enforced constraints
- 23 optimized SQL queries for business reporting
- Revenue analysis (monthly, category-wise, cumulative)
- Customer segmentation using CASE expressions
- Product performance and unsold product detection

## Query Coverage

The project includes queries covering:

- Multi-table JOINs
- GROUP BY and HAVING
- Subqueries
- CASE expressions
- Window functions

## Project Structure

RBR-System/
├── README.md        # Project overview and documentation
├── schema.sql       # Database schema and constraints
├── data.sql         # Sample data population
├── queries.sql      # Business and analytical queries
└── output.md        # Query outputs and explanations

## How to Run

1. Create a MySQL database.
2. Execute `schema.sql` to create tables.
3. Execute `data.sql` to insert sample data.
4. Run queries from `queries.sql`.
5. Review results in `output.md`.

## What This Project Demonstrates

- Strong understanding of relational database design
- Ability to write optimized, production-style SQL queries
- Practical experience with business analytics
- Performance-aware querying and indexing strategies



