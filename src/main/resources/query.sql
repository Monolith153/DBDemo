PRAGMA foreign_keys = ON;

-- TODO 1:
-- Select all courses.
SELECT * FROM courses;

-- TODO 2:
-- Select all students.
SELECT * FROM students;

-- TODO 3:
-- Select students older than 20.
SELECT *
FROM students
WHERE age > 20;

-- TODO 4:
-- Show student names together with course names.
SELECT
    students.name AS student_name,
    students.email,
    students.age,
    courses.course_name
FROM students
         JOIN courses ON students.course_id = courses.course_id;

-- TODO 5:
-- Count how many students are in each course.
SELECT
    courses.course_name,
    COUNT(students.id) AS number_of_students
FROM courses
         LEFT JOIN students ON students.course_id = courses.course_id
GROUP BY courses.course_id, courses.course_name;

-- TODO 6:
-- Update the first students age.
UPDATE students
SET age = 21
WHERE id = 1;

-- Check the update.
SELECT * FROM students
WHERE id = 1;

-- TODO 7:
-- Move second student to a different course.
UPDATE students
SET course_id = 101
WHERE id = 2;

-- Check the update using JOIN.
SELECT
    students.name AS student_name,
    courses.course_name
FROM students
         JOIN courses ON students.course_id = courses.course_id
WHERE students.id = 2;

-- TODO 8:
-- Delete one student.
DELETE FROM students
WHERE id = 5;

-- TODO 9:
-- Check the final result.
SELECT
    students.id,
    students.name,
    students.email,
    students.age,
    courses.course_name
FROM students
         JOIN courses ON students.course_id = courses.course_id
ORDER BY students.id;