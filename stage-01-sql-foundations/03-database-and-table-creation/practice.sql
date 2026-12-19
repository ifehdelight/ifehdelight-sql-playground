-- ============================================================
-- LESSON 03: CREATING DATABASES AND TABLES
-- Repository: ifehdelight-sql-playground
-- ============================================================

-- IMPORTANT:
-- This file is designed to run inside ai_ml_playground.
-- It creates a separate practice schema to avoid interfering
-- with tables from previous lessons.

---

-- 1. Inspect the current database

---

SELECT current_database();

SELECT current_user;

SELECT current_schema();

---

-- 2. Create a practice schema

---

CREATE SCHEMA IF NOT EXISTS lesson03_practice;

---

-- 3. Create the students table

---

CREATE TABLE IF NOT EXISTS lesson03_practice.students (
id INTEGER,
name VARCHAR(100),
department VARCHAR(100),
age INTEGER
);

---

-- 4. Create the courses table

---

CREATE TABLE IF NOT EXISTS lesson03_practice.courses (
id INTEGER,
course_code VARCHAR(20),
course_title VARCHAR(150),
credit_units INTEGER
);

---

-- 5. Create the lecturers table

---

CREATE TABLE IF NOT EXISTS lesson03_practice.lecturers (
id INTEGER,
name VARCHAR(100),
department VARCHAR(100)
);

---

-- 6. Inspect the created tables

---

-- psql meta-commands:
\dt lesson03_practice.*

\d lesson03_practice.students

\d lesson03_practice.courses

\d lesson03_practice.lecturers

---

-- 7. Inspect table columns using information_schema

---

SELECT
table_name,
column_name,
data_type,
character_maximum_length
FROM information_schema.columns
WHERE table_schema = 'lesson03_practice'
ORDER BY table_name, ordinal_position;

---

-- 8. Check the number of tables created

---

SELECT COUNT(*) AS total_tables
FROM information_schema.tables
WHERE table_schema = 'lesson03_practice'
AND table_type = 'BASE TABLE';

---

-- END OF LESSON 03
-- ============================================================
