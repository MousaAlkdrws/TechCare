# TechCare

### Repair Center Management System

A software solution designed to streamline and manage the daily operations of an electronic device repair center — from customer registration and device diagnostics to repair tracking, inventory management, and payment processing.

---

## Overview

**TechCare** is a repair center management system built to organize and simplify the repair workflow within an electronic device maintenance center.

The system aims to centralize operational data, improve workflow visibility, maintain accurate repair records, and provide better control over spare parts and inventory.

The project is being developed with a focus on structured software design, maintainability, data integrity, and practical software engineering principles.

## Core Modules

The system is planned to cover the following functional areas:

- **Customer Management** — Manage customer information and records.
- **Device Management** — Register and track customer devices.
- **Employee Management** — Manage employees and their information.
- **Diagnostics** — Record technical inspections, problems, and recommended repairs.
- **Repair Orders** — Track repair requests throughout their lifecycle.
- **Estimates** — Prepare repair cost estimates and manage customer approval.
- **Inventory Management** — Manage spare parts, stock quantities, and inventory transactions.
- **Parts Usage** — Track spare parts consumed during repair operations.
- **Payments & Refunds** — Record payments and manage refund transactions.
- **Audit Logging** — Maintain records of important system activities.

## Technology Stack

| Technology | Purpose |
|---|---|
| C# | Backend development |
| ASP.NET Core Web API | API development |
| Microsoft SQL Server | Relational database |
| T-SQL | Database programming |
| ADO.NET | Database access |
| Git & GitHub | Version control and collaboration |

## Architecture

The backend follows a layered architecture to separate application responsibilities and improve maintainability.

```text
TechCare
│
├── TechCare.API       # HTTP endpoints and request handling
├── TechCare.BLL       # Business logic and services
├── TechCare.DAL       # Data access and repositories
├── TechCare.Domain    # Core domain entities
└── TechCare.DTOs      # Data transfer objects
```

The database is maintained alongside the backend within the same repository.

## Database Organization

**Database:** `TechCare`

**Schemas:**

- `TechCare` — Core system data.
- `Inventory` — Spare parts and inventory-related data.

Database scripts, schema definitions, and design documentation are maintained in the `Database/` directory.

## Repository Structure

```text
TechCare/
│
├── src/
│   ├── TechCare.API/
│   ├── TechCare.BLL/
│   ├── TechCare.DAL/
│   ├── TechCare.Domain/
│   └── TechCare.DTOs/
│
├── Database/
│   ├── Scripts/
│   ├── Migrations/
│   └── Documentation/
│       └── ERD/
│
├── tests/
│
├── TechCare.sln
├── .gitignore
└── README.md
```

## Project Status

**Under Development**

TechCare is actively being designed and implemented. Database development and backend implementation are progressing incrementally.

Features, architecture, and documentation may evolve as the project develops.

## Engineering Goals

This project emphasizes:

- Separation of concerns.
- Relational database design and normalization.
- Referential integrity and data consistency.
- Maintainable and reusable code.
- Clear responsibility boundaries between layers.
- Version-controlled database changes.
- Practical application of software engineering principles.

## License

No license has been specified yet.
