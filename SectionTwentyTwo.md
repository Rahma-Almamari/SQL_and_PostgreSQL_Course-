# Managing Database Design with Schema Migrations

**THis section contain the following lessons:**

## 1. Migration Files

![Migration](./images/22.1.1.png)

![Migration](./images/22.1.2.png)

![Migration](./images/22.1.3.png)

![Migration](./images/22.1.4.png)

## 2. Issues Solved by Migrations

![Migration](./images/22.2.1.png)

![Migration](./images/22.2.2.png)

![Migration](./images/22.2.3.png)

## 3. Generating and Writing Migrations

- Step 1: Create a migrations directory and file

```bash
mkdir -p sql/migrations
```

```bash
~/go/bin/goose -dir ./sql/migrations create create_posts_migration_table sql

```
![Migration](./images/22.3.1.png)

- Step 2: Write your first migration

```sql
-- +goose Up
CREATE TABLE posts_migration (
    id SERIAL PRIMARY KEY,
    url VARCHAR(300),
    lat NUMERIC,
    lng NUMERIC
);

-- +goose Down
DROP TABLE posts_migration;
```
![Migration](./images/22.3.1.png)

- Step 3: Set your database connection

From your project directory run: 

```bash
docker run --rm \
  --network container:postgres-course \
  -v "$HOME/go/bin/goose:/usr/local/bin/goose:ro" \
  -v "$PWD/sql/migrations:/migrations:ro" \
  --entrypoint /usr/local/bin/goose \
  debian:bookworm-slim \
  -dir /migrations \
  postgres \
  "postgres://postgres:postgres@127.0.0.1:5432/instagram?sslmode=disable" \
  status
```

![Migration](./images/22.3.2.png)

- Step 4: Run your Goose migration

```bash
docker run --rm \
  --network container:postgres-course \
  -v "$HOME/go/bin/goose:/usr/local/bin/goose:ro" \
  -v "$PWD/sql/migrations:/migrations:ro" \
  --entrypoint /usr/local/bin/goose \
  debian:bookworm-slim \
  -dir /migrations \
  postgres \
  "postgres://postgres:postgres@127.0.0.1:5432/instagram?sslmode=disable" \
  up
```

![Migration](./images/22.3.3.png)

![Migration](./images/22.3.4.png)

