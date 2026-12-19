Lesson 03: Creating Databases and Tables

1. Introduction

A database needs a structure before it can store organised information.

In PostgreSQL, you create databases to organise data and tables to organise records within those databases.

For example, a university management system might have:

- A database named "university".
- A table named "students".
- A table named "courses".
- A table named "lecturers".
- A table named "departments".

Each table represents a particular type of information.

In this lesson, you will learn how to create, inspect, and organise databases and tables using SQL and PostgreSQL.

By the end, you should understand:

- What a PostgreSQL database is.
- How to create a database.
- How to connect to a database.
- What a schema is.
- How to create tables.
- How to define columns.
- How to inspect table structures.
- How to use "CREATE TABLE IF NOT EXISTS".
- How to delete databases and tables safely.

---

2. Understanding the Database Hierarchy

PostgreSQL organises information into several levels.

A simplified structure looks like this:

```text
PostgreSQL Server
       |
       v
PostgreSQL Cluster
       |
       v
Database
       |
       v
Schema
       |
       v
Table
       |
       v
Rows and Columns
```

Let's understand each level.

2.1 PostgreSQL Server

The server is the running PostgreSQL instance that manages database operations.

2.2 PostgreSQL Cluster

A cluster is the collection of databases managed by one PostgreSQL server instance through a shared data directory.

2.3 Database

A database is a logical container for database objects.

For example:

ai_ml_playground

Your learning database is one database inside your PostgreSQL cluster.

2.4 Schema

A schema is a namespace inside a database.

It organises database objects such as tables, views, and functions.

For example:

```text
ai_ml_playground
       |
       |---- public
       |       |
       |       |---- students
       |       |---- courses
       |
       |---- administration
               |
               |---- staff
```

The "public" schema is commonly available by default.

A table is therefore not identified only by its name. Its fully qualified name can include its schema:

public.students

2.5 Table

A table stores related information in rows and columns.

Example:

| id | name | department |
| --- | --- | --- |
| 1 | Emmanuel | Software Engineering |
| 2 | Daniel | Computer Science |

2.6 Rows and Columns

- A row represents one record.
- A column represents one attribute of the records.

For the example above, "name" is a column, while Emmanuel's complete record is a row.

---

3. Creating a Database

The SQL statement used to create a database is:

CREATE DATABASE database_name;

For example:

CREATE DATABASE university;

This creates a database named "university".

Understanding the Statement

- "CREATE" is the SQL command used to create an object.
- "DATABASE" identifies the object type.
- "university" is the name of the database.
- ";" terminates the SQL statement.

Database names should be meaningful and easy to recognise.

Examples:

CREATE DATABASE school_management;
CREATE DATABASE ecommerce;
CREATE DATABASE inventory_system;

Important PostgreSQL Detail

You normally execute "CREATE DATABASE" while connected to another database, such as "postgres".

You cannot execute it inside a transaction block.

This matters when writing automated database setup scripts.

---

4. Connecting to a Database

Creating a database does not automatically switch your current connection to it.

You need to connect separately.

Inside "psql", use:

\c university

This tells the "psql" client to connect to the "university" database.

Alternatively, connect directly from your terminal:

psql -d university

Remember:

- "CREATE DATABASE university;" is SQL.
- "\c university" is a psql meta-command.
- "psql -d university" is a terminal command.

These commands operate at different levels.

---

5. Creating a Table

Once connected to a database, you can create tables.

The general syntax is:

CREATE TABLE table_name (
    column_name data_type,
    column_name data_type
);

For example:

CREATE TABLE students (
    id INTEGER,
    name VARCHAR(100),
    department VARCHAR(100),
    age INTEGER
);

This creates a table named "students" containing four columns.

| Column | Data type | Meaning |
| --- | --- | --- |
| id | INTEGER | Student identifier |
| name | VARCHAR(100) | Student name |
| department | VARCHAR(100) | Department |
| age | INTEGER | Student age |

Understanding the Structure

The opening parenthesis begins the column definitions.

Each column definition contains:

1. A column name.
2. A data type.
3. Optional constraints.

Commas separate column definitions.

The closing parenthesis ends the table definition.

The semicolon terminates the SQL statement.

---

6. Understanding Column Definitions

A column definition tells PostgreSQL what kind of information a column is designed to store.

Consider:

CREATE TABLE courses (
    id INTEGER,
    course_code VARCHAR(20),
    course_title VARCHAR(150),
    credit_units INTEGER
);

Each column has a purpose.

- "id": Stores an integer identifier.
- "course_code": Stores a short course code.
- "course_title": Stores a course title.
- "credit_units": Stores an integer representing credit units.

A good database design uses meaningful column names and appropriate data types.

Avoid vague names such as:

thing
value
data
info

Prefer names that describe the actual information:

student_name
course_code
registration_date
credit_units

---

7. Creating Tables in the Public Schema

PostgreSQL commonly provides a schema named "public".

When you execute:

CREATE TABLE students (
    id INTEGER,
    name VARCHAR(100)
);

PostgreSQL creates the table in the schema selected through the current search path.

If "public" is the applicable schema, its fully qualified name is:

public.students

You can explicitly specify the schema:

CREATE TABLE public.students (
    id INTEGER,
    name VARCHAR(100)
);

This makes the table's location explicit.

You will study schemas and database organisation in greater depth later.

---

8. Inspecting Tables

After creating a table, you should understand how to inspect its structure.

Inside "psql", use:

\d students

This displays information about the table, including:

- Column names.
- Data types.
- Constraints.
- Indexes and other structural details.

To list tables in the current schema:

\dt

To list tables across schemas:

\dt *.*

These are psql meta-commands, not SQL statements.

You can also query PostgreSQL's information schema.

For example:

SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_name = 'students';

This retrieves column information using SQL.

The "information_schema" provides standardised views of database metadata.

---

9. Creating Tables with IF NOT EXISTS

Consider running:

CREATE TABLE students (
    id INTEGER,
    name VARCHAR(100)
);

If the table already exists, PostgreSQL returns an error.

Sometimes you want a creation script that can be executed more than once without failing simply because the table exists.

Use:

CREATE TABLE IF NOT EXISTS students (
    id INTEGER,
    name VARCHAR(100)
);

PostgreSQL creates the table only if a table with that name does not already exist in the applicable schema.

Important Limitation

"IF NOT EXISTS" does not verify that an existing table has the correct structure.

For example, if an existing "students" table has incorrect columns, running the statement above will not automatically repair it.

It only avoids the duplicate-object error.

Database migrations and schema changes require more deliberate handling, which you will study later.

---

10. Naming Conventions

Consistent naming makes databases easier to understand and maintain.

Common practices include:

Table Names

Use descriptive names:

students
courses
lecturers
departments

Column Names

Use descriptive names:

student_id
student_name
course_code
created_at

PostgreSQL Identifier Behaviour

PostgreSQL automatically folds unquoted identifiers to lowercase.

For example:

CREATE TABLE Students (
    ID INTEGER
);

PostgreSQL treats these unquoted identifiers as lowercase.

The table is effectively named:

students

Avoid unnecessary quoted mixed-case names such as:

CREATE TABLE "StudentRecords" (
    "StudentID" INTEGER
);

Quoted identifiers preserve case and must be referenced with matching quotation and spelling.

For most beginner and professional projects, lowercase snake_case naming is a practical convention.

---

11. Creating Multiple Tables

A database can contain many tables.

For example, a university database could contain:

CREATE TABLE students (
    id INTEGER,
    name VARCHAR(100)
);

CREATE TABLE courses (
    id INTEGER,
    course_code VARCHAR(20),
    course_title VARCHAR(150)
);

CREATE TABLE lecturers (
    id INTEGER,
    name VARCHAR(100)
);

These tables currently exist independently.

Later, you will learn how to connect tables using primary keys and foreign keys.

That is how relational databases represent relationships between different types of information.

---

12. Deleting Tables and Databases

Creating database objects is only part of database management. You must also understand how to remove them.

12.1 Dropping a Table

The command is:

DROP TABLE students;

This removes the table and its data.

If you want to avoid an error when the table does not exist:

DROP TABLE IF EXISTS students;

12.2 Dropping a Database

The command is:

DROP DATABASE university;

This removes the database and its contents.

Warning: Dropping a database is destructive.

You cannot normally drop the database to which you are currently connected.

Connect to another database first, then execute the command.

For example, while connected to "postgres":

DROP DATABASE university;

12.3 Why You Must Be Careful

These commands are different from ordinary data retrieval.

A "SELECT" statement reads data.

A "DROP TABLE" statement removes a database object and its contents.

Always check the database and object name before executing destructive commands.

For learning, use dedicated practice databases and tables rather than important real data.

---

13. Database Creation vs Table Creation

These commands are related but perform different operations.

| Operation | SQL statement | Purpose |
| --- | --- | --- |
| Create database | "CREATE DATABASE" | Creates a database |
| Create table | "CREATE TABLE" | Creates a table |
| Remove database | "DROP DATABASE" | Removes a database |
| Remove table | "DROP TABLE" | Removes a table |

The order matters.

You must connect to an existing database before creating a table inside it.

You cannot create a table directly inside a database that has not yet been created.

---

14. Practical Engineering Scenario

Imagine you are building a simple student management system.

You need a database to hold the application's information.

First, create the database:

CREATE DATABASE student_management;

Connect to it:

\c student_management

Create a students table:

CREATE TABLE students (
    id INTEGER,
    name VARCHAR(100),
    department VARCHAR(100),
    age INTEGER
);

Create a courses table:

CREATE TABLE courses (
    id INTEGER,
    course_code VARCHAR(20),
    course_title VARCHAR(150)
);

Inspect the tables:

\dt

Inspect the student table:

\d students

You now have a database containing two tables.

You have not yet added any records.

That will be the focus of a later lesson.

---

15. Common Mistakes

Mistake 1: Creating a table without connecting to a database

A table must belong to a database.

Connect to the intended database first.

Mistake 2: Forgetting commas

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

Mistake 3: Forgetting the semicolon

SQL statements should normally end with a semicolon when entered into "psql".

Mistake 4: Confusing a schema with a database

A schema is a namespace inside a database. It is not a separate database.

Mistake 5: Assuming IF NOT EXISTS repairs a table

It does not. It only avoids an error if the named table already exists.

Mistake 6: Dropping the wrong database

Always verify your current connection and the target object before destructive operations.

---

16. Lesson Summary

You have learned how PostgreSQL organises databases, schemas, tables, rows, and columns.

You now understand how to:

- Create a database.
- Connect to a database.
- Create tables.
- Define columns and data types.
- Inspect table structures.
- Use "IF NOT EXISTS".
- Remove tables and databases.

The next lesson will focus on SQL data types, where you will study how PostgreSQL represents different kinds of information.

---

17. Completion Checklist

- [ ] I understand the hierarchy of PostgreSQL objects.
- [ ] I understand what a schema is.
- [ ] I can create a database.
- [ ] I can connect to a database.
- [ ] I can create a table.
- [ ] I can define columns and their data types.
- [ ] I can inspect a table using "\d".
- [ ] I can list tables using "\dt".
- [ ] I understand "IF NOT EXISTS".
- [ ] I understand the risks of "DROP TABLE" and "DROP DATABASE".

Next lesson: SQL Data Types.
