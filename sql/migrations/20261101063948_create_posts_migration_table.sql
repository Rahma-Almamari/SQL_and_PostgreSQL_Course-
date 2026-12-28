-- +goose Up
CREATE TABLE posts_migration (
    id SERIAL PRIMARY KEY,
    url VARCHAR(300),
    lat NUMERIC,
    lng NUMERIC
);

-- +goose Down
DROP TABLE posts_migration;