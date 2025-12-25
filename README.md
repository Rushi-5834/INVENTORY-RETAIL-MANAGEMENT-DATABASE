# Inventory & Retail Management Database (MySQL)

This repository contains a **production-oriented, SQL-only Inventory & Retail Management system** built using **MySQL with the InnoDB engine**.

The project intentionally avoids any frontend or backend code to demonstrate how **real-world business logic, data consistency, and transactional safety** can be enforced **directly at the database level**.

---

## 👤 Author

**Rushikesh Mundaware**  
B.Tech (Information Technology) Student  
Aspiring SQL / Backend Developer

**Focus areas**

- MySQL & relational database design
- Transactions, triggers, and stored procedures
- Database-level business rule enforcement

This project was built as a **hands-on portfolio project**, focusing on real-world database workflows rather than academic examples.

---

## 🎯 Project Overview

The system models a realistic retail workflow involving:

- Products and categories
- Suppliers and warehouses
- Warehouse-level inventory tracking
- Customer orders and order items
- Partial and full payments
- Sales and inventory analytics

Critical rules such as **stock validation**, **order lifecycle handling**, and **payment correctness** are enforced using **constraints, triggers, stored procedures, and transactions**.

There is **no frontend or backend code** in this project by design.

---

## 🧩 Key Features

- SQL-only architecture (no UI, no API)
- Fully normalized schema (3NF+)
- InnoDB engine with ACID compliance
- Multi-warehouse inventory management
- Order placement with stock validation
- Partial and full payment handling
- Order cancellation with inventory restoration
- Stored procedures for core workflows
- Triggers to prevent invalid data states
- Views for dashboards and reporting
- Analytical queries for sales and inventory insights
- Performance-aware indexing using `EXPLAIN`

---

## 🗂️ Project Structure

```text
inventory-retail-management-sql/
│
├── README.md
│
├── 01_database_setup/
│   └── create_database.sql
│
├── 02_schema/
│   ├── categories.sql
│   ├── suppliers.sql
│   ├── products.sql
│   ├── warehouses.sql
│   ├── inventory_stock.sql
│   ├── customers.sql
│   ├── orders.sql
│   ├── order_items.sql
│   └── payments.sql
│
├── 03_constraints_and_indexes/
│   ├── foreign_keys.sql
│   ├── checks_and_uniques.sql
│   └── indexes.sql
│
├── 04_sample_data/
│   ├── insert_categories.sql
│   ├── insert_suppliers.sql
│   ├── insert_products.sql
│   ├── insert_warehouses.sql
│   ├── insert_inventory.sql
│   └── insert_customers.sql
│
├── 05_stored_procedures/
│   ├── add_product.sql
│   ├── restock_inventory.sql
│   ├── place_order.sql
│   ├── process_payment.sql
│   └── cancel_order.sql
│
├── 06_triggers/
│   ├── prevent_negative_stock.sql
│   └── inventory_validation.sql
│
├── 07_views/
│   ├── inventory_dashboard.sql
│   ├── low_stock_alert.sql
│   ├── sales_summary.sql
│   └── customer_orders_view.sql
│
├── 08_queries_and_reports/
│   ├── current_stock.sql
│   ├── low_stock_products.sql
│   ├── top_selling_products.sql
│   ├── monthly_revenue.sql
│   ├── fast_slow_moving_products.sql
│   └── warehouse_inventory_value.sql
│
├── 09_performance_tuning/
│   ├── explain_analysis.sql
│   └── optimization_notes.md
│
└── screenshots/
    ├── 01_database_created.png
    ├── 02_tables_created.png
    ├── schema_diagram.png
    ├── 03_constraints_indexes.png
    ├── 04_sample_data_inserted.png
    ├── 05_procedures_created.png
    ├── 06_procedure_execution.png
    ├── 07_trigger_validation.png
    ├── 08_view_output.png
    ├── 09_analytics_query.png
    └── explain_plan.png

```

Each directory contains focused, modular SQL files rather than one large monolithic script.
This mirrors how database changes are organized in real projects.

---

## ▶️ Execution Order

Run the SQL files in the following order using **MySQL Workbench**:

1. `01_database_setup`
2. `02_schema`
3. `03_constraints_and_indexes`
4. `04_sample_data`
5. `05_stored_procedures`
6. `06_triggers`
7. `07_views`
8. `08_queries_and_reports`
9. `09_performance_tuning` _(analysis only)_

Some scripts (such as constraints) are intended to be run **once**.
Re-running them may produce expected duplicate-constraint warnings.

---

## 🛠️ Tech Stack

- **Database:** MySQL
- **Storage Engine:** InnoDB
- **Language:** SQL
- **Architecture:** Database-centric (SQL-only)

❌ No frontend
❌ No backend
❌ No frameworks
❌ No application code

---

## 🧠 Design Notes

- Foreign keys are defined inline within schema files for atomic setup.
- Constraints and triggers enforce business rules at the database level.
- Stored procedures manage transactional workflows such as orders and payments.
- Indexes are intentionally minimal to balance read performance and write overhead.
- Sample data is limited and intended only for demonstration and testing.

---

## 🚀 Why This Project

This project focuses on **correctness, clarity, and realism**, rather than overengineering.

It highlights how much responsibility a well-designed database carries in real systems and reflects how inventory and order management logic is implemented in production-grade environments.

---

## 📬 Feedback

Feedback and suggestions are welcome.
The objective of this project is continuous improvement and deeper understanding of database system design.

---
