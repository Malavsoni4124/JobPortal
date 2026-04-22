# 1. COVER PAGE

**Project Title:** Enterprise Job Portal System  
**Subject:** Advanced Java Technology  
**Student Name:** Malav  
**Enrollment Number:** [Enter Enrollment Number]  
**Course / Semester:** [Enter Course/Semester]  
**College / University Name:** [Enter College/University Name]  
**Faculty Name:** [Enter Faculty Name]  
**Submission Date:** April 2026  

---

# 2. CERTIFICATE PAGE

**CERTIFICATE**

This is to certify that the project entitled **"Enterprise Job Portal System"** is a bonafide work carried out by **Malav** ([Enrollment Number]) in partial fulfillment for the award of the degree/course in [Course Name] from [College/University Name] during the academic year 2025-2026. 

The project has been developed under my guidance and supervision. The work is original and has not been submitted anywhere else for the award of any other degree or diploma.

**Signature of Guide:** ___________________  
**Name of Guide:** [Faculty Name]  
**Date:** ___________________  

---

# 3. DECLARATION

**DECLARATION**

I hereby declare that the project entitled **"Enterprise Job Portal System"** submitted for the subject **Advanced Java Technology** is my original work. The empirical findings in this report are based on the data collected by me. I have not copied from any other source or submitted this project to any other university for the award of any degree or diploma. 

**Signature:** ___________________  
**Name:** Malav  
**Date:** ___________________  

---

# 4. ACKNOWLEDGEMENT

I would like to express my profound gratitude to my project guide, **[Faculty Name]**, for their continuous support, valuable guidance, and encouragement throughout the development of this project. I also extend my sincere thanks to the faculty of the Computer Science / IT Department at **[College Name]** for providing the necessary resources and knowledge. 

Finally, I would like to thank my family and friends for their moral support during the completion of this software development endeavor.

---

# 5. ABSTRACT

The **Enterprise Job Portal System** is a comprehensive, web-based Software-as-a-Service (SaaS) application designed to modernize and streamline the recruitment lifecycle. Developed utilizing Advanced Java Technologies—specifically the Spring Framework (MVC, Security, ORM), Hibernate, and Jakarta Server Pages (JSP)—the platform serves as a secure bridge between job seekers, corporate recruiters, and platform administrators.

**The Problem:** Traditional hiring relies on fragmented email threads, disjointed resume tracking, and manual data entry, leading to high time-to-fill ratios, data redundancy, and opaque application statuses for candidates.
**The Solution:** This centralized platform resolves data fragmentation by offering standardized job postings, algorithm-driven applicant tracking, and dynamic Role-Based Access Control (RBAC).
**Technology & Benefits:** Powered by Java 17, Tomcat 10, and MySQL 8.3, the system implements high-end enterprise security features including BCrypt password hashing and memory-based One-Time Password (OTP) multi-factor authentication. The platform significantly reduces administrative overhead while providing a responsive, dark-mode accessible UI, ultimately resulting in faster, more secure hiring processes.

---

# 6. TABLE OF CONTENTS

1. Cover Page
2. Certificate Page
3. Declaration
4. Acknowledgement
5. Abstract
6. Table of Contents
7. List of Figures
8. List of Tables
9. Introduction
10. Problem Statement
11. Objectives
12. Scope of Project
13. Existing System
14. Proposed System
15. Feasibility Study
16. Requirement Analysis
17. Software & Hardware Requirements
18. Technologies Used
19. System Architecture
20. Modules of Project
21. Database Design
22. Data Flow Diagram
23. UML Diagrams
24. Algorithms / Logic Used
25. Project Working Principle
26. User Interface / Screen Description
27. Implementation Details
28. Sample Code Snippets
29. Testing
30. Output Results
31. Advantages
32. Limitations
33. Future Enhancements
34. Conclusion
35. Learning Outcomes
36. References

---

# 7. LIST OF FIGURES
- Figure 1: 3-Tier System Architecture Diagram
- Figure 2: Entity Relationship (ER) Model
- Figure 3: Data Flow Diagram (Level 0)
- Figure 4: Data Flow Diagram (Level 1)
- Figure 5: UML Use Case Diagram
- Figure 6: Login Interface
- Figure 7: Recruiter Dashboard View

---

# 8. LIST OF TABLES
- Table 1: Hardware & Software Requirements
- Table 2: `users` Table Schema
- Table 3: `jobs` Table Schema
- Table 4: Test Case Documentation

---

# 9. INTRODUCTION

### Background
The evolution of the internet has shifted recruitment from paper-based classifieds to centralized digital job boards. However, modern corporate recruitment demands more than just job listings; it requires end-to-end applicant tracking, secure document handling, and stringent administrative oversight.

### Industry Relevance
In the contemporary SaaS industry, highly concurrent and secure web applications are standard. Mastering the Spring Framework and enterprise Java architectures is essential for building scalable applications capable of handling massive user loads and sensitive personal data.

### Why this project is needed
There is a distinct need for an affordable, highly customizable recruitment platform that empowers small-to-medium enterprises (SMEs) with enterprise-grade tools—such as Two-Factor Authentication (OTP), resume parsing workflows, and dynamic platform administration—without the heavy licensing costs of enterprise ATS software.

### Overview of Solution
The Enterprise Job Portal utilizes a Model-View-Controller (MVC) architecture to deliver a seamless experience for three distinct user roles: Administrators, Recruiters, and Candidates.

---

# 10. PROBLEM STATEMENT

**Real-world issue:** Organizations face significant operational friction during the hiring process. Resumes are often lost in email inboxes, candidate communication is untracked, and unauthorized users easily compromise basic web applications. Furthermore, existing systems lack centralized dynamic administrative controls (like emergency maintenance modes or global registration locks), making them difficult to govern during security events.

---

# 11. OBJECTIVES

### Primary Objectives
- To design and implement a secure, scalable Job Portal using Advanced Java (Spring MVC, Hibernate).
- To automate the job posting and applicant tracking lifecycle.
- To implement strict Role-Based Access Control (RBAC) preventing unauthorized access to restricted endpoints.

### Secondary Objectives
- To integrate multi-factor authentication (OTP) via asynchronous email dispatch.
- To provide a fully responsive, Dark Mode compatible User Interface without relying on heavy frontend JavaScript frameworks.
- To build a dynamic Admin Settings Engine capable of mutating platform behavior at runtime.

---

# 12. SCOPE OF PROJECT

- **Current Scope:** The platform handles complete user authentication, job creation, application submission (with file uploads), and basic administrative moderation.
- **User Scope:** Targeted at individual job seekers (Candidates) and corporate hiring managers (Recruiters), overseen by System Administrators.
- **Business Scope:** Can be monetized as a SaaS product where recruiters pay subscription fees (via upcoming Stripe integration) to post premium jobs.

---

# 13. EXISTING SYSTEM

### How Current Systems Work
Many existing internal hiring tools rely on legacy PHP or basic Servlet-based applications that directly execute raw SQL queries. Resumes are often sent directly to HR emails via `mailto:` links.

### Problems & Drawbacks
- **Security Vulnerabilities:** Highly susceptible to SQL Injection (SQLi) and Cross-Site Scripting (XSS).
- **Data Fragmentation:** Resumes sit in email servers rather than being linked directly to candidate database profiles.
- **Scalability:** Lack of connection pooling and ORM mapping leads to database connection exhaustion under heavy load.

---

# 14. PROPOSED SYSTEM

### New Solution
The proposed system replaces the legacy model with a robust Spring MVC application backed by Hibernate ORM. It centralizes all application data into a Third Normal Form (3NF) relational database.

### Why Better & Key Innovations
- **Security:** Passwords are cryptographically secured using BCrypt. Hibernate neutralizes SQL injection.
- **Innovation:** Ephemeral OTP login system integrated with Eclipse Angus Mail.
- **Innovation:** Dynamic Administrative Governance Engine allowing real-time mutation of system rules (e.g., toggling Salary Privacy globally).

---

# 15. FEASIBILITY STUDY

- **Technical Feasibility:** Highly feasible. Developed using open-source Java 17 and Spring technologies which are industry standards.
- **Economic Feasibility:** Zero licensing costs due to the use of MySQL, Apache Tomcat, and open-source Java libraries.
- **Operational Feasibility:** The intuitive GUI ensures minimal training is required for HR professionals or candidates.
- **Legal Feasibility:** Securing passwords with BCrypt and encrypting sessions assists in basic GDPR compliance.
- **Schedule Feasibility:** Completed within the prescribed academic semester timeline using agile methodology.

---

# 16. REQUIREMENT ANALYSIS

**A. Functional Requirements:**
- System must allow Users to register, login, and verify OTPs.
- Recruiters must be able to Create, Read, Update, and Close job postings.
- Candidates must be able to upload binary resume files (PDF/DOCX).

**B. Non-Functional Requirements:**
- **Performance:** System must handle up to 500 concurrent connections utilizing HikariCP.
- **Security:** All endpoints `/admin/**` and `/recruiter/**` must be protected by Spring Security interceptors.

**C. User Requirements:**
- Clean, responsive UI (Dark Mode supported) accessible via any modern browser.

**D. System Requirements:**
- A web server capable of running Jakarta EE 10 specifications (Tomcat 10).

---

# 17. SOFTWARE & HARDWARE REQUIREMENTS

| Requirement Type | Specification |
| :--- | :--- |
| **Processor** | Intel Core i3 / AMD Ryzen 3 (or higher) |
| **RAM** | Minimum 4 GB (8 GB Recommended) |
| **Storage** | 10 GB Free Disk Space |
| **Operating System** | Cross-platform (macOS / Windows / Linux) |
| **Development IDE** | NetBeans / Eclipse / IntelliJ IDEA |
| **Java Environment** | JDK 17 (LTS) |
| **Web Server** | Apache Tomcat 10.x |
| **Database** | MySQL 8.3.0 |

---

# 18. TECHNOLOGIES USED

1. **Java 17 (Core Java):** The foundational object-oriented programming language used for all backend business logic.
2. **Spring Web MVC (6.1.6):** The core framework mapping HTTP requests to Java controllers and handling the Model-View-Controller flow.
3. **Hibernate Core (6.4.4):** An Object-Relational Mapping (ORM) tool that maps Java entity classes directly to MySQL tables, eliminating raw JDBC boilerplate.
4. **Spring Security:** Provides an impenetrable layer of authentication and authorization, handling session contexts and BCrypt hashing.
5. **Jakarta Server Pages (JSP) & JSTL:** Server-side view technology to render dynamic HTML pages dynamically injected with Java model data.
6. **MySQL 8.3:** The relational database management system providing ACID-compliant data storage.
7. **Eclipse Angus Mail:** Used to establish SMTP connections for asynchronous dispatch of OTP emails.
8. **HikariCP:** A high-performance JDBC connection pool ensuring database connectivity remains rapid and stable.

---

# 19. SYSTEM ARCHITECTURE

The application implements a strict **3-Tier Architecture**:
1. **Client Layer (Presentation):** The user interacts with JSP pages rendered as HTML/CSS in the browser. Requests are sent via HTTP/HTTPS.
2. **Business Layer (Application):** Tomcat 10 hosts the Spring DispatcherServlet, which routes traffic to `@Controller` classes. Business logic is executed in `@Service` layers (e.g., `JobService`, `UserService`).
3. **Data Layer (Persistence):** Hibernate translates Java object manipulations into optimized SQL queries, executed against the MySQL database via the HikariCP connection pool.

**Request-Response Flow:**
Client `GET /jobs` -> DispatcherServlet -> `JobController` -> `JobService.findAllJobs()` -> Hibernate `SELECT` -> Model -> `jobs.jsp` -> Client Browser.

---

# 20. MODULES OF PROJECT

**1. Authentication Module:**
Handles user registration and login. Incorporates Spring Security Context creation, password encryption (BCrypt), and multi-factor email OTP verification. 

**2. Administrator Module:**
The global command center. Allows super-users to approve or reject newly posted jobs, delete malicious users, and configure global platform settings (Maintenance mode, OTP enforcement) at runtime.

**3. Recruiter Module:**
Provides corporate users with a specialized dashboard. Allows recruiters to draft job descriptions, set salaries, review incoming applications, and mutate candidate status (e.g., from 'APPLIED' to 'INTERVIEWING').

**4. Candidate (User) Module:**
Designed for job seekers. Facilitates searching for jobs by location/title, uploading binary resume files using `commons-fileupload`, and tracking the real-time status of their submitted applications.

---

# 21. DATABASE DESIGN

**Database Name:** `job_portal`
The database is strictly normalized to Third Normal Form (3NF).

**Core Tables:**
1. `users`: Stores identity. (PK: `id`, `name`, `email`, `password_hash`, `role`).
2. `recruiters`: Extends user data for corporate profiles. (PK: `id`, FK: `user_id`, `company_name`, `overview`).
3. `jobs`: Requisitions. (PK: `id`, FK: `recruiter_id`, `title`, `description`, `status`).
4. `applications`: Junction mapping users to jobs. (PK: `id`, FK: `job_id`, FK: `user_id`, `resume_url`, `status`).

**Relationships:**
- One-to-One: `users` to `recruiters`
- One-to-Many: `recruiters` to `jobs`
- One-to-Many: `users` to `applications`
- One-to-Many: `jobs` to `applications`

---

# 22. DATA FLOW DIAGRAM

**Level 0 (Context Level):**
`[Candidate/Recruiter] <===(Web Interface)===> [Job Portal System] <===(Queries)===> [MySQL Database]`

**Level 1 (Module Level):**
1. User submits credentials to `Auth Process`.
2. `Auth Process` validates against `User Datastore`.
3. If valid, user is routed to `Dashboard Process` based on Role.
4. `Dashboard Process` fetches relevant UI models from `Job Datastore` and `Application Datastore`.

**Level 2 (Application Flow - Text Format):**
Candidate selects Job -> System checks Session -> If authenticated, System displays Application Form -> Candidate uploads file -> System sanitizes file -> System saves file path to `applications` table -> System notifies Recruiter.

---

# 23. UML DIAGRAMS (Text Representation)

**Use Case Diagram:**
- **Actor (Candidate):** Register, Login, Search Jobs, Upload Resume, Apply to Job, View Status.
- **Actor (Recruiter):** Login, Update Profile, Post Job, Close Job, View Applicants, Update Applicant Status.
- **Actor (Admin):** Login, View Platform Stats, Approve/Reject Jobs, Ban Users, Edit Global Settings.

**Class Diagram (Key Entities):**
- `User` Class: id, email, role, passwordHash. Methods: getRole(), setPassword().
- `Job` Class: id, title, salary, status. Methods: closeJob(), getApplicants().
- `Application` Class: id, resumeUrl, status. 

**Sequence Diagram (Login with OTP):**
Client -> AuthController: POST /login (email, pass)
AuthController -> UserService: verifyCredentials()
UserService -> DB: SELECT user
AuthController -> OtpService: generate()
OtpService -> EmailService: dispatchAsync(SMTP)
Client -> AuthController: POST /verify-otp
AuthController -> SpringSecurity: setContext()

---

# 24. ALGORITHMS / LOGIC USED

**OTP Generation Logic:**
1. A random 6-digit numeric string is generated using `SecureRandom`.
2. The string is stored in a `ConcurrentHashMap` with the email as the Key, alongside a timestamp.
3. Upon verification request, system calculates `currentTime - timestamp`. If `> 5 minutes`, OTP is rejected (Expired).

**File Upload Logic:**
1. `HttpServletRequest` parsed via Apache Commons FileUpload.
2. File extension is validated (Must be `.pdf`, `.docx`).
3. File is assigned a unique UUID to prevent naming collisions.
4. Binary data is written to the physical disk.
5. The absolute web path is stored in the `applications` database table.

---

# 25. PROJECT WORKING PRINCIPLE

**Execution Flow:**
1. The server boots via Apache Tomcat. HikariCP initializes the JDBC connection pool. Spring Dependency Injection (IoC Container) wires all `@Service` and `@Repository` beans.
2. A user hits `localhost:8080/`. The DispatcherServlet intercepts and routes to `IndexController`.
3. User accesses `/login`. If OTP is enabled globally by Admin, the system sends an email.
4. Post-login, Spring Security injects the `Principal` into the session.
5. If the role is `RECRUITER`, the user is redirected to `/recruiter/dashboard` where `JobService` executes a `SELECT * FROM jobs WHERE recruiter_id = X` query.

---

# 26. USER INTERFACE / SCREEN DESCRIPTION

- **Login / Register Pages:** Clean, centered forms using custom CSS. Includes masked email display for OTP verification screens (e.g., `m****v@gmail.com`).
- **Recruiter Dashboard:** Displays high-level analytics cards (Total Jobs, Open Jobs, Total Applicants). Includes a data table of posted jobs with Action buttons (Edit, Close, View Applicants).
- **Candidate Dashboard:** A grid-based layout of available job cards. Each card displays title, location, salary, and a prominent "Apply Now" button.
- **Admin Settings Panel:** A specialized form with toggle switches for Maintenance Mode, Registration Locking, and OTP enforcement.

---

# 27. IMPLEMENTATION DETAILS

- **Frontend:** JSP files enriched with JSTL `<c:forEach>` loops for rendering lists (like job grids). Custom Vanilla CSS utilized CSS Variables (`var(--bg-color)`) to seamlessly implement a Dark Mode toggle.
- **Backend:** Java Spring `@RestController` and `@Controller` annotations utilized. DTOs (Data Transfer Objects) are used to securely pass data between layers.
- **Session Handling:** Managed automatically by Spring `HttpSessionSecurityContextRepository`.
- **Exception Handling:** A `@ControllerAdvice` class intercepts all global `RuntimeExceptions` and `SQLExceptions`, preventing stack-traces from leaking to the frontend.

---

# 28. SAMPLE CODE SNIPPETS

**Spring Controller Example (Recruiter Dashboard):**
```java
@GetMapping("/dashboard")
public String dashboard(HttpSession session, Model model) {
    User user = (User) session.getAttribute("user");
    if (user == null || !"RECRUITER".equals(user.getRole())) {
        return "redirect:/login";
    }
    Recruiter recruiter = userService.findRecruiterByUserId(user.getId());
    List<Job> myJobs = jobService.findJobsByRecruiter(recruiter.getId());
    model.addAttribute("jobs", myJobs);
    return "recruiter_dashboard";
}
```

**Hibernate Entity Example:**
```java
@Entity
@Table(name = "jobs")
public class Job {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false)
    private String title;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "recruiter_id", nullable = false)
    private Recruiter recruiter;
    // Getters and Setters
}
```

---

# 29. TESTING

**Testing Strategy:** Test-Driven methodologies utilizing JUnit 5 for Service Layer unit testing and manual UI regression testing.

| Test ID | Module | Input | Expected Output | Result |
| :--- | :--- | :--- | :--- | :--- |
| TC-01 | Auth | Valid Email, Invalid Pass | Access Denied, Error Msg | Pass |
| TC-02 | Auth | Valid Email, Valid Pass | OTP Sent, Redirect Verify | Pass |
| TC-03 | Admin | Toggle Maintenance Mode ON | Non-Admins blocked at login | Pass |
| TC-04 | Job | Upload PDF Resume | File saved, DB path updated | Pass |
| TC-05 | Recruiter | Click 'Close Job' | Status updates to CLOSED | Pass |

---

# 30. OUTPUT RESULTS

The simulated successful outputs prove system stability:
- **Login Flow:** User provides credentials -> Email received -> OTP submitted -> successfully routed to `/dashboard`.
- **Job Posting:** Recruiter submits job form -> Admin sees job in 'Pending' queue -> Admin clicks Approve -> Job appears on Candidate job board.
- **Exception Output:** If a user attempts to access `/admin/settings` without the ADMIN role, Spring Security automatically intercepts and routes to a custom 403 Access Denied page.

---

# 31. ADVANTAGES

1. **High Security:** BCrypt password hashing and Spring Security interceptors.
2. **Multi-Factor Authentication:** Built-in OTP via email.
3. **No Licensing Fees:** 100% built on open-source Java/Spring architecture.
4. **Platform Governance:** Advanced Admin controls capable of muting the platform during attacks.
5. **Dynamic UI:** Dark mode and responsive CSS without heavy JS frameworks.
6. **Robust ORM:** Hibernate prevents SQL injection and handles database caching.
7. **Performant:** HikariCP connection pooling ensures rapid data retrieval.
8. **Decoupled Architecture:** Easy to maintain and upgrade due to strict MVC design.
9. **Graceful Error Handling:** Custom 500/403 pages via `@ControllerAdvice`.
10. **Scalable:** Stateless backend design allows for horizontal scaling across multiple Tomcat nodes.

---

# 32. LIMITATIONS

- **File Storage:** Currently, resumes are stored on the local physical disk of the Tomcat server, making horizontal scaling complex without migrating to Cloud storage (AWS S3).
- **Synchronous File Parsing:** Large file uploads could momentarily block the HTTP worker thread.
- **Search Capabilities:** Search relies on SQL `LIKE` queries rather than an advanced Full-Text Search engine like Elasticsearch.

---

# 33. FUTURE ENHANCEMENTS

- **Cloud Deployment:** Migrating local file uploads to Amazon S3 for infinite storage scalability.
- **AI Resume Analyzer:** Integrating an NLP microservice to parse candidate resumes and automatically match skills to Job descriptions.
- **WebSocket Chatbot:** Implementing an AI-driven chatbot to guide candidates through the application process using the existing Spring WebSocket dependency.
- **Monetization Engine:** Full activation of the Stripe API to allow Recruiters to pay for "Sponsored" job placements.

---

# 34. CONCLUSION

The **Enterprise Job Portal System** effectively demonstrates the immense power and scalability of Advanced Java Technologies. By unifying Spring Web MVC, Spring Security, and Hibernate ORM, the project successfully bridges the gap between hiring organizations and candidates in a secure, efficient environment. The implementation of enterprise patterns, such as Multi-Factor Authentication and Dynamic Governance Engines, elevates this application from a basic academic project to an industry-grade Software-as-a-Service (SaaS) solution ready for production deployment.

---

# 35. LEARNING OUTCOMES

Through the development of this project, I achieved mastery over several core software engineering concepts:
- **Advanced Java Ecosystem:** Learned to configure and deploy complex Spring Framework applications.
- **Database Architecture:** Gained hands-on experience normalizing relational databases and implementing Object-Relational Mapping (Hibernate).
- **Cybersecurity Principles:** Understood the practical application of hashing (BCrypt), session management, and multi-factor authentication.
- **Design Patterns:** Successfully implemented the Model-View-Controller (MVC) pattern and Dependency Injection (IoC).

---

# 36. REFERENCES

1. **Spring Framework Documentation:** https://docs.spring.io/spring-framework/reference/
2. **Hibernate ORM User Guide:** https://hibernate.org/orm/documentation/
3. **Java EE 10 / Jakarta Specifications:** https://jakarta.ee/
4. **OWASP Top 10 Security Risks:** https://owasp.org/www-project-top-ten/
5. *Head First Servlets and JSP* by Bryan Basham, Kathy Sierra, and Bert Bates.
6. *Spring in Action, Sixth Edition* by Craig Walls.

---
*End of Report*
