-- ERROR 1:
-- Duplicate primary key.
-- Student with id 1 already exists.
INSERT INTO students (id, name, email, age, major)
VALUES (1, 'Duplicate ID Student', 'duplicateid@example.com', 20, 'Art');

-- ERROR 2:
-- Duplicate email.
-- anna@example.com already exists.
INSERT INTO students (id, name, email, age, major)
VALUES (10, 'Duplicate Email Student', 'anna@example.com', 20, 'Art');

-- ERROR 3:
-- NOT NULL constraint.
-- name cannot be NULL.
INSERT INTO students (id, name, email, age, major)
VALUES (11, NULL, 'noname@example.com', 20, 'Music');

-- ERROR 4:
-- CHECK constraint.
-- age must be 16 or older.
INSERT INTO students (id, name, email, age, major)
VALUES (12, 'Too Young Student', 'young@example.com', 12, 'Math');

-- ERROR 5:
-- Table does not exist.
SELECT * FROM teachers;

-- ERROR 6:
-- Column does not exist.
SELECT phone_number FROM students;