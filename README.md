Library Management System

![Java](https://img.shields.io/badge/Java-21-E76F25?style=for-the-badge&logo=openjdk&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-4.0.5-6DB33F?style=for-the-badge&logo=springboot&logoColor=white)
![Gradle](https://img.shields.io/badge/Gradle-Build-02303A?style=for-the-badge&logo=gradle&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Flyway](https://img.shields.io/badge/Flyway-Migration-CC0200?style=for-the-badge&logo=flyway&logoColor=white)
![Spring Security](https://img.shields.io/badge/Spring%20Security-JWT%20RBAC-6DB33F?style=for-the-badge&logo=springsecurity&logoColor=white)

A RESTful backend application for managing university library operations, including books, book copies, reservations, borrowing, returns, fines, payments, incidents, reviews, notifications, and administrative reports.

Overview

The system provides separate workflows for library administrators/staff and students. It exposes RESTful APIs for managing library resources and circulation processes, with authentication and method-level authorization through Spring Security.

Main capabilities

User authentication and JWT token introspection

Role and permission-based authorization

Book, author, publisher, category, and book-location management

Book-copy and circulation-status management

Book search with filtering and pagination

Student and staff profile management

Book reservations and pickup confirmation

Borrowing and loan eligibility checks

Book returns, condition checks, and issue handling

Fine management and payment recording

Incident reporting, updates, comments, and closing

Book reviews

Student self-service endpoints for profile, borrowed items, history, reservations, violations, fines, and notifications

Administrative reports for loans, top books, student activity, fine revenue, and inventory

Scheduled processing of expired reservations

Database versioning with Flyway

Automated service and controller tests

Technology Stack

Java: 21

Spring Boot: 4.0.6

Spring Web MVC

Spring Data JPA / Hibernate

Spring Security

OAuth2 Resource Server / JWT

MySQL

Flyway

MapStruct

Lombok

Gradle

JUnit 5

Mockito

Spring MockMvc

Architecture

The application follows a layered backend structure:

Controller
↓
Service
↓
Repository
↓
Database

Supporting layers:

Controller
├── DTO
├── Mapper
├── Service
├── Repository
├── Entity
└── Exception handling

Controller: exposes REST endpoints and handles HTTP requests/responses.

Service: contains business rules and transactional operations.

Repository: provides persistence and custom database queries through Spring Data JPA.

DTO: separates API request/response models from persistence entities.

Mapper: uses MapStruct to convert between DTOs and entities.

Entity: represents the relational database model.

Exception: centralizes application-specific errors and API error handling.

Security: configures JWT authentication and method-level authorization.

Functional Modules

Authentication & Authorization

Login using email and password

Password verification with BCrypt

JWT generation and validation

JWT introspection

Role-based access control

Permission-based authorization for protected operations

The JWT contains the authenticated user's identity, role information, and permissions used by Spring Security.

Book Management

Create, update, and delete books

Search books by keyword, category, and author

Pagination through Spring Data Pageable

Manage authors, publishers, and categories

Assign books to library locations

Manage book stock and physical book copies

Track circulation status of individual book copies

When creating a book, the application can create the requested number of physical book copies and assign each copy a generated QR code.

Reservation & Borrowing

Create and cancel reservations

View personal and administrative reservation data

Check borrowing eligibility

Confirm reservation pickup

Create and confirm loans

View borrowing history

Track due dates and borrowing status

Handle borrowing issues

Transactional service methods are used for multi-step reservation and borrowing operations.

Returns, Fines & Payments

Scan and process book returns

Check book condition

Record return-related issues

Calculate/update fines

Record fine payments

View fine balances and payment history

Send payment/return receipt responses

Incident Management

Create incidents

Search and filter incidents

Update incident information

Add comments

Close incidents

Reviews & Notifications

Students can create and update book reviews

Retrieve reviews for a book

Access personal notifications through the /api/me endpoints

Reports

Administrative/staff reporting APIs include:

Loan and return summary

Top borrowed books

Student activity by faculty/class

Fine revenue

Inventory status

The project also contains a report-export endpoint that accepts a report type and format and returns a generated download URL response. The current implementation does not contain actual PDF/XLSX file generation or download storage.

Database

The project uses MySQL with Flyway migrations.

The migration scripts define 30 relational tables, including:

User and authorization tables

Student/staff profile tables

Books, authors, publishers, categories

Book copies and locations

Reservations and reservation statuses

Borrowing and borrowing details

Returns

Fines and payments

Incidents and comments

Notifications and reviews

The database schema uses foreign-key relationships and relational mapping through JPA.

Note: The current database migration scripts do not define explicit database indexes with CREATE INDEX, and the entities do not use JPA @Index.

Transactions

Business operations use Spring's @Transactional where multiple persistence operations need to be handled as one service operation.

Examples include:

Creating a book together with its physical book copies

Assigning a shelf/location to book copies

Creating and processing reservations

Creating and confirming borrowing operations

Processing returns and related issues

Recording fine payments

Managing incidents and comments

Scheduled Processing

Expired reservations are processed automatically by a scheduled service method.

The current implementation runs the expired-reservation processing once every hour using Spring's @Scheduled.

Validation & Error Handling

Jakarta Bean Validation for request validation

Custom application error codes

Centralized exception handling

Validation for required request fields and business rules

Testing

The project contains 39 test classes covering service and controller behavior.

Testing includes:

Service-layer unit tests with Mockito

Controller tests using Spring MockMvc

Application context testing with @SpringBootTest

Authentication and authorization-related test cases

Business-rule and validation scenarios

API Structure

The main API groups include:

/api/auth
/api/books
/api/book-copies
/api/book-locations
/api/authors
/api/publishers
/api/categories
/api/borrow
/api/returns
/api/reservations
/api/fines
/api/incidents
/api/reports
/api/student-profiles
/api/staff-profiles
/api/roles
/api/faculties
/api/classes
/api/me

The project currently exposes approximately 115 controller mapping endpoints across the REST controllers.

Database Migration

Flyway migrations are located at:

src/main/resources/db/migration

The application validates the database schema against the Flyway migration history during startup.

Project Structure

src/
├── main/
│   ├── java/
│   │   └── com/quangtruong/library_management/
│   │       ├── config/
│   │       ├── controller/
│   │       ├── dto/
│   │       ├── entity/
│   │       ├── exception/
│   │       ├── mapper/
│   │       ├── repository/
│   │       └── service/
│   │           └── impl/
│   └── resources/
│       ├── db/
│       │   └── migration/
│       └── application.properties/
└── test/
└── java/

Running the Application

Prerequisites

JDK 21

MySQL

Git

1. Clone the repository

git clone https://github.com/quangtruong27/library-management.git
cd library-management

2. Configure MySQL

Create/configure a MySQL user and update the following properties in application.properties:

spring.datasource.url=jdbc:mysql://localhost:3306/library-management
spring.datasource.username=YOUR_USERNAME
spring.datasource.password=YOUR_PASSWORD

Do not commit real database passwords or JWT signing keys to source control.

3. Run migrations and start the application

./gradlew bootRun

On Windows:

gradlew.bat bootRun

4. Run tests

./gradlew test

Current Scope

This repository is a backend-only REST API project. It does not contain a frontend application.

The repository also does not currently contain an implemented Docker setup or CI/CD workflow. Those should not be considered part of the current implementation.

Future Improvements

Possible future improvements include:

Frontend application

API documentation with OpenAPI/Swagger

Docker/Docker Compose deployment

CI/CD pipeline

Actual PDF/XLSX report generation and file storage

Database query optimization and explicit indexing where appropriate

Additional integration and end-to-end tests