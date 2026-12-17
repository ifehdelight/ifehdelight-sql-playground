Lesson 02 Exercises: PostgreSQL Environment and Setup

These exercises test your understanding of PostgreSQL architecture, server management, connections, and the "psql" client.

Try answering them using the lesson before checking any solutions.

---

Exercise 1: PostgreSQL Architecture

Answer the following:

1. What is PostgreSQL?
2. What is the responsibility of the PostgreSQL server?
3. What is a PostgreSQL client?
4. Is "psql" a server or a client?
5. Explain how a client communicates with a PostgreSQL server.

Exercise 2: Understanding Clusters

1. What is a PostgreSQL cluster?
2. Can one PostgreSQL cluster contain multiple databases?
3. What is a PostgreSQL data directory?
4. Why should you avoid manually modifying files inside the data directory?
5. Explain the difference between a cluster and a database.

Exercise 3: PostgreSQL Utilities

Explain the purpose of each command:

| Command | Purpose |
| --- | --- |
| "initdb" |  |
| "pg_ctl" |  |
| "psql" |  |
| "pg_ctl status" |  |
| "pg_ctl start" |  |
| "pg_ctl stop" |  |

Exercise 4: Understanding Connections

Explain what each connection parameter represents:

1. Host
2. Port
3. Database
4. User
5. Password

Then answer:

- What is PostgreSQL's default port?
- What does "localhost" usually represent?
- Why might "psql" without connection options attempt to connect to a database that does not exist?

Exercise 5: SQL vs psql Commands

Classify each command as either an SQL statement or a "psql" meta-command.

| Command | Classification |
| --- | --- |
| "SELECT version();" |  |
| "\l" |  |
| "CREATE TABLE students (id INTEGER);" |  |
| "\dt" |  |
| "SELECT current_database();" |  |
| "\conninfo" |  |
| "\q" |  |

Explain why SQL statements and psql meta-commands are different.

Exercise 6: Practical Connection

Assume your PostgreSQL server is running and your learning database is named "ai_ml_playground".

Write the terminal command to connect to that database.

Then write the psql commands to:

1. Display connection information.
2. List all databases.
3. List all tables in the current schema.
4. Display the PostgreSQL version.
5. Exit the psql client.

Exercise 7: Troubleshooting

For each situation, identify a likely cause and explain how you would investigate it.

Situation A: You receive a connection-refused error when attempting to connect.

Situation B: PostgreSQL reports that "ai_ml_playground" does not exist.

Situation C: PostgreSQL reports that the "students" relation does not exist.

Situation D: PostgreSQL reports an authentication failure.

Exercise 8: Offline Development

Explain:

1. Why can PostgreSQL work without an internet connection?
2. Which activities in your SQL learning workflow require internet access?
3. Why should SQL scripts be stored in GitHub while PostgreSQL's internal data directory should not be committed?

---

Completion Criteria

You should be able to:

- Explain PostgreSQL's client-server architecture.
- Describe the purpose of a PostgreSQL cluster.
- Explain the difference between initialising and starting a cluster.
- Connect to a database with "psql".
- Identify connection parameters.
- Distinguish SQL statements from psql meta-commands.
- Investigate common connection problems.

Important: You do not need to memorise every command immediately. Understand what each command does and know where to find it when needed.
