# FoodServiceDB

A relational database design and Microsoft SQL Server implementation for a multi-branch food service operation, built as an Information Management final project (December 2026).

This repository documents the full normalization process—from an unnormalized flat table through 1NF, 2NF, and a connected 7-table 3NF schema—implemented using core relational SQL.

## Database Normalization Progression

To make the normalization steps directly inspectable inside the database, intermediate structures are preserved alongside the final schema:

| Stage | Table(s) | Purpose |
| :--- | :--- | :--- |
| **UNF** | `Order_UNF` | Initial unnormalized structure combining order-related data in a single table |
| **1NF** | `Order_1NF` | Enforces atomic values and removes repeating groups |
| **2NF** | `Orders_2NF` | Separates partial dependencies away from composite keys |
| **3NF** | `Branch`, `Employee`, `Menu`, `Inventory`, `Orders`, `OrderDetails`, `Payment` | Final normalized schema eliminating transitive dependencies |

## Final 3NF Schema Overview

* **`Branch`** — Stores branch records for the food service locations.
* **`Employee`** — Tracks staff assigned to branch operations.
* **`Menu`** — Maintains food and beverage offerings and item details.
* **`Inventory`** — Tracks stock and supply records.
* **`Orders`** — Stores customer order header records.
* **`OrderDetails`** — Connects orders to specific menu items and quantities.
* **`Payment`** — Records payment entries linked to customer orders.

## Entity-Relationship Diagrams

### Chen Notation
![FoodServiceDB Chen ERD](diagrams/erd-chen.png)

### Crow's Foot Notation
![FoodServiceDB Crow's Foot ERD](diagrams/erd-crows-foot.png)

## Repository Structure

```text
food-service-db/
├── README.md
├── sql/
│   ├── 01_create_tables.sql   # UNF, 1NF, 2NF, and 3NF table definitions & keys
│   ├── 02_sample_data.sql     # Synthetic sample rows for testing
│   └── 03_reports.sql         # Relational queries and summary reports
└── diagrams/
    └── erd-crows-foot.png               
	erd-chen.png
```

## Core SQL Concepts Applied

* Relational modeling with `PRIMARY KEY`, `FOREIGN KEY`, and `REFERENCES`
* Normalization from `UNF` → `1NF` → `2NF` → `3NF`
* Multi-table querying with `INNER JOIN`
* Data aggregation and filtering using `GROUP BY` and `HAVING`
* Built and tested in **Microsoft SQL Server (T-SQL)**

## How to Run

1. Open **SQL Server Management Studio (SSMS)** (or another SQL Server client).
2. Create a new database named `FoodServiceDB` and select it.
3. Run `sql/01_create_tables.sql`, followed by `sql/02_sample_data.sql` and `sql/03_reports.sql`, to build the schema, load test records, and inspect the query outputs.

## Planned Improvements (v2.0)

* Add production integrity rules (`UNIQUE`, `CHECK`, `DEFAULT`) and explicit transactions (`BEGIN TRANSACTION` / `COMMIT` / `ROLLBACK`).
* Expand reporting queries with `LEFT JOIN` (for unsold items and unpaid orders), CTEs (`WITH ... AS`), and window functions (`ROW_NUMBER()`, `RANK()`, `SUM() OVER`).
* Stress-test query performance and indexing on larger synthetic datasets using execution plans.
* Pair the database with a companion **Cisco Packet Tracer** branch network design (separate POS/staff and guest Wi-Fi VLANs) plus a troubleshooting guide.

## Author

**Jett Termulo**
BS Information Technology (2nd Year) — Pamantasan ng Lungsod ng Valenzuela