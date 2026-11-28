# QuizMaster — Online Quiz Application

A complete Java web application built with Jakarta Servlets, JSP, MySQL, and Maven,
designed for Apache Tomcat 11 and Java 21+.

---

## Project Structure

```
OnlineQuizApplication/
├── pom.xml
└── src/
    └── main/
        ├── java/com/quiz/
        │   ├── model/
        │   │   ├── Student.java
        │   │   ├── Admin.java
        │   │   ├── Quiz.java
        │   │   ├── Question.java
        │   │   ├── QuizAttempt.java
        │   │   └── AttemptDetail.java
        │   ├── dao/
        │   │   ├── StudentDAO.java
        │   │   ├── AdminDAO.java
        │   │   ├── QuizDAO.java
        │   │   ├── QuestionDAO.java
        │   │   └── QuizAttemptDAO.java
        │   ├── controller/
        │   │   ├── StudentRegisterServlet.java
        │   │   ├── StudentLoginServlet.java
        │   │   ├── StudentLogoutServlet.java
        │   │   ├── StudentDashboardServlet.java
        │   │   ├── TakeQuizServlet.java
        │   │   ├── SubmitQuizServlet.java
        │   │   ├── ResultServlet.java
        │   │   ├── QuizHistoryServlet.java
        │   │   ├── AdminLoginServlet.java
        │   │   ├── AdminLogoutServlet.java
        │   ��   ├── AdminDashboardServlet.java
        │   │   ├── AdminQuizServlet.java
        │   │   └── AdminQuestionServlet.java
        │   └── util/
        │       ├── DBConnection.java
        │       ├── PasswordUtil.java
        │       └── ValidationUtil.java
        ├── resources/
        │   └── schema.sql
        └── webapp/
            ├── index.jsp
            ├── WEB-INF/web.xml
            ├── css/style.css
            ├── js/quiz.js
            └── jsp/
                ├── student/
                │   ├── login.jsp
                │   ├── register.jsp
                │   ├── dashboard.jsp
                │   ├── take-quiz.jsp
                │   ├── result.jsp
                │   └── history.jsp
                ├── admin/
                │   ├── login.jsp
                │   ├── dashboard.jsp
                │   ├── quiz-form.jsp
                │   ├── question-list.jsp
                │   └── question-form.jsp
                └── error/
                    ├── 404.jsp
                    └── 500.jsp
```

---

## Prerequisites

| Tool | Version | Download |
|------|---------|----------|
| JDK | 21 or 25 | https://adoptium.net |
| Apache Tomcat | 11.x | https://tomcat.apache.org/download-11.cgi |
| MySQL | 8.x | https://dev.mysql.com/downloads/mysql/ |
| Maven | 3.9+ | https://maven.apache.org/download.cgi |
| Eclipse IDE | 2024-03+ | https://www.eclipse.org/downloads/ |

---

## Step 1 — Database Setup

Open MySQL Workbench or the MySQL CLI and run:

```bash
mysql -u root -p < src/main/resources/schema.sql
```

Or paste the contents of `schema.sql` directly into MySQL Workbench and execute.

This creates:
- Database: `quiz_db`
- Tables: `students`, `admins`, `quizzes`, `questions`, `quiz_attempts`, `attempt_details`
- Sample admin: `admin` / `admin123`
- 3 sample quizzes with 10, 8, and 7 questions

### Change MySQL password (if needed)

Edit `src/main/java/com/quiz/util/DBConnection.java`:

```java
private static final String PASSWORD = "your_mysql_password";
```

---

## Step 2 — Build with Maven

```bash
cd "Online Quiz Application"
mvn clean package
```

The WAR file is generated at: `target/OnlineQuizApplication.war`

---

## Step 3 — Deploy to Tomcat 11

### Option A — Copy WAR file

Copy `target/OnlineQuizApplication.war` to Tomcat's `webapps/` folder, then start Tomcat:

```bash
# Windows
%TOMCAT_HOME%\bin\startup.bat

# Linux/Mac
$TOMCAT_HOME/bin/startup.sh
```

### Option B — Eclipse WTP (Web Tools Platform)

1. Open Eclipse → Window → Preferences → Server → Runtime Environments
2. Add Apache Tomcat 11
3. Right-click project → Run As → Run on Server
4. Select your Tomcat 11 instance

---

## Step 4 — Eclipse Configuration

1. File → Import → Maven → Existing Maven Projects → Select this folder
2. Right-click project → Properties → Project Facets
   - Java: 21
   - Dynamic Web Module: 6.0
   - JavaScript: checked
3. Right-click project → Maven → Update Project
4. Add Tomcat 11 server in Servers tab

---

## Application URLs

After deployment, the app runs at: `http://localhost:8080/OnlineQuizApplication/`

| Page | URL |
|------|-----|
| Student Login | `/login` |
| Student Register | `/register` |
| Student Dashboard | `/student/dashboard` |
| Take Quiz | `/student/take-quiz?quizId=1` |
| Quiz Result | `/student/result?attemptId=1` |
| Quiz History | `/student/history` |
| Admin Login | `/admin/login` |
| Admin Dashboard | `/admin/dashboard` |

---

## Default Credentials

### Admin
- **Username:** `admin`
- **Password:** `admin123`

### Create a student account
Register at `/register` with any username, email, and password (min 6 chars).

---

## Features

### Student Features
- ✅ Secure registration with BCrypt password hashing
- ✅ Login / logout with HTTP session management
- ✅ Dashboard showing all available quizzes
- ✅ Take quizzes with countdown timer (auto-submit when time expires)
- ✅ Question navigation panel (jump to any question)
- ✅ Progress bar showing answered questions
- ✅ Automatic server-side score calculation
- ✅ Detailed result page with correct/incorrect answers
- ✅ Full quiz history with attempt review

### Admin Features
- ✅ Separate admin login
- ✅ Add, edit, delete quizzes
- ✅ Add, edit, delete questions per quiz
- ✅ View all quizzes and question counts

---

## Architecture (MVC)

```
Browser ──► Servlet (Controller) ──► DAO (Data Access) ──► MySQL
                │                          │
                ▼                          ▼
              JSP (View)              Model (POJO)
```

- **Model:** Plain Java objects (POJOs) in `com.quiz.model`
- **View:** JSP pages with JSTL in `webapp/jsp/`
- **Controller:** Jakarta Servlets in `com.quiz.controller`
- **DAO:** JDBC data access layer in `com.quiz.dao`
- **Util:** BCrypt password hashing, DB connection, validation

---

## Security Notes

- Passwords are hashed with BCrypt (work factor 12)
- All DB queries use `PreparedStatement` to prevent SQL injection
- Session-based authentication for both students and admins
- Server-side session validation on every protected URL
- User input is sanitized before storage

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| `Communications link failure` | Check MySQL is running and password in `DBConnection.java` |
| `ClassNotFoundException: com.mysql.cj.jdbc.Driver` | Ensure MySQL connector JAR is in `pom.xml` and Maven dependencies are downloaded |
| `404 on /login` | Check Tomcat started, WAR deployed, and project facets set to Dynamic Web Module 6.0 |
| `JSTL not found` | The JSTL runtime JARs are included via Maven — make sure Maven build succeeded |
| BCrypt error | Verify `jbcrypt-0.4.jar` dependency resolved by Maven |

---

## Regenerating the Admin BCrypt Hash

If you want a different admin password, run this snippet:

```java
// Temporary main class — run once, then delete
import org.mindrot.jbcrypt.BCrypt;
public class HashGen {
    public static void main(String[] args) {
        System.out.println(BCrypt.hashpw("your_new_password", BCrypt.gensalt(12)));
    }
}
```

Then update the `admins` table:

```sql
UPDATE admins SET password_hash = 'paste_new_hash_here' WHERE username = 'admin';
```
