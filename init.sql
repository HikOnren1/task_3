CREATE TABLE items (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100)
);

INSERT INTO items (name) VALUES ('Item 1'), ('Item 2'), ('Item 3');