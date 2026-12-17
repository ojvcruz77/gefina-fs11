CREATE TABLE
    users (
        id SERIAL PRIMARY KEY,
        created_at TIMESTAMP DEFAULT NOW(),
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password_hash TEXT NOT NULL,
        role TEXT DEFAULT 'user'
    );

CREATE TABLE
    sessions (
        id TEXT PRIMARY KEY,
        created_at TIMESTAMP DEFAULT NOW(),
        user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
        expires_at TIMESTAMP NOT NULL
    );

CREATE TABLE
    customers (
        id TEXT PRIMARY KEY,
        created_at TIMESTAMP DEFAULT NOW(),
        user_id INTEGER NOT NULL REFERENCES users(id),
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        image_url TEXT
    );

CREATE TABLE
    invoices (
        id TEXT PRIMARY KEY,
        created_at TIMESTAMP DEFAULT NOW(),
        customer_id INTEGER NOT NULL REFERENCES customers(id),
        amount INTEGER NOT NULL,
        status TEXT NOT NULL DEFAULT 'pending',
        issue_date DATE NOT NULL,
        due_date DATE NOT NULL
    );