Lesson 03: Exercise Solutions

Exercise 1: Database Hierarchy

1. PostgreSQL server: The running database management process responsible for managing databases and processing requests.
2. PostgreSQL cluster: A collection of databases managed by one PostgreSQL server instance through a shared data directory.
3. Database: A logical container for database objects.
4. Schema: A namespace inside a database used to organise database objects.
5. Table: A structure that stores related information in rows and columns.
6. Row: One complete record in a table.
7. Column: An attribute describing the information stored in a table.

Relationship:

A PostgreSQL server manages a cluster. The cluster contains databases. Each database contains schemas, and schemas contain objects such as tables. Tables contain rows and columns.

Exercise 2: Creating Databases

1. The statement is "CREATE DATABASE".
2. SQL statement:

CREATE DATABASE library_system;

3. PostgreSQL requires an existing database connection to execute "CREATE DATABASE". The command cannot be executed inside a transaction block.
4. No. Creating a database does not automatically switch the current connection to it.
5. Creating a database creates a logical container. Creating a table creates a structured object inside a database.

Exercise 3: Creating Tables

CREATE TABLE employees (
    id INTEGER,
    full_name VARCHAR(100),
    job_title VARCHAR(100),
    salary NUMERIC(10,2),
    age INTEGER
);

Explanation:

- "id" stores an integer.
- "full_name" stores a name of up to 100 characters.
- "job_title" stores a job title of up to 100 characters.
- "salary" stores a numeric value with up to 10 digits in total and 2 decimal places.
- "age" stores an integer.

Exercise 4: Understanding Schemas

1. A schema is a namespace used to organise objects inside a database.
2. No. A schema exists inside a database.
3. The "public" schema is a commonly available default schema where database objects can be created.
4. "public.students" identifies a table named "students" inside the "public" schema.
5. Different schemas help organise large applications, separate areas of responsibility, and manage permissions.

Exercise 5: Inspecting Database Objects

1. List databases:

\l

2. Connect to the learning database:

\c ai_ml_playground

3. List tables:

\dt

4. Describe the employees table:

\d employees

5. Display connection information:

\conninfo

6. Exit:

\q

These are "psql" meta-commands. They are interpreted by the PostgreSQL command-line client rather than being SQL statements sent to the server.

Exercise 6: Understanding IF NOT EXISTS

1. "IF NOT EXISTS" prevents a duplicate-object error when a table with the specified name already exists in the applicable schema.
2. PostgreSQL creates the table.
3. PostgreSQL skips creating another table and issues a notice.
4. No. It does not compare or repair the existing table structure.

Exercise 7: Identifying Errors

A. Missing comma

Incorrect:

CREATE TABLE students (
    id INTEGER
    name VARCHAR(100)
);

Correct:

CREATE TABLE students (
    id INTEGER,
    name VARCHAR(100)
);

B. Missing closing parenthesis and semicolon

Correct:

CREATE TABLE courses (
    course_code VARCHAR(20),
    course_title VARCHAR(150)
);

C. Wrong database connection

PostgreSQL databases are separate logical environments. A table created in one database is not automatically available in another.

Connect to the correct database:

\c ai_ml_playground

Then inspect its tables:

\dt

Exercise 8: Destructive Operations

1. "DROP TABLE students;" removes the students table and its stored data.
2. "DROP DATABASE university;" removes the university database and its contents.
3. "DROP TABLE IF EXISTS students;" removes the table if it exists and avoids an error if it does not.

You should verify the database and object name because destructive operations can permanently remove important structures and information.

Exercise 9: Practical Database Design

One possible design is:

Students

CREATE TABLE students (
    id INTEGER,
    full_name VARCHAR(100),
    email VARCHAR(150),
    department VARCHAR(100),
    age INTEGER
);

Courses

CREATE TABLE courses (
    id INTEGER,
    course_code VARCHAR(20),
    course_title VARCHAR(150),
    credit_units INTEGER
);

Lecturers

CREATE TABLE lecturers (
    id INTEGER,
    full_name VARCHAR(100),
    email VARCHAR(150),
    department VARCHAR(100)
);

These are introductory table structures. Later, primary keys, foreign keys, "NOT NULL", "UNIQUE", and other constraints will make the design more reliable.

---

Final Review

You should now understand how PostgreSQL databases and tables are created and organised.

You should also be able to identify common syntax mistakes and understand why destructive database commands require care.
