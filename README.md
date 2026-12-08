# GREENLEAF – Online Restaurant and Order Management System

**Full-Stack Web Development | Team Academic Project**

Kasetsart University, Sriracha Campus · Web Technology and Web Services (01418441) · Team Noparty · 2026

## Project Overview

GREENLEAF is an academic online restaurant application for browsing and ordering beverages, main dishes, and desserts. It supports customer and administrator workflows through a web interface and a relational database.

## Technology Stack

| Layer | Technology |
| --- | --- |
| Frontend | Vue 3 (Composition API) |
| Backend | Node.js, Express |
| Database | PostgreSQL 16 |
| Runtime | Node.js 22 |
| Containerization | Docker, Docker Compose |
| Authentication (reconstruction) | JWT, bcrypt |

## Key Features

### Member
- Account registration and login
- Product browsing, search, and category filtering
- Product details and shopping cart
- Order confirmation and order history
- Cancellation of unconfirmed orders

### Administrator
- Add and edit products and product images
- View members and manage user roles
- View member order histories

## Security-Related Concepts

The project includes account authentication and distinct Member and Admin roles. These features illustrate the importance of identity and access management in web applications. This project is not a security audit or penetration testing project.

## My Contribution

Collaborated with teammates across frontend and backend development, database integration, and application functionality. The project was developed collectively rather than divided into exclusive individual responsibilities.

## Project Documentation

The original Thai-language user manual documents the application screens and workflows. Documentation and source code may be added separately as available.

## Academic Context

Developed as a team project for the Web Technology and Web Services course at Kasetsart University, Sriracha Campus.

## Reconstructed source code

This implementation was generated with AI assistance from the original 15-page academic user manual, not recovered from the original team source code. The database schema, API, security controls and Docker setup are newly designed. Sample menu data and newly generated artwork replace unavailable original assets. The original team project and this reconstruction should be distinguished in internship applications.

### Run locally (Windows PowerShell, Docker Desktop)

```powershell
Copy-Item .env.example .env
notepad .env
# Set a unique database password, JWT secret (32+ random characters), and admin password (12+ characters).
docker compose up --build
```

Open http://localhost:8080. Sign in using the admin email and password you configured, or register a member account. The database and uploaded images persist in Docker volumes. No real payments are processed.

### Verification status

The reconstruction has been built and started locally with Docker, and the user has demonstrated login, product browsing, order history and administrative screens. Comprehensive end-to-end and security testing has not been independently verified. Review and test before publishing or deploying. Runtime-compiled Vue templates require an adjusted CSP; see server configuration. Local demo only, not production-ready.



## Application Screenshots

Screenshots of the AI-assisted reconstruction running locally, not the original team implementation.

### Customer interface

| Home page | Product catalog |
| --- | --- |
| ![Home page](homepage.webp) | ![Product catalog](products.webp) |
| **Product details** | **Order history** |
| ![Product details](product-details.webp) | ![Order history](order-history.webp) |

### Authentication and administration

| Login | Member management |
| --- | --- |
| ![Login](login.webp) | ![Member management](admin-members.webp) |
| **Add product** | **Edit product** |
| ![Add product](admin-add-product.webp) | ![Edit product](admin-edit-product.webp) |

## Reconstruction Architecture

```mermaid
flowchart LR
    A[Browser / Vue 3] -->|HTTP REST API| B[Express / Node.js]
    B -->|Parameterized SQL| C[(PostgreSQL 16)]
    B --> D[Uploaded images volume]
```

Docker Compose runs the application and database as separate services. The application is exposed on localhost port 8080; the database is not published to the host. The Dockerfile builds the frontend and runs the application as a non-root user.

## Database Design (Reconstruction)

| Table | Purpose |
| --- | --- |
| users | Accounts, password hashes and roles |
| products | Menu items, categories, prices and images |
| orders | Customer orders and order status |
| items | Order line items, quantities and prices |

See [SQL schema](database/schema.sql). Foreign keys link users to orders and orders to products through items. A partial unique index limits each user to one pending cart.

## Security Controls in the Reconstruction

The following controls are present in the reconstructed backend source; they are not claims about the original team implementation or evidence of a completed security audit.

- bcrypt password hashing and one-hour signed JWTs.
- Server-side authentication, administrator authorization and order ownership checks.
- Parameterized SQL queries and Zod input validation.
- Rate limiting on login and registration.
- Image upload size limits, file signature checks and randomized filenames.
- Helmet security headers, with an unsafe-eval CSP exception for runtime Vue templates.
- Environment-based secrets, ignored local .env file and localhost-only application binding.

Further work: remove the CSP exception, monitor dependency vulnerabilities, test authorization boundaries and configure HTTPS before any public deployment.

## Testing Checklist

| Scenario | Status |
| --- | --- |
| Docker application and database startup | Demonstrated locally |
| Admin login, catalog and order history screens | Demonstrated locally |
| Product and member administration screens | Demonstrated locally |
| Member registration and order confirmation/history | Passed (user-reported local test) |
| Unauthorized access and cross-account order access | Further verification required |
| Invalid email, short password and negative price | Passed (user-reported local test) |
| Upload rejection and rate limiting | Further verification required |

## Learning Outcomes

- Understanding frontend, backend and relational database integration through a restaurant ordering workflow.
- Modeling account roles, products, orders and order items.
- Exploring local containerized deployment and environment configuration through the AI-assisted reconstruction.
- Reviewing how authentication, authorization and input validation relate to web application security.

## Project Structure (Reconstruction)

- [frontend/](frontend/) — Vue interface
- [backend/](backend/) — Express API
- [database/](database/) — SQL schema and demo menu
- [Dockerfile](Dockerfile) — application image build
- [docker-compose.yml](docker-compose.yml) — local application and database services
- [.gitignore](.gitignore) — local secret and generated-file exclusions

## Original academic documentation

[Original GREENLEAF User Manual (Thai PDF)](GREENLEAF_%E0%B8%84%E0%B8%B9%E0%B9%88%E0%B8%A1%E0%B8%B7%E0%B8%AD%E0%B8%81%E0%B8%B2%E0%B8%A3%E0%B9%83%E0%B8%8A%E0%B9%89%E0%B8%87%E0%B8%B2%E0%B8%99.pdf)

## Additional Documentation

- [Docker troubleshooting](docs/TROUBLESHOOTING.md)
- [Functional and security test plan](docs/TESTING.md)
- [Security policy and limitations](SECURITY.md)

## Dependency audit (8 December 2026)

The local Docker backend initially reported one high-severity Zod vulnerability. Zod was upgraded from 3.25.76 to 4.6.7, the application image was rebuilt, and `docker compose exec app npm audit` reported `found 0 vulnerabilities` on the user's machine. The backend manifest and lockfile from that run are committed. This is a point-in-time backend dependency audit, not a full application security assessment. The frontend `npm audit` also reported zero vulnerabilities. After the upgrade, the user reported passing all 18 manual functional checks: 8 member workflows, 7 administrator workflows and 3 invalid-input checks. These results were user-reported, not independently verified; they do not constitute a comprehensive security assessment.
