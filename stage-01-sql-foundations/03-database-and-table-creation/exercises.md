Lesson 03 Exercises: Creating Databases and Tables

These exercises test your understanding of database organisation, schemas, and table creation.

Attempt them before consulting the solutions.

---

Exercise 1: Database Hierarchy

Explain the purpose of each component:

1. PostgreSQL server
2. PostgreSQL cluster
3. Database
4. Schema
5. Table
6. Row
7. Column

Then explain how these components relate to one another.

Exercise 2: Creating Databases

Answer the following:

1. Which SQL statement creates a database?
2. Write a statement that creates a database called "library_system".
3. Why must you connect to another database before creating a database?
4. Does creating a database automatically connect you to it?
5. What is the difference between creating a database and creating a table?

Exercise 3: Creating Tables

Write a SQL statement that creates a table called "employees" with these columns:

| Column | Data type |
| --- | --- |
| id | INTEGER |
| full_name | VARCHAR(100) |
| job_title | VARCHAR(100) |
| salary | NUMERIC(10,2) |
| age | INTEGER |

Make sure your SQL syntax is correct.

Exercise 4: Understanding Schemas

1. What is a schema in PostgreSQL?
2. Is a schema the same as a database?
3. What is the purpose of the "public" schema?
4. What does "public.students" represent?
5. Why might a large application organise tables into different schemas?

Exercise 5: Inspecting Database Objects

Write the appropriate commands to:

1. List all databases.
2. Connect to "ai_ml_playground".
3. List tables in the current schema.
4. Describe a table called "employees".
5. Display the current connection information.
6. Exit "psql".

Also explain why these commands are not all SQL statements.

Exercise 6: Understanding IF NOT EXISTS

Consider:

CREATE TABLE IF NOT EXISTS students (
    id INTEGER,
    name VARCHAR(100)
);

Answer:

1. What does "IF NOT EXISTS" do?
2. What happens if the table does not exist?
3. What happens if the table already exists?
4. Does this statement automatically repair an existing table with incorrect columns?

Exercise 7: Identifying Errors

Identify the problem in each SQL statement and provide a corrected version.

A.

CREATE TABLE students (
    id INTEGER
    name VARCHAR(100)
);

B.

CREATE TABLE courses (
    course_code VARCHAR(20),
    course_title VARCHAR(150)

C.

CREATE TABLE students (
    id INTEGER,
    name VARCHAR(100)
);

The user is connected to a different database from the one where the table is expected to exist. Explain the problem.

Exercise 8: Destructive Operations

Explain the purpose and potential consequences of:

1. "DROP TABLE students;"
2. "DROP DATABASE university;"
3. "DROP TABLE IF EXISTS students;"

Why should you verify your current database and target object before running destructive statements?

Exercise 9: Practical Database Design

Imagine you are designing a simple school management database.

You need three tables:

- "students"
- "courses"
- "lecturers"

Propose suitable columns and data types for each table.

At this stage, focus on naming and data types. You will learn relationships and constraints in later stages.

---

Completion Criteria

You should be able to:

- Explain PostgreSQL's database hierarchy.
- Create databases and tables.
- Define appropriate columns.
- Understand schemas.
- Inspect database objects.
- Explain "IF NOT EXISTS".
- Identify common table creation errors.
- Understand the consequences of dropping database objects.
