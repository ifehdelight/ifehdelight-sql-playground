Lesson 02: PostgreSQL Environment and Setup

1. Introduction

Before writing SQL queries, you need to understand the environment in which SQL commands are executed.

PostgreSQL is not simply a program that stores tables. It is a database management system with a server process, storage system, databases, configuration, and client tools.

In this lesson, you will learn how PostgreSQL works, how applications communicate with it, and how to manage a local PostgreSQL environment.

By the end, you should understand how to:

- Explain the difference between a PostgreSQL server and a client.
- Understand PostgreSQL clusters and databases.
- Initialise a PostgreSQL cluster.
- Start and stop the PostgreSQL server.
- Connect to PostgreSQL using "psql".
- Understand connection parameters.
- Distinguish SQL statements from PostgreSQL client commands.
- Work with PostgreSQL offline.

---

2. Understanding PostgreSQL Architecture

PostgreSQL uses a client-server architecture.

This means PostgreSQL separates the program responsible for managing databases from the programs that request access to those databases.

There are two major parts:

2.1 PostgreSQL Server

The PostgreSQL server is the main database management process.

Its responsibilities include:

- Managing database connections.
- Receiving SQL statements.
- Processing queries.
- Reading and writing data.
- Enforcing database constraints.
- Managing transactions.
- Controlling concurrent access.
- Maintaining database consistency.

The server is commonly started using the "postgres" executable, often through PostgreSQL's "pg_ctl" utility.

The server continues running in the background and waits for clients to connect.

2.2 PostgreSQL Client

A client is a program that communicates with the PostgreSQL server.

Examples include:

- "psql": PostgreSQL's interactive terminal client.
- pgAdmin: A graphical administration tool.
- Application code written in Python, JavaScript, Java, Go, and other languages.
- Database tools integrated into code editors.

A client sends requests to the server and receives responses.

For example, when you execute:

SELECT * FROM students;

The client sends the SQL statement to PostgreSQL.

The server processes it and returns the matching records.

Important distinction: "psql" is not the PostgreSQL server. It is a client used to communicate with the server.

---

3. Understanding the Client-Server Relationship

Consider a student management application.

A simplified architecture looks like this:

```text
User
 |
 v
Frontend Application
 |
 v
Backend Application
 |
 v
PostgreSQL Client Library
 |
 v
PostgreSQL Server
 |
 v
Database
 |
 v
Tables and Records
```

Each component has a responsibility.

- Frontend: Displays information and accepts user input.
- Backend: Handles application logic and communicates with the database.
- PostgreSQL client library: Allows backend code to communicate with PostgreSQL.
- PostgreSQL server: Processes database requests.
- Database: Contains structured information such as tables and records.

A backend application does not need to use the "psql" terminal to communicate with PostgreSQL. It can use a suitable database driver.

For example, Python applications can use PostgreSQL drivers such as Psycopg.

JavaScript applications can use libraries such as "pg".

You will explore application-to-database connections later in your software engineering journey.

---

4. Understanding a PostgreSQL Cluster

A PostgreSQL cluster is a collection of databases managed by one PostgreSQL server instance using a common data directory.

The word cluster can be confusing because it is also used in distributed computing.

In this context, a PostgreSQL cluster does not necessarily mean several computers working together.

A single PostgreSQL installation can manage a cluster containing multiple databases.

For example:

```text
PostgreSQL Server
       |
       v
PostgreSQL Cluster
       |
       |---- postgres
       |
       |---- ai_ml_playground
       |
       |---- school_management
       |
       |---- ecommerce
```

Each database can contain its own tables, indexes, and other database objects.

4.1 Cluster Data Directory

A PostgreSQL cluster requires a data directory.

This directory stores the internal files PostgreSQL needs to operate.

It includes:

- Database storage files.
- Transaction-related information.
- Configuration files.
- Internal metadata.
- Other files required by the server.

The data directory is not an ordinary project folder.

Do not manually edit or delete PostgreSQL's internal storage files.

Do not commit the PostgreSQL data directory to GitHub.

Your GitHub repository should contain your SQL scripts, documentation, and application source code—not PostgreSQL's internal database storage.

---

5. Initialising a PostgreSQL Cluster

Before a PostgreSQL server can manage databases, its data directory must be initialised.

The command responsible for this is:

initdb

For example:

initdb $PREFIX/var/lib/postgresql

This tells PostgreSQL to initialise the directory at the specified location.

Initialisation creates the internal structure required for a new PostgreSQL cluster.

Important

Initialisation and starting are different operations.

- "initdb" prepares a new database cluster.
- Starting the server makes that cluster available for connections.

You normally initialise a particular data directory once.

Do not repeatedly run "initdb" on an existing cluster. Doing so is not a normal way to restart or reset PostgreSQL.

If you already have a working PostgreSQL cluster, keep using it.

---

6. Starting the PostgreSQL Server

After initialisation, PostgreSQL must be started before clients can connect to it.

A common way to start PostgreSQL is with "pg_ctl".

Example:

pg_ctl -D $PREFIX/var/lib/postgresql \
-l $PREFIX/var/lib/postgresql/server.log start

Let's understand the command.

"pg_ctl"

A utility used to control a PostgreSQL server.

It can start, stop, restart, and check the status of the server.

"-D"

Specifies the PostgreSQL data directory.

"-l"

Specifies where server log output should be written.

"start"

Tells PostgreSQL to start the server.

The server runs independently of the terminal client.

This means you can start the server, close the "psql" client, and reconnect later while the server is still running.

---

7. Checking Server Status

You can check whether the PostgreSQL server is running with:

pg_ctl -D $PREFIX/var/lib/postgresql status

Possible outcomes include:

- Server is running.
- Server is not running.

Checking status is useful before attempting a connection.

If the server is already running, you generally do not need to start it again.

---

8. Stopping the PostgreSQL Server

When you want to shut down the server, use:

pg_ctl -D $PREFIX/var/lib/postgresql stop

PostgreSQL supports different shutdown modes.

The common modes are:

- "smart": Waits for existing connections to finish before shutting down.
- "fast": Disconnects clients and performs a normal shutdown.
- "immediate": Stops the server immediately without the normal shutdown process.

For ordinary local learning, the default shutdown behaviour is sufficient.

Avoid using immediate shutdown unless you understand why it is necessary.

---

9. Connecting with psql

"psql" is PostgreSQL's interactive command-line client.

It allows you to execute SQL statements and inspect database objects.

To connect to the default PostgreSQL database:

psql -d postgres

The "-d" option specifies the database to connect to.

If your PostgreSQL server is running and the connection succeeds, you will see a prompt similar to:

postgres=#

The exact prompt can vary depending on your user and database.

Connecting to Your Learning Database

Your learning database is called:

ai_ml_playground

Connect using:

psql -d ai_ml_playground

You should now be connected to that database.

Why Specify the Database?

When you run:

psql

PostgreSQL normally tries to connect using your operating-system username as the database username and the same name as the database name, unless configured otherwise.

This can produce an error if a database with that name does not exist.

Specifying the database explicitly avoids that particular ambiguity.

---

10. Understanding Connection Parameters

A PostgreSQL client needs connection information.

The important connection parameters include:

| Parameter | Meaning |
| --- | --- |
| Host | Address of the PostgreSQL server |
| Port | Network port used by PostgreSQL |
| Database | Database to connect to |
| User | PostgreSQL role used for authentication |
| Password | Credential, when password authentication is configured |

Host

The host identifies the machine running PostgreSQL.

For a local installation, common host values include:

localhost

or:

127.0.0.1

Both refer to the local machine in their usual networking contexts, though they use different address families or resolution behaviour in some configurations.

Port

PostgreSQL's default port is:

5432

A port helps the operating system direct network traffic to the correct service.

Database

This identifies the particular database you want to access.

For example:

ai_ml_playground

User

This identifies the PostgreSQL role used for the connection.

A PostgreSQL role is an identity managed by the database system. Roles can be used for authentication and permissions.

Password

A password may be required depending on the server's authentication configuration.

Do not place real passwords in public SQL files, Git repositories, or screenshots.

Example Connection

A connection can be specified with:

psql -h localhost -p 5432 -U postgres -d ai_ml_playground

This example specifies:

- Host: localhost
- Port: 5432
- User: postgres
- Database: ai_ml_playground

Your local Termux installation may use different role or authentication settings.

---

11. PostgreSQL Commands vs SQL Statements

This is an important distinction.

When using "psql", you interact with two kinds of commands.

11.1 SQL Statements

SQL statements are sent to the PostgreSQL server for execution.

Examples:

SELECT * FROM students;

CREATE TABLE courses (
    id INTEGER,
    course_name VARCHAR(100)
);

INSERT INTO courses (id, course_name)
VALUES (1, 'Database Systems');

SQL statements generally end with a semicolon.

11.2 psql Meta-Commands

Meta-commands are instructions understood by the "psql" client itself.

They begin with a backslash.

Examples:

| Command | Purpose |
| --- | --- |
| "\l" | List databases |
| "\c database_name" | Connect to another database |
| "\dt" | List tables |
| "\d table_name" | Describe a table |
| "\conninfo" | Display connection information |
| "\du" | List database roles |
| "\q" | Exit psql |

For example:

\dt

This is not an SQL statement.

It is a command understood by "psql".

You do not normally add a semicolon to psql meta-commands.

Remember:

- SQL statements are processed by the PostgreSQL server.
- psql meta-commands are processed by the "psql" client.

---

12. Understanding the psql Prompt

When connected to PostgreSQL, the prompt provides useful information.

For example:

ai_ml_playground=#

This tells you that your current database is "ai_ml_playground".

The prompt can also change depending on the connection and role.

You may encounter:

ai_ml_playground=>

The difference between "#" and ">" commonly indicates whether the current PostgreSQL role is a superuser.

- "#": Superuser prompt.
- ">": Ordinary role prompt.

Do not assume that every user should operate as a superuser. Applications should normally use roles with only the permissions they need.

---

13. Working Offline with PostgreSQL

PostgreSQL is a locally installed database system.

After installation and initial setup, you can perform many database operations without an internet connection.

For example, you can:

- Start the local PostgreSQL server.
- Create databases and tables.
- Insert records.
- Retrieve information.
- Update records.
- Delete records.
- Execute saved SQL scripts.
- Practise database administration.

The internet is not required for ordinary communication between a local PostgreSQL client and a local server.

However, internet access is needed for tasks such as:

- Downloading PostgreSQL packages.
- Installing updates.
- Accessing remote database servers.
- Pushing Git commits to GitHub.
- Downloading external documentation.

Running a SQL File

You can execute an SQL file directly:

psql -d ai_ml_playground -f path/to/practice.sql

Here:

- "-d" specifies the database.
- "-f" specifies the SQL file to execute.

This is useful for keeping your lessons and practice scripts inside your GitHub repository.

Your SQL files are instructions. The PostgreSQL server executes those instructions and stores the resulting data in its own data directory.

---

14. Common PostgreSQL Problems

Problem 1: Connection Refused

Example:

connection refused

Possible cause:

The PostgreSQL server is not running or is not accepting connections at the requested address and port.

Check:

pg_ctl -D $PREFIX/var/lib/postgresql status

If it is stopped, start it.

Problem 2: Database Does Not Exist

Example:

FATAL: database "example" does not exist

Possible cause:

You attempted to connect to a database that has not been created.

List available databases:

\l

Connect to an existing database or create the required database.

Problem 3: Relation Does Not Exist

Example:

ERROR: relation "students" does not exist

Possible causes:

- The table has not been created.
- You are connected to a different database.
- The table has a different name.
- The table is in another schema.

Check your current connection:

\conninfo

List tables:

\dt

Problem 4: Authentication Failed

Example:

password authentication failed

Possible cause:

The supplied credentials do not satisfy the server's authentication configuration.

Check the PostgreSQL role and authentication settings rather than repeatedly guessing credentials.

---

15. Practical Engineering Principles

Keep these principles in mind as you work with PostgreSQL:

1. A PostgreSQL server and a PostgreSQL client are different components.
2. A cluster can contain multiple databases.
3. A database contains database objects such as tables and indexes.
4. "initdb" initialises a cluster; it does not start the server.
5. "pg_ctl" controls the server.
6. "psql" is an interactive client.
7. SQL statements and psql meta-commands are different.
8. A local PostgreSQL server can be used offline.
9. Database storage files should not be manually modified.
10. Never commit passwords or internal database storage files to GitHub.

---

16. Lesson Summary

In this lesson, you learned that PostgreSQL uses a client-server architecture.

The server manages databases and processes requests, while clients such as "psql" provide ways to communicate with it.

You also learned about clusters, data directories, initialisation, server management, connection parameters, and psql meta-commands.

These concepts form the foundation for working with PostgreSQL professionally.

17. Completion Checklist

- [ ] I understand the difference between a server and a client.
- [ ] I understand what a PostgreSQL cluster is.
- [ ] I understand what a PostgreSQL data directory stores.
- [ ] I know the purpose of "initdb".
- [ ] I know how "pg_ctl" manages the server.
- [ ] I can connect to PostgreSQL using "psql".
- [ ] I understand basic connection parameters.
- [ ] I can distinguish SQL statements from psql meta-commands.
- [ ] I understand how to practise with a local database offline.

Next lesson: Creating Databases and Tables.
