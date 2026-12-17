CREATE TABLE IF NOT EXISTS authors (
    author_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS posts (
    post_id INTEGER PRIMARY KEY,
    author_id INTEGER NOT NULL,
    title TEXT NOT NULL,
    body TEXT NOT NULL,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

INSERT OR IGNORE INTO authors (author_id, name, email)
VALUES (1, 'Alex Rivera', 'alex@example.com');

INSERT OR IGNORE INTO posts (post_id, author_id, title, body)
VALUES
  (1, 1, 'First Post', 'Testing SQL schema and joins.'),
  (2, 1, 'DynamoDB Keys', 'Comparing relational keys with NoSQL keys.');

SELECT p.post_id, p.title, a.name AS author, p.created_at
FROM posts p
JOIN authors a ON p.author_id = a.author_id
ORDER BY p.created_at DESC;
