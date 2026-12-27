# Implementing Database Design Patterns

**~~NOTE:~~** this section use the following DB:

[SQL_DB](./sql/007+-+db.sql)

**THis section contain the following lessons:**

## 1. Creating Tables with Checks

~~NOTE:~~
First of all we will create new DB called **instagram**

![DB-SQL](./images/15.1.1.png)

![DB-SQL](./images/15.1.2.png)

## 2. Posts Creation

![DB-SQL](./images/15.2.1.png)

## 3. Comments Creation

![DB-SQL](./images/15.3.1.png)

## 4. Likes Creation

![DB-SQL](./images/15.4.1.png)

## 5. Photo Tags and Caption Tags

![DB-SQL](./images/15.5.1.png)

![DB-SQL](./images/15.5.2.png)

## 6. Creating Hashtags, Hashtag Posts, and Followers

![DB-SQL](./images/15.6.1.png)

![DB-SQL](./images/15.6.2.png)

![DB-SQL](./images/15.6.3.png)

## 7. Final DB 

![DB-SQL](./images/15.7.png)

![DB-SQL](./images/15.7.1.png)

![DB-SQL](./images/15.7.2.png)

![DB-SQL](./images/15.7.3.png)

![DB-SQL](./images/15.7.4.png)

![DB-SQL](./images/15.7.5.png)

![DB-SQL](./images/15.7.6.png)

![DB-SQL](./images/15.7.7.png)

![DB-SQL](./images/15.7.8.png)

![DB-SQL](./images/15.7.9.png)

![DB-SQL](./images/15.7.10.png)

```sql
-- ============================================================
-- 1. USERS - 1,000 rows
-- ============================================================

INSERT INTO users (
    username,
    bio,
    avatar,
    phone,
    email,
    password,
    status
)
SELECT
    'user_' || i,
    'This is the bio for user ' || i,
    'https://example.com/avatars/' || i || '.jpg',
    '+968' || LPAD(i::TEXT, 8, '0'),
    'user' || i || '@example.com',
    'password_' || i,
    CASE
        WHEN i % 10 = 0 THEN 'inactive'
        ELSE 'active'
    END
FROM generate_series(1, 1000) AS i;


-- ============================================================
-- 2. POSTS - 5,000 rows
-- ============================================================

INSERT INTO posts (
    url,
    caption,
    lat,
    lng,
    user_id
)
SELECT
    'https://example.com/posts/' || i || '.jpg',
    'This is post number ' || i,
    -90 + random() * 180,
    -180 + random() * 360,
    ((i - 1) % 1000) + 1
FROM generate_series(1, 5000) AS i;


-- ============================================================
-- 3. COMMENTS - 15,000 rows
-- ============================================================

INSERT INTO comments (
    contents,
    user_id,
    post_id
)
SELECT
    'This is comment number ' || i,
    ((i * 7 - 1) % 1000) + 1,
    ((i * 13 - 1) % 5000) + 1
FROM generate_series(1, 15000) AS i;


-- ============================================================
-- 4. LIKES ON POSTS - 10,000 rows
-- ============================================================

INSERT INTO likes (
    user_id,
    post_id,
    comment_id
)
SELECT
    ((i - 1) % 1000) + 1,
    ((i - 1) % 5000) + 1,
    NULL
FROM generate_series(1, 10000) AS i
ON CONFLICT DO NOTHING;


-- ============================================================
-- 5. LIKES ON COMMENTS - 10,000 rows
-- ============================================================

INSERT INTO likes (
    user_id,
    post_id,
    comment_id
)
SELECT
    ((i * 17 - 1) % 1000) + 1,
    NULL,
    ((i * 19 - 1) % 15000) + 1
FROM generate_series(1, 10000) AS i
ON CONFLICT DO NOTHING;


-- ============================================================
-- 6. PHOTO TAGS - up to 3,000 rows
-- ============================================================

INSERT INTO photo_tags (
    user_id,
    post_id,
    x,
    y
)
SELECT
    ((i * 3 - 1) % 1000) + 1,
    ((i * 7 - 1) % 5000) + 1,
    (random() * 100)::INTEGER,
    (random() * 100)::INTEGER
FROM generate_series(1, 3000) AS i
ON CONFLICT DO NOTHING;


-- ============================================================
-- 7. CAPTION TAGS - up to 3,000 rows
-- ============================================================

INSERT INTO caption_tags (
    user_id,
    post_id
)
SELECT
    ((i * 11 - 1) % 1000) + 1,
    ((i * 13 - 1) % 5000) + 1
FROM generate_series(1, 3000) AS i
ON CONFLICT DO NOTHING;


-- ============================================================
-- 8. HASHTAGS - 200 rows
-- ============================================================

INSERT INTO hashtags (
    title
)
SELECT
    'hashtag_' || i
FROM generate_series(1, 200) AS i;


-- ============================================================
-- 9. HASHTAGS POSTS - up to 10,000 rows
-- ============================================================

INSERT INTO hashtags_posts (
    hashtag_id,
    post_id
)
SELECT
    ((i * 3 - 1) % 200) + 1,
    ((i * 7 - 1) % 5000) + 1
FROM generate_series(1, 10000) AS i
ON CONFLICT DO NOTHING;


-- ============================================================
-- 10. FOLLOWERS - up to 10,000 rows
-- ============================================================

INSERT INTO followers (
    leader_id,
    follower_id
)
SELECT
    ((i * 3 - 1) % 1000) + 1,
    ((i * 7 - 1) % 1000) + 1
FROM generate_series(1, 10000) AS i
WHERE
    ((i * 3 - 1) % 1000) + 1
    <>
    ((i * 7 - 1) % 1000) + 1
ON CONFLICT DO NOTHING;
```
