# EduTrack v2 — Analysis Report

Run the sections of [queries2.sql](./queries2.sql) in order, one at a time,
and enter the Supabase results below. This report covers the JOIN queries
for the normalized EduTrack v2 tables.

## Q1 — Enrollment Details

- Query: Q1 in [queries2.sql](./queries2.sql).
- Supabase result (student name, course title, and completion percentage):

  | student_name | course_title | completion_percentage |
  |---|---|---:|
  | Emily Watson | Intro to Python | 85 |
  | Emily Watson | Web Design Basics | 60 |
  | Klaus Weber | Intro to Python | 92 |
  | Klaus Weber | Data Analysis with SQL | 78 |
  | Lucia Fernandes | Web Design Basics | 5 |
  | Lucia Fernandes | Digital Marketing 101 | 3 |
  | Marco Rossi | Advanced Python | 95 |
  | Marco Rossi | Intro to Python | 88 |
  | Yuki Nakamura | Data Analysis with SQL | 45 |
  | Yuki Nakamura | UI/UX Fundamentals | 0 |
  | Pierre Dubois | UI/UX Fundamentals | 0 |
  | Priya Sharma | Digital Marketing 101 | 70 |
  | Priya Sharma | Intro to Python | 55 |
  | Pierre Dubois | Data Analysis with SQL | 20 |
  | Emily Watson | Advanced Python | 40 |
  | Lucia Fernandes | Advanced Python | 0 |

- Observations: The query returns 16 enrollment rows joined from `students`, `courses`, and `enrollments`.

## Q2 — Students Who Passed a Course

- Query: Q2 in [queries2.sql](./queries2.sql).
- Supabase result (student name, email, and passed course title):

  | student_name | student_email | course_title |
  |---|---|---|
  | Emily Watson | emily.watson@student.edutrack.com | Intro to Python |
  | Klaus Weber | klaus.weber@student.edutrack.com | Data Analysis with SQL |
  | Klaus Weber | klaus.weber@student.edutrack.com | Intro to Python |
  | Marco Rossi | marco.rossi@student.edutrack.com | Advanced Python |
  | Marco Rossi | marco.rossi@student.edutrack.com | Intro to Python |
  | Priya Sharma | priya.sharma@student.edutrack.com | Digital Marketing 101 |

- Observations: The query returns 6 passed course enrollments for 4 distinct students.

## Q3 — Average Completion by Course

- Query: Q3 in [queries2.sql](./queries2.sql).
- Supabase result (course title and average completion, ordered from highest to lowest):

  | course_title | average_completion |
  |---|---:|
  | Intro to Python | 80 |
  | Data Analysis with SQL | 47.66666666666667 |
  | Advanced Python | 45 |
  | Digital Marketing 101 | 36.50 |
  | Web Design Basics | 32.50 |
  | UI/UX Fundamentals | 0 |

- Observations: Intro to Python has the highest average completion (80), while UI/UX Fundamentals has the lowest (0).

## Q4 — Students Without Enrollments

- Query: Q4 in [queries2.sql](./queries2.sql).
- Supabase result (registered students with no enrollments):

  | id | name | email | signup_date |
  |---:|---|---|---|
  | 8 | Giulia Romano | giulia.romano@student.edutrack.com | 2024-05-07 |

- Observations: Giulia Romano is the only registered student with no enrollment.

## Q5 — Courses Without Enrollments

- Query: Q5 in [queries2.sql](./queries2.sql).
- Supabase result (catalog courses with no enrollments):

  | id | title | category | instructor_name | monthly_fee |
  |---:|---|---|---|---:|
  | 7 | Email Campaigns | Marketing | Lucia Prades | 19.99 |

- Observations: Email Campaigns is the only course in the catalog with no enrollment.

## Q6 — Students Enrolled in Multiple Courses

- Query: Q6 in [queries2.sql](./queries2.sql).
- Supabase result (student name, email, and course count):

  | student_name | student_email | course_count |
  |---|---|---:|
  | Emily Watson | emily.watson@student.edutrack.com | 3 |
  | Lucia Fernandes | lucia.fernandes@student.edutrack.com | 3 |
  | Klaus Weber | klaus.weber@student.edutrack.com | 2 |
  | Marco Rossi | marco.rossi@student.edutrack.com | 2 |
  | Pierre Dubois | pierre.dubois@student.edutrack.com | 2 |
  | Priya Sharma | priya.sharma@student.edutrack.com | 2 |
  | Yuki Nakamura | yuki.nakamura@student.edutrack.com | 2 |

- Observations: 7 students are enrolled in more than one course. Emily Watson and Lucia Fernandes have the highest course count (3).

## Q7 — Total Revenue by Category

- Query: Q7 in [queries2.sql](./queries2.sql).
- Supabase result (category and total revenue, ordered from highest to lowest):

  | category | total_revenue |
  |---|---:|
  | Programming | 409.93 |
  | Data | 179.97 |
  | Design | 169.96 |
  | Marketing | 59.98 |

- Observations: Programming generates the highest revenue (409.93), followed by Data (179.97), Design (169.96), and Marketing (59.98).

## Q8 — Students Enrolled per Instructor

- Query: Q8 in [queries2.sql](./queries2.sql).
- Supabase result (instructor name and distinct enrolled student count):

  | instructor_name | enrolled_student_count |
  |---|---:|
  | Marta López | 6 |
  | Carlos Vega | 3 |
  | Lucia Prades | 2 |
  | Pending assignment | 2 |

- Observations: Marta López has the highest number of distinct enrolled students (6), followed by Carlos Vega (3), Lucia Prades (2), and Pending assignment (2).

## Q9 — Orphaned Student IDs

- Query: Q9 in [queries2.sql](./queries2.sql).
- Supabase result (enrollments with no matching student):

  No rows returned.

- Observations: Data integrity check passed; no enrollments reference a missing student.

## Q10 — Orphaned Course IDs

- Query: Q10 in [queries2.sql](./queries2.sql).
- Supabase result (enrollments with no matching course):

  No rows returned.

- Observations: Data integrity check passed; no enrollments reference a missing course.