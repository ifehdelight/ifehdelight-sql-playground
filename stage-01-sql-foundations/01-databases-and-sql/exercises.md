Lesson 01 — Exercises

These exercises test conceptual understanding of databases, relational models, SQL, and PostgreSQL.

Attempt the exercises before consulting the solutions.

Exercise 1 — Database Fundamentals

Explain the following terms in your own words:

1. Data.
2. Information.
3. Database.
4. Database Management System.
5. Relational Database Management System.

Exercise 2 — Understanding the Differences

Explain the difference between:

1. A database and a DBMS.
2. A DBMS and an RDBMS.
3. SQL and PostgreSQL.
4. JSON and PostgreSQL.
5. A database table and a database schema.

Exercise 3 — Relational Database Structure

Consider this table:

| id | name | department | age |
| --- | --- | --- | --- |
| 1 | Emmanuel | Software Engineering | 18 |
| 2 | Daniel | Computer Science | 20 |
| 3 | Sarah | Software Engineering | 19 |
| 4 | Michael | Cyber Security | 21 |

Answer:

1. How many rows are present?
2. How many columns are present?
3. Identify all column names.
4. Identify one complete record.
5. What does the "department" column represent?
6. What is the value of Sarah's "age"?

Exercise 4 — SQL Command Classification

Classify each command under DDL, DML, DQL, DCL, or TCL.

1. CREATE
2. SELECT
3. INSERT
4. UPDATE
5. DELETE
6. ALTER
7. DROP
8. GRANT
9. REVOKE
10. COMMIT
11. ROLLBACK

Remember that DQL is a common educational classification; some materials classify SELECT under DML.

Exercise 5 — Database Design Thinking

You are designing a university management database.

Identify at least five entities that should have their own tables.

For each entity, explain what information it should store.

Then explain why placing all university information into one enormous table could create problems.

Exercise 6 — Practical PostgreSQL

Using your PostgreSQL environment:

1. Connect to "ai_ml_playground".
2. Display the PostgreSQL version.
3. Display the current database name.
4. Display the current database user.
5. Create the demonstration table using "practice.sql".
6. Retrieve its records.
7. Inspect its structure.

Record any errors and explain how you resolved them.

Completion Standard

You should be able to explain the concepts, classify SQL commands, reason about basic database design, and execute the demonstration script successfully.
