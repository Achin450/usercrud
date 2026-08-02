# Advanced Java User CRUD Project Prompt for Antigravity AI

## Objective

Build a **professional User Management System** using **Advanced Java**
with **JSP, Servlets, JDBC, MySQL, Maven, Apache Tomcat, and Bootstrap
5**. The project must follow the **MVC Architecture**, use clean coding
practices, proper validation, and be suitable for a college submission.

## Core Requirements

### Technology Stack

-   Java 17 (or Java 11)
-   JSP
-   Servlets
-   JDBC
-   MySQL 8+
-   Apache Tomcat 10+
-   Maven
-   Bootstrap 5
-   HTML5, CSS3, JavaScript
-   JSTL
-   Font Awesome / Bootstrap Icons

### Architecture

Use strict MVC.

``` text
Model
 ├── User.java

DAO
 ├── UserDAO.java

Utility
 ├── DBConnection.java

Controller
 ├── UserServlet.java

Views
 ├── index.jsp
 ├── addUser.jsp
 ├── editUser.jsp
 ├── listUsers.jsp
```

Generate the complete Maven folder structure.

## Database

Database Name

usercrud

Table

users

Columns

-   id INT AUTO_INCREMENT PRIMARY KEY
-   name VARCHAR(100)
-   email VARCHAR(100) UNIQUE
-   password VARCHAR(255)
-   created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

Generate complete SQL script.

## Functional Requirements

### Dashboard

-   Responsive Bootstrap dashboard
-   Statistics cards
-   Navbar
-   Footer
-   Add User button
-   View Users button

### Add User

Fields: - Name - Email - Password

Validation: - Required fields - Email regex - Password \>= 6
characters - Duplicate email check

### View Users

Bootstrap table with:

-   ID
-   Name
-   Email
-   Created Date
-   Edit
-   Delete

Include: - Search - Sorting - Pagination (10 records/page) - Empty-state
UI

### Edit User

-   Prefill form
-   Validation
-   Success message

### Delete User

-   Confirmation modal
-   Success alert
-   Prevent accidental deletion

## Backend Requirements

Use: - PreparedStatement only - try-with-resources - Exception
handling - Reusable DBConnection class - DAO pattern

DAO Methods

-   insertUser(User user)
-   updateUser(User user)
-   deleteUser(int id)
-   getUserById(int id)
-   getAllUsers()
-   searchUsers(String keyword)

Servlet Routes

-   /
-   /index
-   /add
-   /insert
-   /list
-   /edit
-   /update
-   /delete

Use GET and POST correctly.

Implement Post/Redirect/Get pattern.

## UI Requirements

Professional blue-white theme.

Include:

-   Bootstrap cards
-   Responsive navbar
-   Modern forms
-   Rounded buttons
-   Icons
-   Hover animations
-   Toast notifications
-   Confirmation modal
-   Responsive tables

No outdated UI.

## Security

-   SQL Injection protection
-   Input validation
-   HTML escaping
-   Password hashing using BCrypt (preferred)
-   Never expose SQL errors on UI

## Code Quality

-   Well-commented code
-   Clean naming
-   No duplicated logic
-   No TODOs
-   No placeholder code
-   Production-ready structure

## Deliverables

Generate:

-   Complete Maven project
-   pom.xml
-   web.xml
-   Java classes
-   JSP pages
-   CSS
-   JavaScript
-   SQL script
-   README
-   Folder structure
-   Setup guide
-   Deployment guide
-   Common errors and fixes
-   Viva questions with answers

## Final Requirement

The generated project must: - Compile without errors. - Run immediately
after importing into Eclipse or IntelliJ. - Require only updating MySQL
username/password and deploying on Tomcat. - Look professional enough
for a college final submission. - Follow best practices throughout.
