DROP TABLE IF EXISTS TRANSACTIONS;
DROP TABLE IF EXISTS WALLETS;

CREATE TABLE WALLETS (
    wallet_id INT PRIMARY KEY,
    customer_id INT UNIQUE, 
    balance DECIMAL(18,2) NOT NULL DEFAULT 0,
    
    CONSTRAINT fk_wallet_customer 
    FOREIGN KEY (customer_id) REFERENCES CUSTOMERS(customer_id),
    
    CONSTRAINT check_balance 
    CHECK (balance >= 0)
);

CREATE TABLE TRANSACTIONS (
    transaction_id INT PRIMARY KEY,
    wallet_id INT NOT NULL,
    type VARCHAR(20) NOT NULL,
    amount DECIMAL(18,2) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'PENDING',
    
    CONSTRAINT fk_transaction_wallet 
    FOREIGN KEY (wallet_id) REFERENCES WALLETS(wallet_id),
    
    CONSTRAINT check_amount 
    CHECK (amount > 0),
    
    CONSTRAINT check_type 
    CHECK (type IN ('DEPOSIT', 'WITHDRAW', 'PAYMENT')),
    
    CONSTRAINT check_status 
    CHECK (status IN ('PENDING', 'SUCCESS', 'FAILED'))
);

SELECT * FROM WALLETS; 
SELECT * FROM TRANSACTIONS; 