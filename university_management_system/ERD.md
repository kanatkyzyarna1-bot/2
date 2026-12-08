# Entity Relationship Overview

```mermaid
erDiagram
    FACULTIES ||--o{ DEPARTMENTS : contains
    DEPARTMENTS ||--o{ PROGRAMS : offers
    PROGRAMS ||--o{ STUDENT_GROUPS : organizes
    TEACHERS ||--o{ STUDENT_GROUPS : curates
    DEPARTMENTS ||--o{ TEACHERS : employs
    DEPARTMENTS ||--o{ COURSES : owns
    STUDENT_GROUPS ||--o{ STUDENTS : contains
    STUDENTS ||--o{ ENROLLMENTS : registers
    COURSES ||--o{ ENROLLMENTS : includes
    SEMESTERS ||--o{ ENROLLMENTS : schedules
    ENROLLMENTS ||--o| GRADES : receives
    STUDENTS ||--o{ ACADEMIC_STATUSES : has
    SEMESTERS ||--o{ ACADEMIC_STATUSES : records
    COURSES ||--o{ SCHEDULES : scheduled_as
    TEACHERS ||--o{ SCHEDULES : teaches
    STUDENT_GROUPS ||--o{ SCHEDULES : attends
    SEMESTERS ||--o{ SCHEDULES : contains
    CLASSROOMS ||--o{ SCHEDULES : hosts
    ENROLLMENTS ||--o{ ATTENDANCE : records
    SCHEDULES ||--o{ ATTENDANCE : tracks
    PROGRAMS ||--o{ TUITION_FEES : charged
    STUDENTS ||--o{ PAYMENTS : makes
    TUITION_FEES ||--o{ PAYMENTS : paid_against
```

## Key relationship rules

- A faculty has many departments; each department belongs to one faculty.
- A department offers programs and courses and employs teachers.
- A program contains student groups and has tuition-fee records by academic year.
- A student belongs to one group (or can temporarily have no group).
- Enrollments connect students, courses, and semesters.
- Each enrollment can have one final grade and multiple attendance records.
- A schedule connects a course, teacher, group, semester, and classroom.
- Payments are linked to a student and the applicable tuition-fee record.
