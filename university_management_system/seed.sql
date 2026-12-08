-- Sample data for UNIVERSITY MANAGEMENT SYSTEM
USE university_management;

INSERT INTO faculties (faculty_name, dean_name) VALUES
('Faculty of Information Technologies','Dr. A. Sadykov'),
('Faculty of Economics','Dr. M. Omarova');

INSERT INTO departments (faculty_id, department_name) VALUES
(1,'Computer Science'),(1,'Information Systems'),(2,'Finance and Accounting');

INSERT INTO programs (department_id, program_name, degree_level, duration_years) VALUES
(1,'Software Engineering','Bachelor',4),
(2,'Information Systems','Bachelor',4),
(3,'Finance','Bachelor',4);

INSERT INTO teachers (department_id, first_name, last_name, email, employment_status, hired_at) VALUES
(1,'Aidar','Sadykov','aidar.sadykov@university.kz','Active','2020-09-01'),
(1,'Dana','Kassenova','dana.kassenova@university.kz','Active','2021-02-15'),
(2,'Murat','Iskakov','murat.iskakov@university.kz','Active','2019-08-20'),
(3,'Aigerim','Omarova','aigerim.omarova@university.kz','Active','2018-09-01');

INSERT INTO student_groups (program_id, group_code, admission_year, curator_teacher_id) VALUES
(1,'SE-24-1',2024,1),(1,'SE-23-1',2023,2),(2,'IS-24-1',2024,3),(3,'FN-24-1',2024,4);

INSERT INTO students (group_id, first_name, last_name, email, date_of_birth, admission_date, student_status) VALUES
(1,'Nurlan','Abilov','nurlan.abilov@student.kz','2006-03-12','2024-09-01','Active'),
(1,'Aruzhan','Kim','aruzhan.kim@student.kz','2006-07-21','2024-09-01','Active'),
(2,'Dias','Bekov','dias.bekov@student.kz','2005-11-02','2023-09-01','Active'),
(3,'Madina','Serik','madina.serik@student.kz','2006-01-17','2024-09-01','Active'),
(4,'Alikhan','Nurpeisov','alikhan.nurpeisov@student.kz','2006-05-30','2024-09-01','Active'),
(2,'Amina','Tulegen','amina.tulegen@student.kz','2005-09-14','2023-09-01','Active');

INSERT INTO courses (department_id, course_code, course_name, credits) VALUES
(1,'CS101','Introduction to Programming',5),
(1,'CS102','Database Systems',5),
(1,'CS103','Computer Networks',4),
(2,'IS101','Information Systems Fundamentals',5),
(3,'FN101','Introduction to Finance',5),
(3,'FN102','Accounting Principles',4);

INSERT INTO semesters (semester_name, academic_year, start_date, end_date) VALUES
('Fall','2025-2026','2025-09-01','2025-12-25'),
('Spring','2025-2026','2026-01-12','2026-05-30');

INSERT INTO enrollments (student_id, course_id, semester_id, enrollment_date, enrollment_status) VALUES
(1,1,1,'2025-09-02','Completed'),(1,2,1,'2025-09-02','Completed'),(1,3,1,'2025-09-02','Completed'),
(2,1,1,'2025-09-02','Completed'),(2,2,1,'2025-09-02','Failed'),
(3,1,1,'2025-09-02','Completed'),(3,2,1,'2025-09-02','Completed'),
(4,4,1,'2025-09-02','Completed'),(4,2,1,'2025-09-02','Completed'),
(5,5,1,'2025-09-02','Completed'),(5,6,1,'2025-09-02','Completed'),
(6,1,1,'2025-09-02','Completed'),(6,3,1,'2025-09-02','Failed');

INSERT INTO grades (enrollment_id, numeric_grade, letter_grade, grade_points, graded_at) VALUES
(1,92,'A-',3.70,'2025-12-20'),(2,88,'B+',3.30,'2025-12-20'),(3,81,'B-',2.70,'2025-12-20'),
(4,95,'A',4.00,'2025-12-20'),(5,48,'F',0.00,'2025-12-20'),
(6,76,'B-',2.70,'2025-12-20'),(7,84,'B',3.00,'2025-12-20'),
(8,90,'A-',3.70,'2025-12-20'),(9,86,'B+',3.30,'2025-12-20'),
(10,79,'B-',2.70,'2025-12-20'),(11,91,'A-',3.70,'2025-12-20'),
(12,67,'C+',2.30,'2025-12-20'),(13,42,'F',0.00,'2025-12-20');

INSERT INTO academic_statuses (student_id, semester_id, status, outstanding_courses, notes) VALUES
(1,1,'Good standing',0,'All courses completed successfully'),
(2,1,'Academic warning',1,'One failed course'),
(3,1,'Good standing',0,'Normal academic progress'),
(4,1,'Good standing',0,'Normal academic progress'),
(5,1,'Good standing',0,'Normal academic progress'),
(6,1,'Academic probation',1,'One failed course; improvement required');

INSERT INTO classrooms (building, room_number, capacity, room_type) VALUES
('A','201',35,'Lecture'),('A','305',24,'Laboratory'),('B','110',40,'Seminar'),('C','202',30,'Lecture');

INSERT INTO schedules (course_id, teacher_id, group_id, semester_id, classroom_id, day_of_week, start_time, end_time) VALUES
(1,1,1,1,2,'Monday','09:00:00','10:30:00'),
(2,2,1,1,1,'Tuesday','10:00:00','11:30:00'),
(3,1,2,1,4,'Wednesday','12:00:00','13:30:00'),
(4,3,3,1,3,'Thursday','09:00:00','10:30:00'),
(5,4,4,1,1,'Friday','11:00:00','12:30:00'),
(6,4,4,1,3,'Tuesday','14:00:00','15:30:00'),
(1,1,2,1,2,'Friday','09:00:00','10:30:00');

INSERT INTO attendance (enrollment_id, schedule_id, attendance_date, attendance_status) VALUES
(1,1,'2025-09-08','Present'),(1,1,'2025-09-15','Present'),(1,1,'2025-09-22','Late'),
(4,1,'2025-09-08','Absent'),(4,1,'2025-09-15','Present'),(4,1,'2025-09-22','Present'),
(2,2,'2025-09-09','Present'),(2,2,'2025-09-16','Absent'),
(6,7,'2025-09-12','Present'),(6,7,'2025-09-19','Present');

INSERT INTO tuition_fees (program_id, academic_year, amount, currency) VALUES
(1,'2025-2026',1200000.00,'KZT'),
(2,'2025-2026',1150000.00,'KZT'),
(3,'2025-2026',1100000.00,'KZT');

INSERT INTO payments (student_id, tuition_fee_id, payment_date, amount, payment_method, payment_status, reference_number) VALUES
(1,1,'2025-09-05',1200000.00,'Bank transfer','Completed','PAY-2025-001'),
(2,1,'2025-09-05',600000.00,'Card','Completed','PAY-2025-002'),
(2,1,'2025-10-05',200000.00,'Online','Completed','PAY-2025-003'),
(3,1,'2025-09-06',1200000.00,'Bank transfer','Completed','PAY-2025-004'),
(4,2,'2025-09-06',1150000.00,'Bank transfer','Completed','PAY-2025-005'),
(5,3,'2025-09-07',700000.00,'Card','Completed','PAY-2025-006'),
(6,1,'2025-09-07',1200000.00,'Online','Completed','PAY-2025-007');
