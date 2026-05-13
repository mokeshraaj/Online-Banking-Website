CREATE DATABASE IF NOT EXISTS online_banking;
USE online_banking;

CREATE TABLE IF NOT EXISTS users (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    full_name    VARCHAR(100) NOT NULL,
    email        VARCHAR(100) NOT NULL UNIQUE,
    phone        VARCHAR(15),
    password     VARCHAR(255) NOT NULL,
    role         ENUM('USER','ADMIN') DEFAULT 'USER',
    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active    BOOLEAN DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS accounts (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    user_id        INT NOT NULL,
    account_number VARCHAR(12) NOT NULL UNIQUE,
    account_type   ENUM('SAVINGS','CURRENT','FIXED_DEPOSIT') DEFAULT 'SAVINGS',
    balance        DECIMAL(15,2) DEFAULT 0.00,
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active      BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS transactions (
    id               INT AUTO_INCREMENT PRIMARY KEY,
    from_account_id  INT,
    to_account_id    INT,
    transaction_type ENUM('DEPOSIT','WITHDRAWAL','TRANSFER','BILL_PAYMENT') NOT NULL,
    amount           DECIMAL(15,2) NOT NULL,
    description      VARCHAR(255),
    status           ENUM('SUCCESS','FAILED','PENDING') DEFAULT 'SUCCESS',
    created_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (from_account_id) REFERENCES accounts(id),
    FOREIGN KEY (to_account_id) REFERENCES accounts(id)
);

CREATE TABLE IF NOT EXISTS beneficiaries (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    user_id        INT NOT NULL,
    name           VARCHAR(100) NOT NULL,
    account_number VARCHAR(12) NOT NULL,
    bank_name      VARCHAR(100),
    added_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Demo admin (password: Admin@123)
INSERT IGNORE INTO users (full_name, email, phone, password, role)
VALUES ('Admin', 'admin@bank.com', '9999999999',
        '$2a$12$PtKGFPFOfGmFwGKHVFv9qeDDM3nJFDkDGiVQLv7k8..WfPFerO2Ku', 'ADMIN');

-- Demo user (password: User@123)
INSERT IGNORE INTO users (full_name, email, phone, password, role)
VALUES ('Demo User', 'user@bank.com', '9876543210',
        '$2a$12$PtKGFPFOfGmFwGKHVFv9qeDDM3nJFDkDGiVQLv7k8..WfPFerO2Ku', 'USER');