# College Viva Questions & Answers - Advanced Java User CRUD Project

This document contains expected **College Viva / Lab Exam Interview Questions** and detailed answers for the **User Management System** project.

---

## 1. Architecture & Design Patterns

### Q1: What is the MVC Architecture, and how is it implemented in this project?
**Answer:**
MVC stands for **Model-View-Controller**. It separates an application into three interconnected components:
- **Model (`User.java`)**: Represents data and business objects.
- **View (`index.jsp`, `listUsers.jsp`, `addUser.jsp`, `editUser.jsp`)**: Handles presentation and UI rendering using JSP, JSTL, and HTML/CSS.
- **Controller (`UserServlet.java`)**: Handles incoming HTTP requests, invokes DAO methods, updates model data, and forwards requests to views.

### Q2: What is the Data Access Object (DAO) pattern?
**Answer:**
The **DAO pattern** (`UserDAO.java`) isolates database operations from business logic. It provides a clean interface for database operations (Create, Read, Update, Delete) without exposing SQL queries directly to Servlets or JSP pages.

### Q3: What is the Post/Redirect/Get (PRG) pattern?
**Answer:**
PRG is a web design pattern that prevents double form submission when a user refreshes the page. After processing a POST request (e.g. creating or updating a user), the server sends an HTTP `302 Redirect` to a GET endpoint (`/list`), clearing form submission payloads from browser memory.

---

## 2. Servlets & Web Container

### Q4: What is the lifecycle of a Servlet?
**Answer:**
A Servlet lifecycle has three main phases managed by the Web Container (Tomcat):
1. **Instantiation & Initialization (`init()`)**: Servlet class is loaded and initialized once.
2. **Request Handling (`service()`, `doGet()`, `doPost()`)**: Invoked for each HTTP request in a worker thread.
3. **Destruction (`destroy()`)**: Invoked when the application shuts down to release resources.

### Q5: What is the difference between `javax.servlet` and `jakarta.servlet`?
**Answer:**
`javax.servlet` was used in Java EE 8 and Tomcat 9 or earlier. Starting from **Jakarta EE 9 (Tomcat 10+)**, Oracle transferred Java EE to Eclipse Foundation, renaming package namespaces from `javax.*` to `jakarta.*`. This project uses `jakarta.servlet` for Tomcat 10+ compatibility.

### Q6: What is the difference between `request.getRequestDispatcher().forward()` and `response.sendRedirect()`?
**Answer:**
- **`forward()`**: Server-side redirect. Keeps the original request/response objects and browser URL does not change.
- **`sendRedirect()`**: Client-side redirect (HTTP 302). Tells browser to make a brand new GET request to a new URL; browser address bar updates and request attributes are reset.

---

## 3. Database & JDBC

### Q7: How does `PreparedStatement` protect against SQL Injection attacks?
**Answer:**
`PreparedStatement` pre-compiles the SQL query structure on the database engine first. User inputs sent via placeholders (`?`) are treated purely as parameters/literals, never as executable SQL code. Even if an input contains `' OR '1'='1`, it is safely escaped.

### Q8: What is `try-with-resources` in Java, and why is it used in `UserDAO.java`?
**Answer:**
Introduced in Java 7, `try-with-resources` automatically closes objects implementing `AutoCloseable` (such as `Connection`, `PreparedStatement`, and `ResultSet`) at the end of the statement block, preventing memory and connection leaks even if an exception occurs.

### Q9: Why is `Class.forName("com.mysql.cj.jdbc.Driver")` used?
**Answer:**
It dynamically loads and registers the MySQL JDBC Driver class into Java's `DriverManager`, allowing JDBC to establish connections to MySQL databases.

---

## 4. Security & Best Practices

### Q10: Why should passwords never be stored in plain text, and how does BCrypt work?
**Answer:**
Plain text passwords expose user credentials in data breaches. **BCrypt** (`jBCrypt`) uses a cryptographic adaptive hash algorithm with a randomly generated salt. It produces a 60-character one-way hash (`$2a$...`), ensuring passwords cannot be reversed or cracked via rainbow table attacks.

### Q11: How is input validation handled in this application?
**Answer:**
1. **Client-side**: HTML5 constraints and JavaScript (`main.js`) validate inputs before form submission to provide instant feedback.
2. **Server-side**: `UserServlet.java` re-validates all fields using Regex (for email format) and performs database queries to check for duplicate emails.

---

## 5. Deployment & Configuration

### Q12: What is `pom.xml` and what purpose does Maven serve?
**Answer:**
`pom.xml` (Project Object Model) is the core configuration file for Apache Maven. It declares project dependencies (MySQL Connector, JSTL, BCrypt, Servlet API), Java version targets, and build plugins for packaging the app into a `.war` file.

### Q13: What is the role of `web.xml`?
**Answer:**
`web.xml` is the Deployment Descriptor for Java web applications. It specifies welcome files, session timeout parameters, error pages, and custom Servlet mappings.
