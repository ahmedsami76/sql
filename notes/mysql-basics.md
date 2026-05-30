# MySQL Basics

## Start MySQL Container

```bash
docker run -d --name mysql -e MYSQL_ROOT_PASSWORD=1234 -p 3306:3306 mysql:8
```

### Explanation

- `docker run` → Create and start a container
- `-d` → Run in background (detached mode)
- `--name mysql` → Assign a name to the container
- `-e MYSQL_ROOT_PASSWORD=1234` → Set the root password
- `-p 3306:3306` → Map host port 3306 to container port 3306
- `mysql:8` → Use MySQL version 8 image

---

## View Running Containers

```bash
docker ps
```

Shows all currently running containers.

---

## Connect to MySQL

```bash
docker exec -it mysql mysql -u root -p
```

Enter the password:

```text
1234
```

---

# Database Commands

## Show Databases

```sql
SHOW DATABASES;
```

Display all databases available on the server.

---

## Create a Database

```sql
CREATE DATABASE test_db;
```

Create a new database named `test_db`.

---

## Use a Database

```sql
USE test_db;
```

Select the database for subsequent commands.

---

# Table Commands

## Create a Table

```sql
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    age INT
);
```

### Explanation

- `id` → Unique identifier
- `AUTO_INCREMENT` → Automatically generate values
- `PRIMARY KEY` → Uniquely identifies each row
- `VARCHAR(50)` → String up to 50 characters
- `INT` → Integer number

---

## Insert Data

```sql
INSERT INTO users (name, age)
VALUES
('Youssef', 22),
('Ahmed', 25),
('Ali', 30);
```

Insert records into the table.

---

## View All Data

```sql
SELECT * FROM users;
```

Display every row and column.

---

## Select Specific Columns

```sql
SELECT name FROM users;
```

Display only the `name` column.

---

## Filter Rows

```sql
SELECT * FROM users
WHERE age > 23;
```

Display users older than 23.

---

## Sort Rows

```sql
SELECT * FROM users
ORDER BY age DESC;
```

Sort users by age from highest to lowest.

---

# Container Management

## Stop Container

```bash
docker stop mysql
```

Stop the MySQL container.

---

## Start Container

```bash
docker start mysql
```

Start the existing container.

---

## Remove Container

```bash
docker rm -f mysql
```

Force remove the container.

---

# Exit MySQL

```sql
EXIT;
```

Leave the MySQL client and return to the terminal.