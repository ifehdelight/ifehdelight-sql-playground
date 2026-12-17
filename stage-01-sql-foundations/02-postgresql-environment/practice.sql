-- ============================================================
-- LESSON 02: POSTGRESQL ENVIRONMENT AND SETUP
-- Repository: ifehdelight-sql-playground
-- Purpose: Practise PostgreSQL connection and inspection.
-- ============================================================

-- IMPORTANT:
-- This file contains SQL statements and psql meta-commands.
-- Lines beginning with \ are psql commands.
-- Run this file using psql, not as a raw SQL script processor.

---

-- 1. Inspect the PostgreSQL environment

---

-- PostgreSQL version
SELECT version();

-- Current database
SELECT current_database();

-- Current PostgreSQL user
SELECT current_user;

-- Current schema
SELECT current_schema();

-- Current date and time
SELECT CURRENT_TIMESTAMP;

---

-- 2. Inspect the current connection

---

-- psql meta-command: display connection information
\conninfo

---

-- 3. List databases

---

-- psql meta-command
\l

---

-- 4. List PostgreSQL roles

---

-- psql meta-command
\du

---

-- 5. Connect to the learning database

---

-- psql meta-command
\c ai_ml_playground

---

-- 6. Inspect existing tables

---

-- List tables in the current schema
\dt

-- Describe the students table if it exists
-- Uncomment the next line if the table has already been created.
-- \d students

---

-- 7. Inspect the server version and configuration

---

SHOW server_version;

SHOW port;

SHOW data_directory;

---

-- END OF LESSON 02
-- ============================================================
