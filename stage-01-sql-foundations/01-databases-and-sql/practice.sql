-- =====================================================
-- STAGE 01: SQL FOUNDATIONS
-- LESSON 01: UNDERSTANDING DATABASES AND SQL
-- PRACTICAL NOTES
-- =====================================================

-- 1. Check the PostgreSQL version
SELECT version();

-- 2. Display the current database
SELECT current_database();

-- 3. Display the current database user
SELECT current_user;

-- 4. Display the current schema
SELECT current_schema();

-- 5. Create a sample table
CREATE TABLE IF NOT EXISTS lesson01_demo_students (
id INTEGER,
name VARCHAR(100),
department VARCHAR(100),
age INTEGER
);

-- 6. Insert sample records
INSERT INTO lesson01_demo_students
(id, name, department, age)
VALUES
(1, 'Emmanuel', 'Software Engineering', 18),
(2, 'Daniel', 'Computer Science', 20),
(3, 'Sarah', 'Software Engineering', 19);

-- 7. Retrieve all records
SELECT *
FROM lesson01_demo_students;

-- 8. Retrieve selected columns
SELECT name, department
FROM lesson01_demo_students;

-- 9. Inspect the table structure
-- Run this separately inside the psql terminal:
-- \d lesson01_demo_students

-- =====================================================
-- END OF LESSON 01 PRACTICE
-- =====================================================
