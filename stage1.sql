-- =========================
-- USERS TABLE
-- =========================

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    age INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- CREDIT PRODUCTS TABLE
-- =========================

CREATE TABLE credit_products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    interest_rate NUMERIC,
    max_limit INT
);

-- =========================
-- APPLICATIONS TABLE
-- =========================

CREATE TABLE applications (
    app_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    product_id INT REFERENCES credit_products(product_id),
    amount INT,
    status VARCHAR(20) DEFAULT 'Pending'
);

-- =========================
-- TRANSACTION LOGS TABLE
-- =========================

CREATE TABLE transaction_logs (
    log_id SERIAL PRIMARY KEY,
    app_id INT,
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- SAMPLE DATA
-- =========================

INSERT INTO users (full_name, age)
VALUES
('Aibek', 25),
('Dana', 30),
('Rustem', 22);

INSERT INTO credit_products (name, interest_rate, max_limit)
VALUES
('Micro Loan', 10.5, 500000),
('Business Loan', 8.2, 2000000);

INSERT INTO applications (user_id, product_id, amount)
VALUES
(1, 1, 100000),
(2, 2, 500000),
(3, 1, 200000);

INSERT INTO transaction_logs (app_id, message)
VALUES
(1, 'Application created'),
(2, 'Application created');

-- =========================
-- PROCEDURE (APPROVE APPLICATION)
-- =========================

CREATE OR REPLACE FUNCTION sp_approve_application(app_id INT)
RETURNS VOID AS $$
BEGIN
    UPDATE applications
    SET status = 'Approved'
    WHERE applications.app_id = app_id;

    INSERT INTO transaction_logs (app_id, message)
    VALUES (app_id, 'Application Approved');
END;
$$ LANGUAGE plpgsql;

-- =========================
-- CALL PROCEDURE
-- =========================

SELECT sp_approve_application(1);