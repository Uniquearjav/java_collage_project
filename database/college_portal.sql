CREATE DATABASE IF NOT EXISTS college_portal;
USE college_portal;

CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    dob DATE,
    academic_year VARCHAR(20),
    course VARCHAR(100),
    marks DECIMAL(5,2)
);

CREATE TABLE IF NOT EXISTS users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(100) NOT NULL,
    student_id INT NOT NULL UNIQUE,
    CONSTRAINT fk_user_student FOREIGN KEY (student_id)
        REFERENCES students(student_id)
);

CREATE TABLE IF NOT EXISTS fees (
    fee_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL UNIQUE,
    total_fee DECIMAL(10,2) NOT NULL,
    paid_amount DECIMAL(10,2) NOT NULL DEFAULT 0,
    CONSTRAINT fk_fee_student FOREIGN KEY (student_id)
        REFERENCES students(student_id),
    CONSTRAINT chk_fee_nonnegative CHECK (
        total_fee >= 0 AND paid_amount >= 0 AND paid_amount <= total_fee
    )
);

INSERT INTO students
(student_id, full_name, dob, academic_year, course, marks)
VALUES
(101, 'Rahul Sharma', '2006-05-12', '2026-2027', 'BCA', 85.50)
ON DUPLICATE KEY UPDATE full_name = VALUES(full_name);

INSERT INTO fees (student_id, total_fee, paid_amount)
VALUES (101, 50000.00, 30000.00)
ON DUPLICATE KEY UPDATE total_fee = VALUES(total_fee),
                        paid_amount = VALUES(paid_amount);

-- After generating a BCrypt hash using PasswordGenerator.java,
-- replace the placeholder below with that hash.
-- Example username: rahul101
INSERT INTO users (username, password_hash, student_id)
VALUES ('rahul101', 'REPLACE_WITH_BCRYPT_HASH', 101)
ON DUPLICATE KEY UPDATE password_hash = VALUES(password_hash);
