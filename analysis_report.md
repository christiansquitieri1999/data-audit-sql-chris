# EduTrack — Analysis Report

Run the sections of [queries.sql](./queries.sql) in order, one at a time,
and enter the Supabase results below. Q1–Q5 describe the data before
corrections Q6–Q8. Before Q7 and Q8, verify the result of the corresponding
SELECT; then run UPDATE or DELETE separately. Do not repeat Q6 after a
successful insert because it uses fixed ID 18.

## Q1 — Enrollments in Intro to Python

- Query: Q1 in [queries.sql](./queries.sql).
- Supabase result (name, email, and completion percentage):

  | student_name | student_email | completion_percentage |
  |---|---|---:|
  | Emily Watson | emily.watson@student.edutrack.com | 85 |
  | Klaus Weber | klaus.weber@student.edutrack.com | 92 |
  | Marco Rossi | marco.rossi@student.edutrack.com | 88 |
  | James Miller | james.miller@test.com | 30 |
  | Priya Sharma | priya.sharma@student.edutrack.com | 55 |

- Observations: The query returns 5 enrollments in the Intro to Python course. James Miller uses a test email address (`@test.com`) and will be removed by correction Q8.

## Q2 — Potential Dropouts

- Query: Q2 in [queries.sql](./queries.sql).
- Supabase result (completion below 10%):

  | id | student_name | course_title | completion_percentage | passed | instructor |
  |---:|---|---|---:|---|---|
  | 5 | Lucia Fernandes | Web Design Basics | 5 | false | Carlos Vega |
  | 6 | Lucia Fernandes | Digital Marketing 101 | 3 | false | Lucia Prades |
  | 10 | Yuki Nakamura | UI/UX Fundamentals | 0 | false | NULL |
  | 11 | Pierre Dubois | UI/UX Fundamentals | 0 | false | NULL |

- Observations: The query identifies 4 potential dropouts. Two enrollments also have an `instructor` field set to NULL and will be affected by correction Q7.

## Q3 — Missing Instructors

- Query: Q3 in [queries.sql](./queries.sql).
- Supabase result (enrollments with NULL instructor):

  | id | student_name | course_title | instructor |
  |---:|---|---|---|
  | 10 | Yuki Nakamura | UI/UX Fundamentals | NULL |
  | 11 | Pierre Dubois | UI/UX Fundamentals | NULL |

- Observations: The query identifies 2 enrollments without an assigned instructor. Both belong to the UI/UX Fundamentals course.

## Q4 — Highest Completion Among Unsuccessful Enrollments

- Query: Q4 in [queries.sql](./queries.sql).
- Supabase result (top five unsuccessful enrollments):

  | student_name | student_email | course_title | completion_percentage |
  |---|---|---|---:|
  | Emily Watson | emily.watson@student.edutrack.com | Web Design Basics | 60 |
  | Priya Sharma | priya.sharma@student.edutrack.com | Intro to Python | 55 |
  | Yuki Nakamura | yuki.nakamura@student.edutrack.com | Data Analysis with SQL | 45 |
  | Emily Watson | emily.watson@student.edutrack.com | Advanced Python | 40 |
  | James Miller | james.miller@test.com | Intro to Python | 30 |

- Observations: Among the five enrollments with the highest completion but `passed = false`, James Miller is a test account that will be removed by Q8.

## Q5 — Enrollments from July 1, 2024

- Query: Q5 in [queries.sql](./queries.sql).
- Supabase result (ordered from most recent):

  | id | student_name | course_title | enrollment_date |
  |---:|---|---|---|
  | 17 | Emily Watson | Advanced Python | 2025-03-05 |
  | 16 | Pierre Dubois | Data Analysis with SQL | 2025-02-20 |
  | 15 | Priya Sharma | Intro to Python | 2025-01-10 |
  | 12 | Priya Sharma | Digital Marketing 101 | 2024-12-01 |
  | 11 | Pierre Dubois | UI/UX Fundamentals | 2024-11-05 |
  | 10 | Yuki Nakamura | UI/UX Fundamentals | 2024-10-11 |
  | 9 | Yuki Nakamura | Data Analysis with SQL | 2024-09-03 |
  | 8 | Marco Rossi | Intro to Python | 2024-08-09 |
  | 6 | Lucia Fernandes | Digital Marketing 101 | 2024-07-01 |

- Observations: The query returns 9 enrollments from July 1, 2024 onward. Results are ordered from newest to oldest.

## Q6 — Insert the Missing Enrollment

- Query: Q6 in [queries.sql](./queries.sql).
- Row inserted and returned by Supabase:

  | id | student_name | student_email | course_title | enrollment_date | completion_percentage | passed | monthly_fee_paid | instructor |
  |---:|---|---|---|---|---:|---|---:|---|
  | 18 | Lucia Fernandes | lucia.fernandes@student.edutrack.com | Advanced Python | 2025-04-01 | 0 | false | 69.99 | Carlos Vega |

- Observations: The missing record was inserted successfully with ID 18.

## Q7 — Assign the Pending Instructor

- Query: Q7 in [queries.sql](./queries.sql).
- Rows identified by the SELECT:

  | id | student_name | course_title | instructor |
  |---:|---|---|---|
  | 10 | Yuki Nakamura | UI/UX Fundamentals | NULL |
  | 11 | Pierre Dubois | UI/UX Fundamentals | NULL |

- Rows updated and returned by Supabase:

  | id | student_name | course_title | instructor |
  |---:|---|---|---|
  | 10 | Yuki Nakamura | UI/UX Fundamentals | Pending assignment |
  | 11 | Pierre Dubois | UI/UX Fundamentals | Pending assignment |
- Observations: There were previously 2 rows with `instructor = NULL`; both must be updated to `Pending assignment`.

## Q8 — Remove Test Enrollments

- Query: Q8 in [queries.sql](./queries.sql).
- Rows identified by the SELECT:

  | id | student_name | student_email | course_title |
  |---:|---|---|---|
  | 13 | James Miller | james.miller@test.com | Intro to Python |
  | 14 | Alex Chen | alex.chen@test.com | Web Design Basics |

- Rows deleted and returned by Supabase:

  | id | student_name | student_email | course_title |
  |---:|---|---|---|
  | 13 | James Miller | james.miller@test.com | Intro to Python |
  | 14 | Alex Chen | alex.chen@test.com | Web Design Basics |

- Observations: The verification identified 2 enrollments with `@test.com` email addresses; both were deleted with the `DELETE` statement.

## Q9 — Number of Enrollments by Category

- Query: Q9 in [queries.sql](./queries.sql).
- Supabase result (count by category):

  | category | enrollment_count |
  |---|---:|
  | Data | 3 |
  | Design | 4 |
  | Marketing | 2 |
  | Programming | 7 |

- Observations: The Programming category has the highest number of enrollments (7), followed by Design (4), Data (3), and Marketing (2). These counts are obtained after corrections Q6–Q8.

## Q10 — Average Completion per Course

- Query: Q10 in [queries.sql](./queries.sql).
- Supabase result (average ordered from lowest to highest):

  | course_title | average_completion |
  |---|---:|
  | UI/UX Fundamentals | 0 |
  | Web Design Basics | 32.50 |
  | Digital Marketing 101 | 36.50 |
  | Advanced Python | 45 |
  | Data Analysis with SQL | 47.66666666666667 |
  | Intro to Python | 80 |

- Observations: The Intro to Python course has the highest average completion (80), while UI/UX Fundamentals has the lowest average (0).

## Q11 — Courses with More Than 3 Enrollments

- Query: Q11 in [queries.sql](./queries.sql).
- Supabase result (courses with more than 3 enrollments only):

  | course_title | enrollment_count |
  |---|---:|
  | Intro to Python | 4 |

- Observations: Only Intro to Python exceeds the threshold of 3 enrollments, with 4 enrollments in total.

## Q12 — Total Revenue by Category

- Query: Q12 in [queries.sql](./queries.sql).
- Supabase result (sum ordered from highest to lowest revenue):

  | category | total_revenue |
  |---|---:|
  | Programming | 409.93 |
  | Data | 179.97 |
  | Design | 169.96 |
  | Marketing | 59.98 |

- Observations: Programming generates the highest revenue (409.93), followed by Data (179.97), Design (169.96), and Marketing (59.98).