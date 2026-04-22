# Software Requirements & Architecture Specification (SRAS)
## Enterprise Job Portal SaaS Platform

**Version:** 2.0.0 (Final Enterprise Build)  
**Author:** Malav  
**Date:** April 2026  
**Document Classification:** Confidential & Proprietary  

---

## Table of Contents
1. Executive Summary
2. Problem Formulation & Motivation
3. High-Level System Architecture
4. Database Entity-Relationship (ER) Design
5. State Transition & Lifecycle Diagrams
6. Detailed Module Specifications
7. Security Posture & OWASP Compliance
8. Infrastructure & Deployment Topology
9. Future Evolution Roadmap

---

## 1. Executive Summary
The **Enterprise Job Portal System** is a high-availability, multi-tenant Software-as-a-Service (SaaS) platform engineered to facilitate frictionless recruitment pipelines. Built upon the robust Java 17 and Spring Framework 6.1 ecosystem, the platform ensures cryptographic data security, real-time administrative governance, and a responsive, accessibility-compliant user interface. By enforcing strict Role-Based Access Control (RBAC) and decoupling business logic from presentation, the system is designed to scale horizontally and maintain data integrity across thousands of concurrent sessions.

---

## 2. Problem Formulation & Motivation
### 2.1 The Industry Challenge
Modern hiring pipelines are plagued by fragmented communication, unsecured applicant data transmission (email attachments), and a lack of centralized administrative oversight. Recruiters suffer from high time-to-fill ratios, while candidates experience opaque application processes.

### 2.2 The Technical Solution
This platform centralizes the recruitment lifecycle. By implementing a standardized web interface communicating with a highly structured REST-like backend, the platform resolves data fragmentation. Applicant tracking, role verification, and dynamic platform configurations are unified under a single administrative umbrella.

---

## 3. High-Level System Architecture

The application implements an **N-Tier Layered Architecture**, separating concerns across Presentation, Business Logic, and Data Persistence.

```mermaid
graph TD
    subgraph Client Tier
        Browser[Web Browser / Mobile Client]
    end

    subgraph Presentation Layer
        Dispatcher[Spring DispatcherServlet]
        Controllers[Controllers: Auth, Admin, Job, Recruiter]
        Views[Jakarta Server Pages - JSP / Vanilla CSS]
    end

    subgraph Business Logic Layer
        Services[Service Layer: UserService, JobService, OtpService]
        Security[Spring Security Context]
    end

    subgraph Data Access Layer
        Hibernate[Hibernate Core 6.4 ORM]
        Hikari[HikariCP Connection Pool]
    end

    subgraph Persistence Layer
        MySQL[(MySQL 8.3 Enterprise DB)]
    end

    Browser -->|HTTP/S Requests| Dispatcher
    Dispatcher --> Controllers
    Controllers <-->|Model/DTO| Services
    Services <--> Security
    Services <-->|Entities| Hibernate
    Hibernate <--> Hikari
    Hikari <-->|TCP:3306| MySQL
    Controllers -->|Render| Views
    Views -->|HTML/CSS/JS| Browser
```

### 3.1 Component Breakdown
- **DispatcherServlet:** Acts as the Front Controller, routing all incoming HTTP traffic to the appropriate `@Controller`.
- **Service Layer:** Contains the core business logic, ensuring that `@Transactional` boundaries are maintained when interacting with the database.
- **HikariCP:** Chosen specifically for its zero-overhead, high-performance connection pooling, drastically reducing latency under heavy load.

---

## 4. Database Entity-Relationship (ER) Design

The database (`job_portal`) strictly adheres to **Third Normal Form (3NF)**. Relationships are enforced via Foreign Key constraints with `ON DELETE CASCADE` triggers to maintain referential integrity.

```mermaid
erDiagram
    USERS {
        bigint id PK
        varchar name
        varchar email UK
        varchar password_hash
        varchar role
        timestamp created_at
    }
    
    RECRUITERS {
        bigint id PK
        bigint user_id FK
        varchar company_name
        text overview
        varchar website
    }

    JOBS {
        bigint id PK
        bigint recruiter_id FK
        varchar title
        text description
        varchar location
        decimal salary
        varchar status
    }

    APPLICATIONS {
        bigint id PK
        bigint job_id FK
        bigint user_id FK
        varchar resume_url
        varchar status
    }

    SKILLS {
        bigint id PK
        varchar name UK
    }

    JOB_SKILLS {
        bigint job_id FK
        bigint skill_id FK
    }

    USERS ||--o| RECRUITERS : "extends"
    USERS ||--o{ APPLICATIONS : "submits"
    RECRUITERS ||--o{ JOBS : "publishes"
    JOBS ||--o{ APPLICATIONS : "receives"
    JOBS ||--o{ JOB_SKILLS : "requires"
    SKILLS ||--o{ JOB_SKILLS : "mapped to"
```

---

## 5. State Transition & Lifecycle Diagrams

To handle complex business logic, the system relies on algorithmic state transitions.

### 5.1 Job Posting Lifecycle
When a recruiter posts a job, it does not immediately go live. It must pass through the Administrative Governance workflow.

```mermaid
stateDiagram-v2
    [*] --> PENDING_APPROVAL : Job Created by Recruiter
    PENDING_APPROVAL --> OPEN : Administrator Approves
    PENDING_APPROVAL --> REJECTED : Administrator Denies
    OPEN --> CLOSED : Recruiter Closes Job
    CLOSED --> [*]
```

### 5.2 Application Workflow
Candidates applications are tracked through discrete states by the Recruiter.

```mermaid
stateDiagram-v2
    [*] --> APPLIED : Candidate Submits Resume
    APPLIED --> REVIEWING : Recruiter Opens Profile
    REVIEWING --> INTERVIEWING : Recruiter Progresses
    INTERVIEWING --> HIRED : Final Selection
    REVIEWING --> REJECTED : Does Not Meet Criteria
    INTERVIEWING --> REJECTED : Post-Interview Decline
```

---

## 6. Detailed Module Specifications

### 6.1 Administrator Governance Engine (`AdminController.java`)
The admin module is the command center of the platform. It features a highly dynamic `SettingsService` that injects configuration parameters globally at runtime.
- **Dynamic Configuration:** Toggles for "Maintenance Mode", "Global Registration Locks", "Mandatory Resume Uploads", and "Salary Privacy".
- **Runtime Modification:** These settings are applied globally without requiring a server reboot, demonstrating high availability design.
- **User Moderation:** Admins have absolute authority to mutate user roles, delete malicious accounts, and force-generate profiles for enterprise recruiters.

### 6.2 Recruiter Operations Dashboard (`RecruiterController.java`)
Engineered to handle high data throughput for HR teams.
- **Metric Aggregation:** The dashboard computes real-time statistics (Open vs. Closed jobs, total active applicants) using Java Streams and safely handled loop iterations.
- **Applicant Tracking System (ATS):** Recruiters have a centralized table view of all applicants, with direct triggers to mutate application states and download binary resume files via the `commons-fileupload` integration.

### 6.3 Ephemeral Authentication System (`AuthController.java`)
A custom-built authentication workflow that blends Spring Security with multi-factor capabilities.
- **Session State Tracking:** During the login phase, pending email states are held securely in the `HttpSession`.
- **OTP Generation:** Uses `OtpService` to generate memory-mapped temporary tokens.
- **Asynchronous Mail Dispatch:** The `EmailService` leverages Eclipse Angus Mail to fire emails asynchronously, ensuring the UI thread does not block while contacting the SMTP server.

---

## 7. Security Posture & OWASP Compliance

The platform was architected with the **OWASP Top 10** security vulnerabilities in mind:

1. **Injection Prevention:** Hibernate ORM utilizes Parameterized Queries exclusively, neutralizing SQL Injection (SQLi) vectors.
2. **Cryptographic Storage:** All passwords use **BCrypt**, a computationally expensive hashing algorithm with built-in salting to prevent Rainbow Table attacks.
3. **Broken Authentication Mitigation:** Spring Security handles session fixation protection. Ephemeral OTPs prevent credential stuffing attacks.
4. **Cross-Site Scripting (XSS):** JSTL `<c:out>` tags are utilized in the View layer to escape user-generated content before rendering it to the DOM.
5. **Secure Direct Object References (IDOR):** Controllers explicitly verify that the currently authenticated `Principal` owns the resource (e.g., a recruiter can only close jobs tied to their own `recruiter_id`).

---

## 8. Infrastructure & Deployment Topology

The application is prepared for seamless Continuous Integration/Continuous Deployment (CI/CD) pipelines.
- **Containerization:** The root directory contains a `Dockerfile` and `docker-compose.yml`.
- **Network Topology:** The database runs on an isolated internal Docker network, exposing port `3306` only to the Java application container, securing it from external network probing.
- **Build Automation:** Maven (`pom.xml`) orchestrates the compilation, dependency resolution, and generation of the final `.war` artifact.

---

## 9. Future Evolution Roadmap

To maintain industry leadership, the architectural roadmap includes:
1. **Machine Learning Matchmaking:** Integration with a Python/FastAPI microservice to run Natural Language Processing (NLP) over candidate resumes, mapping them to job descriptions and returning a percentage match.
2. **WebSocket Real-Time Communications:** Utilizing the already-imported `spring-websocket` dependency to establish a bi-directional persistent connection for instantaneous recruiter-candidate chat.
3. **Monetization Engine:** Full activation of the Stripe API (`stripe-java` 24.23.0) to facilitate recurring subscription billing for premium employer tiers, managed entirely via Webhooks.

---
*End of Document*
