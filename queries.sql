-- EduTrack: run the queries in order, one section at a time.
-- Q1-Q5 read the data before corrections Q6-Q8.
-- For Q7 and Q8, run the SELECT first and verify the affected rows.
-- Q6 inserts a fixed ID: do not run it again after a successful insert.

-- Q1: enrollments in the Intro to Python course.
SELECT student_name, student_email, completion_percentage
FROM enrollments
WHERE course_title = 'Intro to Python';

-- Q2: enrollments with completion below 10%.
SELECT *
FROM enrollments
WHERE completion_percentage < 10;

-- Q3: enrollments with no assigned instructor.
SELECT *
FROM enrollments
WHERE instructor IS NULL;

-- Q4: the five unsuccessful enrollments with the highest completion.
SELECT student_name, student_email, course_title, completion_percentage
FROM enrollments
WHERE passed = FALSE
ORDER BY completion_percentage DESC, id
LIMIT 5;

-- Q5: enrollments from July 1, 2024, starting with the most recent.
SELECT *
FROM enrollments
WHERE enrollment_date >= '2024-07-01'
ORDER BY enrollment_date DESC, id;

-- Q6: insert the missing enrollment identified in edutrack.sql.
INSERT INTO enrollments (
    id, student_id, student_name, student_email, course_id, course_title,
    category, enrollment_date, completion_percentage, passed, monthly_fee_paid,
    instructor
)
VALUES (
    18, 3, 'Lucia Fernandes', 'lucia.fernandes@student.edutrack.com',
    5, 'Advanced Python', 'Programming', '2025-04-01', 0, FALSE, 69.99,
    'Carlos Vega'
)
RETURNING *;

-- Q7: verify the rows before assigning the pending instructor.
SELECT *
FROM enrollments
WHERE instructor IS NULL;

UPDATE enrollments
SET instructor = 'Pending assignment'
WHERE instructor IS NULL
RETURNING *;

-- Q8: verify the test account rows before deleting them.
SELECT *
FROM enrollments
WHERE student_email ILIKE '%@test.com';

DELETE FROM enrollments
WHERE student_email ILIKE '%@test.com'
RETURNING *;

-- Q9: number of enrollments grouped by category.
SELECT category, COUNT(*) AS enrollment_count
FROM enrollments
GROUP BY category
ORDER BY category;

-- Q10: average completion per course, from lowest to highest.
SELECT course_title, AVG(completion_percentage) AS average_completion
FROM enrollments
GROUP BY course_title
ORDER BY average_completion ASC;

-- Q11: courses with more than 3 enrollments.
SELECT course_title, COUNT(*) AS enrollment_count
FROM enrollments
GROUP BY course_title
HAVING COUNT(*) > 3
ORDER BY enrollment_count DESC;

-- Q12: total enrollment revenue grouped by category.
SELECT category, SUM(monthly_fee_paid) AS total_revenue
FROM enrollments
GROUP BY category
ORDER BY total_revenue DESC;