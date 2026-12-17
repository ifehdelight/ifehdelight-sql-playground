Lesson 01 — Understanding Databases and SQL

1. Learning Objectives

By the end of this lesson, you should be able to:

- Define data and databases.
- Explain why databases are necessary.
- Differentiate between files, databases, and database management systems.
- Explain what a DBMS is.
- Differentiate between DBMS and RDBMS.
- Understand the relational database model.
- Explain tables, rows, columns, records, and fields.
- Define SQL and understand its purpose.
- Explain the relationship between SQL and PostgreSQL.
- Identify the major categories of SQL commands.
- Understand the basic lifecycle of working with a relational database.

---

2. Understanding Data

Before understanding databases, we need to understand data.

Data refers to raw facts, observations, measurements, or values that can be stored and processed.

Examples:

Emmanuel
18
Software Engineering
4.50

Individually, these values represent pieces of information.

A computer can store, process, retrieve, compare, and manipulate data.

However, storing data is only one part of the problem.

As applications become larger, we need reliable ways to organise, access, update, protect, and maintain that data.

This is where databases become important.

2.1 Data versus Information

These terms are related, but they are not identical.

Data consists of individual facts or values.

Information is data that has been organised or processed to provide meaning.

Example:

Raw data:

18, 20, 22, 24

Information:

The average age of the four students is 21.

The values are data. The calculated result provides useful information.

This distinction matters because databases store data that applications can retrieve and process into useful information.

---

3. What Is a Database?

A database is an organised collection of data stored electronically so that it can be accessed, managed, retrieved, and modified.

Consider a university application.

It might need to store:

- Student information.
- Courses.
- Departments.
- Lecturers.
- Course registrations.
- Examination results.
- Payments.

Without an organised system, managing these records would become increasingly difficult.

A database provides a structured way to manage such information.

3.1 Why Do We Need Databases?

Imagine building a university management application that stores 50,000 student records.

You could theoretically store the records in ordinary files, including JSON or CSV files.

For example:

[
  {
    "id": 1,
    "name": "Emmanuel",
    "department": "Software Engineering",
    "age": 18
  },
  {
    "id": 2,
    "name": "Daniel",
    "department": "Computer Science",
    "age": 20
  }
]

JSON is perfectly capable of storing large amounts of data.

The problem is not that JSON cannot store enough information.

The challenge is managing that information reliably as an application grows.

Consider these requirements:

1. Find a student among millions of records.
2. Update a student's department.
3. Prevent duplicate student identification numbers.
4. Connect students to their registered courses.
5. Allow multiple users to access the data.
6. Prevent incomplete operations from leaving inconsistent records.
7. Control who can access sensitive information.
8. Recover data after a failure.

A database management system provides specialised mechanisms for these requirements.

Important distinction

A JSON file is a data format.

A database is an organised data store.

A DBMS is software that manages databases.

These are related concepts, but they are not interchangeable.

3.2 Common Database Applications

Databases are used in practically every major software category.

| Application | Example of stored data |
| --- | --- |
| Banking | Accounts and transactions |
| E-commerce | Products and orders |
| Social media | Users and posts |
| Universities | Students and results |
| Healthcare | Appointments and records |
| Transportation | Trips and bookings |
| AI applications | Users, documents and application data |

A backend engineer will frequently interact with databases because applications need persistent data storage.

---

4. What Is a DBMS?

DBMS means Database Management System.

A DBMS is software that allows users and applications to create, store, retrieve, update, organise, and manage databases.

Instead of manually managing every storage operation, we communicate with the DBMS through its supported interfaces and commands.

Examples of DBMS software include:

- PostgreSQL
- MySQL
- SQLite
- Microsoft SQL Server
- Oracle Database
- MongoDB

These systems have different data models, capabilities, and use cases.

4.1 Responsibilities of a DBMS

A DBMS performs several important responsibilities.

A. Data Storage

It manages how information is stored and retrieved.

B. Data Retrieval

It allows applications to request specific information.

For example:

SELECT * FROM students;

C. Data Modification

It provides mechanisms for inserting, updating, and deleting records.

D. Data Integrity

It helps enforce rules that keep stored data valid and consistent.

For example, a primary key can prevent duplicate identifiers.

E. Security

It supports access control through users, roles, and permissions.

F. Concurrency Management

It coordinates simultaneous database operations from multiple users or application processes.

G. Transaction Management

It provides mechanisms for grouping operations into transactions.

H. Backup and Recovery

It provides tools and mechanisms for protecting data and recovering from failures.

---

5. Types of Database Management Systems

Database systems can be classified according to how they organise and represent data.

Some important database models include:

5.1 Relational Database Management Systems

An RDBMS means Relational Database Management System.

It organises data into relations, commonly represented as tables.

Tables contain rows and columns, and relationships can be established between tables.

Examples:

- PostgreSQL
- MySQL
- SQLite
- Microsoft SQL Server
- Oracle Database

We will primarily study relational databases in this curriculum.

5.2 Document Databases

Document databases store information as documents, commonly using JSON-like structures.

Example:

{
  "name": "Emmanuel",
  "department": "Software Engineering",
  "skills": ["Python", "SQL", "JavaScript"]
}

MongoDB is a well-known document database.

Document databases are useful in applications where flexible document structures are appropriate.

5.3 Key-Value Databases

These systems organise data as key-value pairs.

Conceptually:

user:101 -> Emmanuel
user:102 -> Daniel
user:103 -> Sarah

Redis is a well-known example.

Key-value databases are commonly used for caching, session storage, and other fast lookup workloads.

5.4 Graph Databases

Graph databases represent information using nodes and relationships.

They are useful when relationships between entities are central to the application.

Examples include Neo4j and Amazon Neptune.

---

6. Understanding the Relational Database Model

The relational model is the foundation of relational databases.

It represents information through relations, which are commonly implemented as tables.

Consider a student table:

| id | name | department | age |
| --- | --- | --- | --- |
| 1 | Emmanuel | Software Engineering | 18 |
| 2 | Daniel | Computer Science | 20 |
| 3 | Sarah | Software Engineering | 19 |

This table represents student records.

Let's understand its components.

6.1 Tables

A table is a structured collection of related data.

In our example, the table is named "students".

It contains information about students.

A database can contain multiple tables.

For example:

university_database
    |
    |--- students
    |--- departments
    |--- courses
    |--- lecturers
    |--- registrations

Each table represents a particular type of entity or relationship.

6.2 Rows

A row represents one record in a table.

For example:

1 | Emmanuel | Software Engineering | 18

This entire horizontal entry represents one student record.

A row is also commonly called a tuple in relational database terminology.

6.3 Columns

A column represents an attribute of the records stored in a table.

Our student table contains:

- "id"
- "name"
- "department"
- "age"

Each column describes a particular property of a student.

Columns have defined data types that determine the kinds of values they can store.

6.4 Fields and Values

A field is commonly used to refer to an individual data item or the space associated with a particular attribute in a record.

For example:

Emmanuel

is the value stored in the "name" column for the first student.

Terminology can vary between database contexts, so pay attention to whether someone means a column, a field value, or a record.

6.5 Schema

A database schema describes the organisation and structure of database objects.

It includes definitions of tables, columns, data types, constraints, relationships, and other database objects.

For example, a table definition describes:

- The table name.
- Its columns.
- Their data types.
- Constraints on the data.

A schema is the structural design, not the actual collection of student records.

---

7. Understanding Relationships

One of the major advantages of relational databases is their ability to represent relationships between different entities.

Imagine two tables.

Students

| id | name |
| --- | --- |
| 1 | Emmanuel |
| 2 | Daniel |

Courses

| id | course_name |
| --- | --- |
| 101 | Database Systems |
| 102 | Programming |

A university may need to know which students register for which courses.

Instead of repeatedly storing all course information inside the student table, relational database design allows us to connect separate tables.

These connections are established using keys.

For example, a foreign key can reference a primary key in another table.

We will study this properly in the database relationships stage.

For now, understand that relational databases are not simply collections of unrelated tables. Their relationships are fundamental to their design.

---

8. What Is SQL?

SQL stands for Structured Query Language.

It is a language used to communicate with relational database management systems.

Through SQL, we can:

- Create database structures.
- Insert records.
- Retrieve information.
- Update existing records.
- Delete records.
- Define constraints.
- Manage transactions.
- Control access permissions.

SQL is declarative.

This means that, in ordinary SQL queries, we generally describe what result we want rather than manually specifying every step the database must perform to obtain it.

For example:

SELECT name
FROM students
WHERE age >= 18;

We are telling the database:

Retrieve the names of students whose ages are at least 18.

The database system determines how to execute that request.

This is an important distinction between declarative and imperative programming approaches.

---

9. Categories of SQL Commands

SQL commands are commonly grouped into categories according to their purposes.

9.1 DDL — Data Definition Language

DDL commands define and modify database structures.

Common commands:

| Command | Purpose |
| --- | --- |
| CREATE | Create database objects |
| ALTER | Modify existing structures |
| DROP | Remove database objects |
| TRUNCATE | Remove all rows from a table |

Example:

CREATE TABLE students (
    id INTEGER,
    name VARCHAR(100)
);

This creates a table.

9.2 DML — Data Manipulation Language

DML commands manipulate data stored in database objects.

Common commands:

| Command | Purpose |
| --- | --- |
| INSERT | Add records |
| UPDATE | Modify records |
| DELETE | Remove records |

Example:

INSERT INTO students (id, name)
VALUES (1, 'Emmanuel');

This inserts a record.

9.3 DQL — Data Query Language

DQL is a commonly used teaching classification for commands that retrieve data.

Its central command is:

SELECT

Example:

SELECT *
FROM students;

This retrieves records from the students table.

Some SQL classifications treat SELECT as part of DML rather than a separate category. Both classifications are encountered in educational materials.

9.4 DCL — Data Control Language

DCL concerns permissions and access control.

Common commands:

| Command | Purpose |
| --- | --- |
| GRANT | Give permissions |
| REVOKE | Remove permissions |

Example:

GRANT SELECT ON students TO analyst;

This grants the specified role permission to retrieve records from the table, assuming the role exists and the command is executed by an appropriately authorised user.

9.5 TCL — Transaction Control Language

TCL commands manage transactions.

Common commands:

| Command | Purpose |
| --- | --- |
| BEGIN | Start a transaction |
| COMMIT | Make transaction changes permanent |
| ROLLBACK | Undo uncommitted transaction changes |
| SAVEPOINT | Create a point within a transaction to which you can roll back |

Example:

BEGIN;

UPDATE students
SET name = 'Emmanuel'
WHERE id = 1;

COMMIT;

We will study transactions in detail later.

---

10. What Is PostgreSQL?

PostgreSQL is a powerful, open-source relational database management system.

It implements SQL and provides additional features that extend beyond the standard SQL language.

It supports:

- Relational tables.
- Constraints.
- Primary and foreign keys.
- Transactions.
- Indexes.
- Complex queries.
- JSON and JSONB.
- Functions and procedures.
- Views.
- Roles and permissions.
- Advanced data types.

PostgreSQL is widely used in backend applications, enterprise systems, data platforms, and other software projects.

10.1 SQL versus PostgreSQL

These two terms are not interchangeable.

SQL is a language.

PostgreSQL is a database management system.

An analogy:

- Python is a programming language.
- CPython is an implementation of Python.

Similarly:

- SQL is a database language.
- PostgreSQL is a database system that understands and implements SQL.

Other relational database systems also support SQL, although syntax and features may differ.

10.2 Standard SQL and PostgreSQL-Specific SQL

SQL has standards that define common language features.

PostgreSQL supports many standard SQL features and also provides extensions.

For example:

SELECT *
FROM students
LIMIT 5;

"LIMIT" is supported by PostgreSQL and several other database systems.

PostgreSQL also has features such as:

SELECT version();

This is a PostgreSQL-supported function that returns version information.

Throughout this curriculum, we will distinguish standard SQL concepts from PostgreSQL-specific features whenever the distinction matters.

---

11. How an Application Uses a Database

Understanding this relationship is important for backend engineering.

Consider a university application.

A student opens the application and requests their profile.

The general process looks like this:

1. The user interacts with the frontend.
2. The frontend sends a request to the backend.
3. The backend processes the request.
4. The backend communicates with PostgreSQL.
5. PostgreSQL executes the required query.
6. The database returns the result.
7. The backend processes the result.
8. The backend sends a response to the frontend.

Simplified architecture:

USER
  |
  v
FRONTEND
  |
  | HTTP Request
  v
BACKEND
  |
  | SQL Query
  v
POSTGRESQL
  |
  | Query Result
  v
BACKEND
  |
  | HTTP Response
  v
FRONTEND
  |
  v
USER

Important: frontend applications generally should not connect directly to a private production database. A backend or another properly secured service should enforce authentication, authorisation, and data access rules.

We will eventually connect PostgreSQL to Python applications as our learning progresses.

---

12. Common Misconceptions

Misconception 1: SQL and PostgreSQL are the same thing.

Incorrect.

SQL is a language. PostgreSQL is a database management system.

Misconception 2: JSON cannot store large amounts of data.

Incorrect.

JSON can represent large datasets. However, a JSON file does not automatically provide the database management capabilities of a DBMS.

Misconception 3: A database is just a table.

Incorrect.

A relational database can contain multiple tables, relationships, indexes, constraints, views, functions, and other objects.

Misconception 4: Every database uses SQL.

Incorrect.

Relational databases commonly use SQL, but other database models may use different query languages and interfaces.

Misconception 5: Learning SQL means memorising commands.

Incorrect.

Good SQL knowledge requires understanding data models, relationships, constraints, transactions, query behaviour, and database design.

---

13. Practical Knowledge Check

Before moving to the next lesson, make sure you can explain:

1. What data is.
2. What a database is.
3. Why applications need databases.
4. The difference between a database and a DBMS.
5. What makes an RDBMS relational.
6. The difference between tables, rows, and columns.
7. What a database schema represents.
8. What SQL is used for.
9. The difference between SQL and PostgreSQL.
10. The five commonly taught SQL command categories.

Independent Exercises

Answer these in your own words.

Exercise 1

Explain why a university management application might use PostgreSQL instead of relying entirely on JSON files.

Exercise 2

Explain the difference between a DBMS and an RDBMS.

Exercise 3

Consider this table:

| id | name | department | age |
| --- | --- | --- | --- |
| 1 | Emmanuel | Software Engineering | 18 |
| 2 | Daniel | Computer Science | 20 |
| 3 | Sarah | Software Engineering | 19 |

Identify:

- The table name.
- The columns.
- The number of records.
- One example of a row.
- The value stored in Sarah's department field.

Exercise 4

Classify the following commands:

CREATE TABLE students (
    id INTEGER
);

INSERT INTO students (id)
VALUES (1);

SELECT * FROM students;

UPDATE students
SET id = 2
WHERE id = 1;

GRANT SELECT ON students TO analyst;

COMMIT;

Use the categories DDL, DML, DQL, DCL, and TCL.

Exercise 5 — Engineering Challenge

Imagine you are designing a database for a university.

Identify at least five different types of information the university might need to store. Explain why storing all of it in one enormous table could become problematic.

---

14. Lesson Summary

In this lesson, we established the conceptual foundations of relational databases.

The most important distinctions are:

| Term | Meaning |
| --- | --- |
| Data | Raw facts and values |
| Database | Organised collection of data |
| DBMS | Software for managing databases |
| RDBMS | DBMS based on the relational model |
| Table | Structured collection of related records |
| Row | Individual record |
| Column | Attribute of a table |
| Schema | Organisation and structure of database objects |
| SQL | Language for communicating with relational databases |
| PostgreSQL | Open-source relational database management system |

The major SQL command categories are:

- DDL — Define database structures.
- DML — Manipulate stored data.
- DQL — Retrieve data.
- DCL — Control permissions.
- TCL — Manage transactions.

Completion Criteria

This lesson is complete when you can explain the major concepts without simply memorising the definitions.

You should understand not only what databases are, but why they exist and how they fit into real software architecture.

Next Lesson: Lesson 02 — PostgreSQL Environment and Setup.

We will examine the PostgreSQL server, client, databases, connections, database clusters, and how PostgreSQL operates in a local development environment.
