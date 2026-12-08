-- UNIVERSITY MANAGEMENT SYSTEM
-- Database: MySQL 8.0+
-- Run this file first.

CREATE DATABASE IF NOT EXISTS university_management
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE university_management;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS attendance;
DROP TABLE IF EXISTS grades;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS tuition_fees;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS schedules;
DROP TABLE IF EXISTS classrooms;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS teachers;
DROP TABLE IF EXISTS student_groups;
DROP TABLE IF EXISTS programs;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS faculties;
DROP TABLE IF EXISTS academic_statuses;
DROP TABLE IF EXISTS semesters;
DROP TABLE IF EXISTS students;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE faculties (
  faculty_id INT AUTO_INCREMENT PRIMARY KEY,
  faculty_name VARCHAR(120) NOT NULL UNIQUE,
  dean_name VARCHAR(120),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE departments (
  department_id INT AUTO_INCREMENT PRIMARY KEY,
  faculty_id INT NOT NULL,
  department_name VARCHAR(120) NOT NULL,
  CONSTRAINT uq_department UNIQUE (faculty_id, department_name),
  CONSTRAINT fk_department_faculty FOREIGN KEY (faculty_id)
    REFERENCES faculties(faculty_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE programs (
  program_id INT AUTO_INCREMENT PRIMARY KEY,
  department_id INT NOT NULL,
  program_name VARCHAR(150) NOT NULL,
  degree_level ENUM('Bachelor','Master','PhD') NOT NULL DEFAULT 'Bachelor',
  duration_years TINYINT UNSIGNED NOT NULL DEFAULT 4,
  CONSTRAINT fk_program_department FOREIGN KEY (department_id)
    REFERENCES departments(department_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE student_groups (
  group_id INT AUTO_INCREMENT PRIMARY KEY,
  program_id INT NOT NULL,
  group_code VARCHAR(30) NOT NULL UNIQUE,
  admission_year YEAR NOT NULL,
  curator_teacher_id INT NULL,
  CONSTRAINT fk_group_program FOREIGN KEY (program_id)
    REFERENCES programs(program_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE teachers (
  teacher_id INT AUTO_INCREMENT PRIMARY KEY,
  department_id INT NOT NULL,
  first_name VARCHAR(60) NOT NULL,
  last_name VARCHAR(60) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  employment_status ENUM('Active','On leave','Inactive') NOT NULL DEFAULT 'Active',
  hired_at DATE,
  CONSTRAINT fk_teacher_department FOREIGN KEY (department_id)
    REFERENCES departments(department_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

ALTER TABLE student_groups
  ADD CONSTRAINT fk_group_curator FOREIGN KEY (curator_teacher_id)
  REFERENCES teachers(teacher_id) ON UPDATE CASCADE ON DELETE SET NULL;

CREATE TABLE students (
  student_id INT AUTO_INCREMENT PRIMARY KEY,
  group_id INT NULL,
  first_name VARCHAR(60) NOT NULL,
  last_name VARCHAR(60) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  date_of_birth DATE,
  admission_date DATE NOT NULL,
  student_status ENUM('Active','Graduated','Suspended','Expelled') NOT NULL DEFAULT 'Active',
  CONSTRAINT fk_student_group FOREIGN KEY (group_id)
    REFERENCES student_groups(group_id) ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE courses (
  course_id INT AUTO_INCREMENT PRIMARY KEY,
  department_id INT NOT NULL,
  course_code VARCHAR(20) NOT NULL UNIQUE,
  course_name VARCHAR(150) NOT NULL,
  credits TINYINT UNSIGNED NOT NULL,
  CONSTRAINT chk_course_credits CHECK (credits BETWEEN 1 AND 30),
  CONSTRAINT fk_course_department FOREIGN KEY (department_id)
    REFERENCES departments(department_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE semesters (
  semester_id INT AUTO_INCREMENT PRIMARY KEY,
  semester_name VARCHAR(40) NOT NULL,
  academic_year VARCHAR(9) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  CONSTRAINT uq_semester UNIQUE (semester_name, academic_year),
  CONSTRAINT chk_semester_dates CHECK (end_date > start_date)
) ENGINE=InnoDB;

CREATE TABLE enrollments (
  enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  course_id INT NOT NULL,
  semester_id INT NOT NULL,
  enrollment_date DATE NOT NULL,
  enrollment_status ENUM('Enrolled','Completed','Withdrawn','Failed') NOT NULL DEFAULT 'Enrolled',
  CONSTRAINT uq_student_course_semester UNIQUE (student_id, course_id, semester_id),
  CONSTRAINT fk_enrollment_student FOREIGN KEY (student_id)
    REFERENCES students(student_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_enrollment_course FOREIGN KEY (course_id)
    REFERENCES courses(course_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_enrollment_semester FOREIGN KEY (semester_id)
    REFERENCES semesters(semester_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE grades (
  grade_id INT AUTO_INCREMENT PRIMARY KEY,
  enrollment_id INT NOT NULL UNIQUE,
  numeric_grade DECIMAL(5,2) NOT NULL,
  letter_grade VARCHAR(2) NOT NULL,
  grade_points DECIMAL(3,2) NOT NULL,
  graded_at DATE NOT NULL,
  CONSTRAINT chk_numeric_grade CHECK (numeric_grade BETWEEN 0 AND 100),
  CONSTRAINT chk_grade_points CHECK (grade_points BETWEEN 0 AND 4),
  CONSTRAINT fk_grade_enrollment FOREIGN KEY (enrollment_id)
    REFERENCES enrollments(enrollment_id) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE academic_statuses (
  academic_status_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  semester_id INT NOT NULL,
  status ENUM('Good standing','Academic warning','Academic probation','Suspended') NOT NULL,
  outstanding_courses TINYINT UNSIGNED NOT NULL DEFAULT 0,
  notes VARCHAR(255),
  CONSTRAINT uq_student_academic_status UNIQUE (student_id, semester_id),
  CONSTRAINT fk_status_student FOREIGN KEY (student_id)
    REFERENCES students(student_id) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_status_semester FOREIGN KEY (semester_id)
    REFERENCES semesters(semester_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE classrooms (
  classroom_id INT AUTO_INCREMENT PRIMARY KEY,
  building VARCHAR(80) NOT NULL,
  room_number VARCHAR(20) NOT NULL,
  capacity SMALLINT UNSIGNED NOT NULL,
  room_type ENUM('Lecture','Laboratory','Seminar') NOT NULL DEFAULT 'Lecture',
  CONSTRAINT uq_classroom UNIQUE (building, room_number)
) ENGINE=InnoDB;

CREATE TABLE schedules (
  schedule_id INT AUTO_INCREMENT PRIMARY KEY,
  course_id INT NOT NULL,
  teacher_id INT NOT NULL,
  group_id INT NOT NULL,
  semester_id INT NOT NULL,
  classroom_id INT NOT NULL,
  day_of_week ENUM('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday') NOT NULL,
  start_time TIME NOT NULL,
  end_time TIME NOT NULL,
  CONSTRAINT chk_schedule_time CHECK (end_time > start_time),
  CONSTRAINT fk_schedule_course FOREIGN KEY (course_id)
    REFERENCES courses(course_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_schedule_teacher FOREIGN KEY (teacher_id)
    REFERENCES teachers(teacher_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_schedule_group FOREIGN KEY (group_id)
    REFERENCES student_groups(group_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_schedule_semester FOREIGN KEY (semester_id)
    REFERENCES semesters(semester_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_schedule_classroom FOREIGN KEY (classroom_id)
    REFERENCES classrooms(classroom_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE attendance (
  attendance_id INT AUTO_INCREMENT PRIMARY KEY,
  enrollment_id INT NOT NULL,
  schedule_id INT NOT NULL,
  attendance_date DATE NOT NULL,
  attendance_status ENUM('Present','Absent','Late','Excused') NOT NULL,
  CONSTRAINT uq_attendance UNIQUE (enrollment_id, schedule_id, attendance_date),
  CONSTRAINT fk_attendance_enrollment FOREIGN KEY (enrollment_id)
    REFERENCES enrollments(enrollment_id) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_attendance_schedule FOREIGN KEY (schedule_id)
    REFERENCES schedules(schedule_id) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE tuition_fees (
  tuition_fee_id INT AUTO_INCREMENT PRIMARY KEY,
  program_id INT NOT NULL,
  academic_year VARCHAR(9) NOT NULL,
  amount DECIMAL(12,2) NOT NULL,
  currency CHAR(3) NOT NULL DEFAULT 'KZT',
  CONSTRAINT uq_program_fee UNIQUE (program_id, academic_year),
  CONSTRAINT chk_tuition_amount CHECK (amount >= 0),
  CONSTRAINT fk_fee_program FOREIGN KEY (program_id)
    REFERENCES programs(program_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE payments (
  payment_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  tuition_fee_id INT NOT NULL,
  payment_date DATE NOT NULL,
  amount DECIMAL(12,2) NOT NULL,
  payment_method ENUM('Cash','Card','Bank transfer','Online') NOT NULL,
  payment_status ENUM('Completed','Pending','Refunded') NOT NULL DEFAULT 'Completed',
  reference_number VARCHAR(60) UNIQUE,
  CONSTRAINT chk_payment_amount CHECK (amount > 0),
  CONSTRAINT fk_payment_student FOREIGN KEY (student_id)
    REFERENCES students(student_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_payment_fee FOREIGN KEY (tuition_fee_id)
    REFERENCES tuition_fees(tuition_fee_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE INDEX idx_students_group ON students(group_id);
CREATE INDEX idx_enrollments_semester ON enrollments(semester_id);
CREATE INDEX idx_schedules_teacher ON schedules(teacher_id, semester_id);
CREATE INDEX idx_attendance_date ON attendance(attendance_date);
CREATE INDEX idx_payments_student ON payments(student_id, payment_status);

-- Calculate GPA for one student in one semester (weighted by course credits).
DELIMITER $$
CREATE FUNCTION calculate_student_gpa(p_student_id INT, p_semester_id INT)
RETURNS DECIMAL(3,2)
READS SQL DATA
BEGIN
  DECLARE v_gpa DECIMAL(3,2);
  SELECT ROUND(SUM(g.grade_points * c.credits) / NULLIF(SUM(c.credits), 0), 2)
    INTO v_gpa
  FROM enrollments e
  JOIN grades g ON g.enrollment_id = e.enrollment_id
  JOIN courses c ON c.course_id = e.course_id
  WHERE e.student_id = p_student_id
    AND e.semester_id = p_semester_id
    AND e.enrollment_status IN ('Completed','Failed');
  RETURN COALESCE(v_gpa, 0.00);
END$$
DELIMITER ;
