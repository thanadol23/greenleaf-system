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
| Database | PostgreSQL |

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

## Original academic documentation

[Original GREENLEAF User Manual (Thai PDF)](GREENLEAF_%E0%B8%84%E0%B8%B9%E0%B9%88%E0%B8%A1%E0%B8%B7%E0%B8%AD%E0%B8%81%E0%B8%B2%E0%B8%A3%E0%B9%83%E0%B8%8A%E0%B9%89%E0%B8%87%E0%B8%B2%E0%B8%99.pdf)
