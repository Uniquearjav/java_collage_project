# College Student Portal (Advanced Java + JSP + JDBC)

A sample college portal with student login, student profile, marks, and fee status.

## Technology
- Java 17
- JSP and Jakarta Servlets 6
- JDBC and MySQL 8+
- Apache Tomcat 10.1+
- Maven
- BCrypt password hashing

## 1. Requirements
Install JDK 17, Maven, MySQL 8+, and Apache Tomcat 10.1 or later.

## 2. Create the database
Run `database/college_portal.sql` in MySQL Workbench or the MySQL command line.

The SQL creates a sample student (ID 101) and a sample fee record (₹50,000 total, ₹30,000 paid).

## 3. Configure database connection
The app reads these environment variables:
- `DB_URL` (default: `jdbc:mysql://localhost:3306/college_portal?useSSL=false&serverTimezone=UTC`)
- `DB_USER` (default: `root`)
- `DB_PASSWORD` (default: empty)

Set them to match your local MySQL installation. Do not commit real database credentials.

## 4. Generate a BCrypt password hash
Build the project, then run `com.college.PasswordGenerator` from your IDE with the password `Student@123` as its program argument (or run it without arguments to use that sample password).

Copy the printed BCrypt hash into `database/college_portal.sql` in place of `REPLACE_WITH_BCRYPT_HASH`, then execute the users INSERT statement in MySQL. Alternatively, run this SQL after replacing the placeholder:

```sql
USE college_portal;
INSERT INTO users (username, password_hash, student_id)
VALUES ('rahul101', '<PASTE_BCRYPT_HASH>', 101);
```

Sample login:
- Username: `rahul101`
- Password: `Student@123`

The password is not stored in plaintext. The database stores only its BCrypt hash.

## 5. Build and deploy
From the project root:

```bash
mvn clean package
```

Copy `target/CollegePortal.war` into Tomcat's `webapps` directory, start Tomcat, and open:

`http://localhost:8080/CollegePortal/`

In Eclipse: Import as Existing Maven Project, configure Tomcat 10.1, then Run on Server.

## Pages
- `/login.jsp` — login form
- `/student` — authenticated student dashboard
- `/fees` — authenticated fee summary
- `/logout` — invalidates the session

## Notes
- The fee page is read-only; it does not process online payments.
- This is an educational starter project, not a production-ready college information system.
- Before production use, add HTTPS, secure cookie settings, CSRF protection, robust output escaping, role-based administration, audit logging, database backups, and managed secrets.
- Keep student information private and use only authorized test data.
