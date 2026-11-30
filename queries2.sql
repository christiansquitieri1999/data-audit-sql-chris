-- Q1: list each enrollment with student name, course title, and completion percentage.
SELECT s.name AS student_name,
       c.title AS course_title,
       e.completion_percentage
FROM enrollments AS e
INNER JOIN students AS s ON s.id = e.student_id
INNER JOIN courses AS c ON c.id = e.course_id;

-- Q2: show students who passed at least one course and the title of each course passed.
SELECT DISTINCT s.name AS student_name,
       s.email AS student_email,
       c.title AS course_title
FROM enrollments AS e
INNER JOIN students AS s ON s.id = e.student_id
INNER JOIN courses AS c ON c.id = e.course_id
WHERE e.passed = TRUE
ORDER BY s.name, c.title;

-- Q3: calculate each course's average completion percentage, from highest to lowest.
SELECT c.title AS course_title,
       AVG(e.completion_percentage) AS average_completion
FROM courses AS c
INNER JOIN enrollments AS e ON e.course_id = c.id
GROUP BY c.id, c.title
ORDER BY average_completion DESC;

-- Q4: list students who are registered on the platform but have no enrollments.
SELECT s.id,
       s.name,
       s.email,
       s.signup_date
FROM students AS s
LEFT JOIN enrollments AS e ON e.student_id = s.id
WHERE e.id IS NULL;

-- Q5: list courses that exist in the catalog but have no enrollments.
SELECT c.id,
       c.title,
       c.category,
       c.instructor_name,
       c.monthly_fee
FROM courses AS c
LEFT JOIN enrollments AS e ON e.course_id = c.id
WHERE e.id IS NULL;

-- Q6: count how many courses each student is enrolled in; show only students enrolled in more than one course.
SELECT s.name AS student_name,
       s.email AS student_email,
       COUNT(*) AS course_count
FROM students AS s
INNER JOIN enrollments AS e ON e.student_id = s.id
INNER JOIN courses AS c ON c.id = e.course_id
GROUP BY s.id, s.name, s.email
HAVING COUNT(*) > 1
ORDER BY course_count DESC, s.name;

-- Q7: calculate total revenue by category using the course price from courses, not historical payments.
SELECT c.category,
       SUM(c.monthly_fee) AS total_revenue
FROM enrollments AS e
INNER JOIN courses AS c ON c.id = e.course_id
GROUP BY c.category
ORDER BY total_revenue DESC;

-- Q8: show each instructor alongside the number of distinct students currently enrolled in their courses.
SELECT c.instructor_name,
      COUNT(DISTINCT e.student_id) AS enrolled_student_count
FROM courses AS c
LEFT JOIN enrollments AS e ON e.course_id = c.id
WHERE c.instructor_name IS NOT NULL
GROUP BY c.instructor_name
ORDER BY enrolled_student_count DESC, c.instructor_name;

-- Q9: check for orphaned enrollments whose student_id does not match an existing student.
SELECT e.*
FROM enrollments AS e
LEFT JOIN students AS s ON s.id = e.student_id
WHERE s.id IS NULL;

-- Q10: check for orphaned enrollments whose course_id does not match an existing course.
SELECT e.*
FROM enrollments AS e
LEFT JOIN courses AS c ON c.id = e.course_id
WHERE c.id IS NULL;