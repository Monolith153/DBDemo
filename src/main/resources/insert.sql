PRAGMA foreign_keys = ON;

-- Delete students first because students depends on courses.
DELETE FROM students;
DELETE FROM courses;

-- TODO 1:
-- Insert 3 courses.
-- Remember:
-- course_id is a number.
-- course_name must be present.
-- credits must be greater than 0.
INSERT INTO courses (course_id, course_name, credits)
VALUES
    (101, 'Database Systems', 4),
    (102, 'Java Programming', 5),
    (103, 'Web Development', 3);

-- TODO 2:
-- Insert 5 students.
-- Remember:
-- id is a number.
-- name must be present.
-- email must be unique.
-- age must be 18 or older.
-- course_id must exist in the courses table.
INSERT INTO students (id, name, email, age, course_id)
VALUES
    (1, 'Anna Smith', 'anna@example.com', 20, 101),
    (2, 'Mark Brown', 'mark@example.com', 22, 102),
    (3, 'Sara Wilson', 'sara@example.com', 19, 101),
    (4, 'John Davis', 'john@example.com', 21, 103),
    (5, 'Mia Taylor', 'mia@example.com', 18, 102);

-- TODO 3:
-- Uncomment this to test a foreign key error.
-- This should fail because course_id 999 does not exist.
-- INSERT INTO students (id, name, email, age, course_id)
-- VALUES (6, 'Invalid Course Student', 'invalid@example.com', 20, 999);