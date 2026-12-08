-- BUSINESS AND ANALYTICAL QUERIES
USE university_management;

-- 1. Assign a student to a group.
-- UPDATE students SET group_id = 1 WHERE student_id = 1;

-- 2. Register a student for a course in a semester.
-- INSERT INTO enrollments (student_id, course_id, semester_id, enrollment_date)
-- VALUES (1, 1, 2, CURRENT_DATE());
-- The UNIQUE constraint prevents duplicate registration for the same course/semester.

-- 3. Record/update a student's grade (grade points use a 4.0 scale).
-- INSERT INTO grades (enrollment_id, numeric_grade, letter_grade, grade_points, graded_at)
-- VALUES (1, 92, 'A-', 3.70, CURRENT_DATE())
-- ON DUPLICATE KEY UPDATE numeric_grade=VALUES(numeric_grade),
--   letter_grade=VALUES(letter_grade), grade_points=VALUES(grade_points), graded_at=VALUES(graded_at);

-- 4. Record attendance for a class meeting.
-- INSERT INTO attendance (enrollment_id, schedule_id, attendance_date, attendance_status)
-- VALUES (1, 1, CURRENT_DATE(), 'Present');

-- 5. Register a tuition payment.
-- INSERT INTO payments (student_id, tuition_fee_id, payment_date, amount, payment_method, payment_status, reference_number)
-- VALUES (1, 1, CURRENT_DATE(), 100000, 'Online', 'Completed', 'PAY-NEW-001');

-- ANALYTICS

-- A. Average GPA by faculty for the selected semester.
SELECT f.faculty_name,
       ROUND(AVG(student_gpa.gpa), 2) AS average_gpa,
       COUNT(*) AS students_count
FROM (
  SELECT s.student_id, d.faculty_id,
         SUM(g.grade_points * c.credits) / NULLIF(SUM(c.credits), 0) AS gpa
  FROM students s
  JOIN student_groups sg ON sg.group_id = s.group_id
  JOIN programs p ON p.program_id = sg.program_id
  JOIN departments d ON d.department_id = p.department_id
  JOIN enrollments e ON e.student_id = s.student_id
  JOIN grades g ON g.enrollment_id = e.enrollment_id
  JOIN courses c ON c.course_id = e.course_id
  WHERE e.semester_id = 1 AND e.enrollment_status IN ('Completed','Failed')
  GROUP BY s.student_id, d.faculty_id
) AS student_gpa
JOIN faculties f ON f.faculty_id = student_gpa.faculty_id
GROUP BY f.faculty_id, f.faculty_name
ORDER BY average_gpa DESC;

-- B. Students with academic debt / failed courses.
SELECT s.student_id, CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       sg.group_code, ast.status, ast.outstanding_courses,
       COUNT(CASE WHEN g.grade_points = 0 THEN 1 END) AS failed_courses
FROM students s
LEFT JOIN student_groups sg ON sg.group_id = s.group_id
LEFT JOIN academic_statuses ast ON ast.student_id = s.student_id AND ast.semester_id = 1
LEFT JOIN enrollments e ON e.student_id = s.student_id AND e.semester_id = 1
LEFT JOIN grades g ON g.enrollment_id = e.enrollment_id
GROUP BY s.student_id, student_name, sg.group_code, ast.status, ast.outstanding_courses
HAVING failed_courses > 0 OR COALESCE(ast.outstanding_courses, 0) > 0
ORDER BY failed_courses DESC, student_name;

-- C. Teacher workload: number of scheduled teaching hours per semester.
SELECT t.teacher_id, CONCAT(t.first_name, ' ', t.last_name) AS teacher_name,
       COUNT(sc.schedule_id) AS weekly_class_sessions,
       ROUND(SUM(TIME_TO_SEC(TIMEDIFF(sc.end_time, sc.start_time))) / 3600, 2) AS scheduled_hours_per_week
FROM teachers t
LEFT JOIN schedules sc ON sc.teacher_id = t.teacher_id AND sc.semester_id = 1
GROUP BY t.teacher_id, teacher_name
ORDER BY scheduled_hours_per_week DESC;

-- D. Tuition debt by student (fee amount less completed payments).
SELECT s.student_id, CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       tf.academic_year, tf.amount AS tuition_amount,
       COALESCE(SUM(CASE WHEN pay.payment_status = 'Completed' THEN pay.amount ELSE 0 END), 0) AS paid_amount,
       GREATEST(tf.amount - COALESCE(SUM(CASE WHEN pay.payment_status = 'Completed' THEN pay.amount ELSE 0 END), 0), 0) AS debt_amount,
       tf.currency
FROM students s
JOIN student_groups sg ON sg.group_id = s.group_id
JOIN programs p ON p.program_id = sg.program_id
JOIN tuition_fees tf ON tf.program_id = p.program_id AND tf.academic_year = '2025-2026'
LEFT JOIN payments pay ON pay.student_id = s.student_id AND pay.tuition_fee_id = tf.tuition_fee_id
GROUP BY s.student_id, student_name, tf.academic_year, tf.amount, tf.currency
HAVING debt_amount > 0
ORDER BY debt_amount DESC;

-- E. GPA for every student in a selected semester using the stored function.
SELECT s.student_id, CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       calculate_student_gpa(s.student_id, 1) AS semester_gpa
FROM students s
ORDER BY semester_gpa DESC, student_name;

-- F. Attendance percentage per student.
SELECT s.student_id, CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       ROUND(100 * SUM(a.attendance_status IN ('Present','Late','Excused')) / NULLIF(COUNT(a.attendance_id), 0), 2) AS attendance_percent,
       COUNT(a.attendance_id) AS recorded_classes
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
LEFT JOIN attendance a ON a.enrollment_id = e.enrollment_id
GROUP BY s.student_id, student_name
ORDER BY attendance_percent DESC;

-- G. Course enrollment statistics.
SELECT c.course_code, c.course_name, sem.semester_name, sem.academic_year,
       COUNT(e.enrollment_id) AS enrolled_students,
       SUM(e.enrollment_status = 'Completed') AS completed,
       SUM(e.enrollment_status = 'Failed') AS failed
FROM courses c
JOIN enrollments e ON e.course_id = c.course_id
JOIN semesters sem ON sem.semester_id = e.semester_id
GROUP BY c.course_id, c.course_code, c.course_name, sem.semester_id, sem.semester_name, sem.academic_year
ORDER BY enrolled_students DESC;
