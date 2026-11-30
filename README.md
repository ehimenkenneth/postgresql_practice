# Library Management System (PostgreSQL)

A relational database schema and query suite for managing a library's inventory, authors, categories, members, and book loans.

## Database Schema

The database consists of six normalized tables with primary keys, foreign key constraints, and data validation checks:

* **`Authors`**: Stores author details (`id`, `name`).
* **`Books`**: Stores book titles linked to their respective authors (`id`, `author_id`, `title`), enforcing uniqueness per author-title pair.
* **`Members`**: Tracks registered library members (`id`, `name`).
* **`Categories`**: Stores unique literary genres and categories (`id`, `name`).
* **`Book_categories`**: A junction table managing the many-to-many relationship between books and categories (`category_id`, `book_id`).
* **`Loans`**: Tracks book borrowing and return dates (`id`, `member_id`, `book_id`, `borrowed_at`, `returned_at`), including a `CHECK` constraint ensuring `returned_at` is never earlier than `borrowed_at`.

### Entity-Relationship Diagram (ERD)

```mermaid
erDiagram
    AUTHORS ||--o{ BOOKS : writes
    BOOKS ||--o{ BOOK_CATEGORIES : belongs_to
    CATEGORIES ||--o{ BOOK_CATEGORIES : categorizes
    MEMBERS ||--o{ LOANS : borrows
    BOOKS ||--o{ LOANS : loaned_in

    AUTHORS {
        SERIAL id PK
        TEXT name
    }
    BOOKS {
        SERIAL id PK
        INTEGER author_id FK
        TEXT title
    }
    MEMBERS {
        SERIAL id PK
        TEXT name
    }
    CATEGORIES {
        SERIAL id PK
        TEXT name
    }
    BOOK_CATEGORIES {
        INTEGER category_id PK, FK
        INTEGER book_id PK, FK
    }
    LOANS {
        SERIAL id PK
        INTEGER member_id FK
        INTEGER book_id FK
        DATE borrowed_at
        DATE returned_at
    }
```

## Features & Queries

The included SQL scripts demonstrate core relational database concepts:
* **Joins**: `INNER JOIN` and `LEFT JOIN` across multiple tables to link books, authors, categories, and borrowing history.
* **Aggregations & Filtering**: Using `COUNT`, `GROUP BY`, `HAVING`, `ILIKE`, `LIMIT`, and `OFFSET` to analyze author catalogs, popular categories, and inactive members.
* **Transactions**: Safe record updates wrapped in `BEGIN` and `ROLLBACK` blocks.
* **Seed Data**: Pre-populated with classic and contemporary Nigerian literature (e.g., Chinua Achebe, Wole Soyinka, Chimamanda Ngozi Adichie, Buchi Emecheta).

## Getting Started

1. **Create the Schema**: Run the DDL script to drop existing tables and build the database structure.
   ```bash
   psql -U your_username -d your_database -f schema.sql
   ```
2. **Populate the Data**: Run the seed script to insert initial authors, books, members, categories, and loan records.
   ```bash
   psql -U your_username -d your_database -f seed.sql
   ```
3. **Run Analytical Queries**: Execute the query script to test reports and transactions.
   ```bash
   psql -U your_username -d your_database -f queries.sql
   ```

## Future Improvements

* Add `due_date` and late-fee tracking columns to the `Loans` table.
* Implement database indexes on foreign keys (`author_id`, `member_id`, `book_id`) to optimize query performance.
* Create views or stored procedures for overdue book reports.
