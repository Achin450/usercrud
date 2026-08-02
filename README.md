# Advanced Java User Management CRUD System

A production-ready **User Management System** built with **Advanced Java** using **JSP, Servlets, JDBC, MySQL, Maven, Apache Tomcat 10+**, and **Bootstrap 5**.

---

## 🌟 Key Features

- **MVC Architecture**: Strict separation of concerns (Model, View, Controller, DAO).
- **Secure Password Hashing**: Passwords stored using industry-standard **BCrypt** (`jBCrypt`).
- **SQL Injection Prevention**: 100% Parameterized queries using `PreparedStatement` with `try-with-resources`.
- **Search, Sorting & Pagination**: Live keyword searching, dynamic column sorting, and 10 records/page pagination.
- **Form Validation**: Dual-layer client-side (JavaScript) and server-side (Servlet regex & duplicate email checks) validation.
- **Post/Redirect/Get (PRG) Pattern**: Eliminates duplicate form submissions on page refresh.
- **Accidental Delete Protection**: Bootstrap 5 confirmation modal dialogs.
- **Modern UI**: Blue-white responsive layout with glassmorphism card elevation, micro-animations, toast notifications, and empty-state indicators.

---

## 🏗️ Project Architecture & Folder Structure

```text
usercrud/
├── pom.xml                                   # Maven build & dependency configuration
├── schema.sql                                # Database schema & sample dataset script
├── README.md                                 # Documentation & setup guide
├── VIVA_QUESTIONS.md                         # College Viva interview Q&A
└── src/
    └── main/
        ├── java/
        │   └── com/
        │       └── example/
        │           └── usercrud/
        │               ├── model/
        │               │   └── User.java           # User entity model (POJO)
        │               ├── dao/
        │               │   └── UserDAO.java        # JDBC Data Access Object
        │               ├── util/
        │               │   ├── DBConnection.java   # JDBC Connection Manager
        │               │   └── PasswordUtil.java   # BCrypt Hashing Utility
        │               └── controller/
        │                   └── UserServlet.java    # Front Controller Servlet
        └── webapp/
            ├── WEB-INF/
            │   └── web.xml                   # Web Deployment Descriptor
            ├── css/
            │   └── style.css                 # Custom theme stylesheet
            ├── js/
            │   └── main.js                   # Client validation & UI logic
            ├── includes/
            │   ├── header.jsp                # Header & CDNs
            │   ├── navbar.jsp                # Responsive Navbar
            │   └── footer.jsp                # Shared Footer
            ├── index.jsp                     # Dashboard & Statistics
            ├── addUser.jsp                   # Registration Form
            ├── editUser.jsp                  # Edit Profile Form
            └── listUsers.jsp                 # User Directory & Table
```

---

## 📋 Technology Stack

| Component | Technology | Version |
| :--- | :--- | :--- |
| **Language** | Java | 17 LTS |
| **Web Server** | Apache Tomcat | 10.1+ (Jakarta EE 10) |
| **Servlet Engine** | Jakarta Servlet API | 6.0.0 |
| **View Template** | JSP & JSTL | 3.1.0 / 3.0.0 |
| **Database** | MySQL | 8.0+ |
| **Build Tool** | Apache Maven | 3.8+ |
| **Security** | jBCrypt | 0.4 |
| **UI Framework** | Bootstrap | 5.3.2 |
| **Icons** | Font Awesome | 6.4.2 |

---

## 🚀 Step-by-Step Setup Guide

### 1. Database Setup (MySQL)
1. Open MySQL Workbench or CLI.
2. Run the provided [`schema.sql`](file:///d:/CRUD/schema.sql) script:
   ```sql
   SOURCE d:/CRUD/schema.sql;
   ```
   Or execute `schema.sql` directly inside your MySQL client.

### 2. Configure Database Credentials
Open [`DBConnection.java`](file:///d:/CRUD/src/main/java/com/example/usercrud/util/DBConnection.java) and update your MySQL username and password if different:
```java
private static final String URL = System.getProperty("db.url", 
        "jdbc:mysql://localhost:3306/usercrud?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC");
private static final String USER = System.getProperty("db.user", "root");
private static final String PASSWORD = System.getProperty("db.password", "root");
```

### 3. Build WAR Package with Maven
Open terminal inside project root folder (`d:/CRUD`) and run:
```bash
mvn clean package
```
This compiles the source code and generates `target/usercrud.war`.

---

## 💻 Deployment Options

### Option A: Eclipse IDE (Web Tools Platform)
1. Import project: `File` -> `Import...` -> `Existing Maven Projects` -> Select `d:/CRUD`.
2. Right-click project -> `Run As` -> `Run on Server` -> Select **Apache Tomcat 10.1+**.
3. Access application at: `http://localhost:8080/usercrud/`

### Option B: IntelliJ IDEA Ultimate
1. Open project directory `d:/CRUD`.
2. Go to `Run` -> `Edit Configurations...` -> Add new `Tomcat Server (Local)`.
3. Under Deployment tab, add `usercrud:war exploded` artifact.
4. Run server and open `http://localhost:8080/usercrud/`.

### Option C: Standalone Tomcat
1. Copy `target/usercrud.war` into Tomcat's `webapps/` folder.
2. Start Tomcat using `bin/startup.bat` (Windows) or `bin/startup.sh` (Linux/Mac).
3. Access `http://localhost:8080/usercrud/`.

---

## 🛠️ Common Errors & Troubleshooting

1. **`jakarta.servlet.ServletException` / ClassNotFoundException**:
   - *Cause*: Tomcat 9 or older is being used (which uses `javax.servlet` instead of `jakarta.servlet`).
   - *Fix*: Deploy on **Apache Tomcat 10.0+**.

2. **`SQLException: Access denied for user 'root'@'localhost'`**:
   - *Cause*: Incorrect database credentials.
   - *Fix*: Update username/password in [`DBConnection.java`](file:///d:/CRUD/src/main/java/com/example/usercrud/util/DBConnection.java).

3. **`JSTL Taglib uri http://java.sun.com/jsp/jstl/core cannot be resolved`**:
   - *Cause*: Mismatched JSTL namespace for Jakarta EE.
   - *Fix*: This project uses `jakarta.tags.core` compatible with Jakarta EE 10.

---

## 📄 License & Credits
Developed as an Advanced Java College Project demonstrating MVC design principles, JDBC best practices, and secure web application development.
