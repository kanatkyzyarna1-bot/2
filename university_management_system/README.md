# University Management System (CASE 02)

A relational database project for managing a university's academic process. The project is implemented for **MySQL 8.0+** and covers the required tables, business operations, and analytical reports from CASE 02.

## Project contents

| File | Purpose |
|---|---|
| `schema.sql` | Creates the database, 16 relational tables, constraints, indexes, and the GPA function |
| `seed.sql` | Inserts demonstration data for faculties, departments, programs, groups, students, teachers, courses, grades, attendance, and payments |
| `reports.sql` | Contains example business operations and analytical SQL reports |
| `ERD.md` | Text-based entity relationship overview |

## Database coverage

The database includes all required entities: `students`, `faculties`, `departments`, `programs`, `student_groups` (the groups entity), `teachers`, `courses`, `semesters`, `enrollments`, `grades`, `attendance`, `classrooms`, `schedules`, `tuition_fees`, `payments`, and `academic_statuses`.

### Main business functions

- Assign students to academic groups.
- Register students for courses by semester.
- Store grades and calculate credit-weighted GPA on a 4.0 scale.
- Track attendance (`Present`, `Absent`, `Late`, `Excused`).
- Track tuition fees, completed payments, and outstanding balances.

### Analytical reports

1. Average GPA by faculty.
2. Students with failed courses or academic debt.
3. Teacher workload based on scheduled class hours.
4. Outstanding tuition debt by student.
5. GPA for each student using `calculate_student_gpa()`.
6. Attendance percentage by student.
7. Enrollment and course completion statistics.

## How to run

You need MySQL Server 8.0 or newer and a SQL client such as MySQL Workbench.

Run the files in this order:

1. Open and execute `schema.sql`.
2. Open and execute `seed.sql`.
3. Open and execute `reports.sql` to view the example operations and reports.

Alternatively, from a terminal with the MySQL client installed:

```bash
mysql -u root -p < schema.sql
mysql -u root -p < seed.sql
mysql -u root -p < reports.sql
```

The schema creates and selects the `university_management` database. **The schema script drops and recreates its project tables**, so do not run it against a database containing data you need to keep.

## Design notes

- Primary keys uniquely identify records.
- Foreign keys preserve relationships and referential integrity.
- Unique constraints prevent duplicate student emails, course codes, group codes, and duplicate course registration within the same semester.
- Check constraints validate grades, credits, fees, payment amounts, and date/time ranges.
- Indexes support common joins and lookups.
- GPA is calculated as a credit-weighted average of grade points.
- Tuition debt is calculated as the annual program fee minus completed payments.

## Notes / assumptions

- Currency is stored as `KZT` by default.
- The sample records are fictional and intended only for demonstration.
- The reports use semester ID `1` and academic year `2025-2026` as sample parameters. Change these filters to analyze another semester or year.
- `student_groups` is used instead of the table name `groups` to avoid confusion with the SQL `GROUP BY` keyword while preserving the groups entity required by the case.
- Teacher workload is derived from the weekly schedule duration; it is an estimate of scheduled classroom hours, not a payroll calculation.

## Repository setup

Create a new GitHub repository and upload all files from this folder, keeping the filenames and folder structure. Suggested repository name: `university-management-system`.
