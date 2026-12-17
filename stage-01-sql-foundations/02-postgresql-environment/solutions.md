Lesson 02: Exercise Solutions

Use these solutions to review your understanding after attempting the exercises.

---

Exercise 1: PostgreSQL Architecture

1. PostgreSQL is an open-source relational database management system (RDBMS) that uses SQL.
2. The server manages databases, processes queries, handles connections, and maintains data integrity.
3. A client is a program that communicates with the PostgreSQL server.
4. "psql" is a PostgreSQL client.
5. A client sends requests, such as SQL statements, to the server. The server processes the requests and returns results.

Exercise 2: Understanding Clusters

1. A PostgreSQL cluster is a collection of databases managed by one PostgreSQL server instance through a shared data directory.
2. Yes. One cluster can contain multiple databases.
3. A data directory is where PostgreSQL stores the internal files needed to manage its cluster.
4. Manual changes can corrupt database storage or interfere with PostgreSQL's operation.
5. A cluster is the overall PostgreSQL database environment managed by a server instance. A database is one logical database inside that cluster.

Exercise 3: PostgreSQL Utilities

| Command | Purpose |
| --- | --- |
| "initdb" | Initialises a new PostgreSQL cluster. |
| "pg_ctl" | Controls the PostgreSQL server. |
| "psql" | Opens the PostgreSQL interactive terminal client. |
| "pg_ctl status" | Checks whether the server is running. |
| "pg_ctl start" | Starts the server. |
| "pg_ctl stop" | Stops the server. |

The "pg_ctl" commands also require the correct data directory, usually supplied through "-D".

Exercise 4: Understanding Connections

1. Host: Identifies the machine running PostgreSQL.
2. Port: Identifies the network port used by PostgreSQL.
3. Database: Specifies the database to connect to.
4. User: Specifies the PostgreSQL role used for the connection.
5. Password: Supplies a credential when the server's authentication configuration requires one.

Additional answers:

- Default port: "5432".
- "localhost": Usually refers to the local machine.
- Without explicit connection options, "psql" normally uses default connection values, including the operating-system username as the database name. That database may not exist.

Exercise 5: SQL vs psql Commands

| Command | Classification |
| --- | --- |
| "SELECT version();" | SQL statement |
| "\l" | psql meta-command |
| "CREATE TABLE students (id INTEGER);" | SQL statement |
| "\dt" | psql meta-command |
| "SELECT current_database();" | SQL statement |
| "\conninfo" | psql meta-command |
| "\q" | psql meta-command |

SQL statements are processed by the PostgreSQL server. psql meta-commands are processed by the "psql" client.

Exercise 6: Practical Connection

Connect to the learning database:

psql -d ai_ml_playground

Once connected:

\conninfo
\l
\dt

Display the PostgreSQL version:

SELECT version();

Exit:

\q

Exercise 7: Troubleshooting

Situation A: Connection refused

A likely cause is that the PostgreSQL server is stopped or not accepting connections at the requested address and port.

Investigate using:

pg_ctl -D $PREFIX/var/lib/postgresql status

Situation B: Database does not exist

The requested database may not have been created, or the connection command may contain the wrong database name.

Investigate by connecting to an existing database and running:

\l

Situation C: Relation does not exist

The table may not exist in the current database or schema, or its name may be incorrect.

Investigate using:

\conninfo
\dt

Situation D: Authentication failure

The supplied credentials may not match the configured authentication method or PostgreSQL role.

Investigate the role and authentication configuration rather than guessing passwords.

Exercise 8: Offline Development

1. PostgreSQL can work offline because the client and server can communicate locally without using the internet.
2. Downloading packages, retrieving online documentation, accessing remote databases, and pushing commits to GitHub require internet access.
3. SQL scripts contain reusable instructions and learning materials that belong in version control. PostgreSQL's data directory contains internal database storage and should remain outside the Git repository.

---

Final Review

You have completed the theoretical and practical material for PostgreSQL Environment and Setup.

Before moving forward, make sure you understand the difference between:

- PostgreSQL server and client.
- Cluster and database.
- Initialising and starting.
- SQL and psql meta-commands.
- Local database operations and remote network operations.
