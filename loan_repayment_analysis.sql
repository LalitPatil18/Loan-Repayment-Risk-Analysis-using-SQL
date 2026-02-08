-- Create & Use Database
CREATE DATABASE IF NOT EXISTS bank_loan;
USE bank_loan;

-- Create Tables
-- 1.Customers Table
CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100),
    age INT,
    annual_income INT,
    city VARCHAR(50)
);

-- 2. Credit Score Table
CREATE TABLE credit_score (
    customer_id VARCHAR(10),
    credit_score INT,
    score_band VARCHAR(20),
    PRIMARY KEY (customer_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 3.Loans Table
CREATE TABLE loans (
    loan_id VARCHAR(10) PRIMARY KEY,
    customer_id VARCHAR(10),
    loan_type VARCHAR(50),
    loan_amount DECIMAL(12,2),
    loan_status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 4.Repayments Table
CREATE TABLE repayments (
    repayment_id INT AUTO_INCREMENT PRIMARY KEY,
    loan_id VARCHAR(10),
    due_date DATE,
    paid_date DATE,
    payment_status VARCHAR(20),
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);

-- Check Tables
SHOW TABLES;

-- Verify Records
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM credit_score;
SELECT COUNT(*) FROM loans;
SELECT COUNT(*) FROM repayments;

-- Check Result 
SELECT * FROM customer
LIMIT 20;

SELECT * FROM credit_score
LIMIT 20;

SELECT * FROM loans
LIMIT 20;

SELECT * FROM repayments
LIMIT 20;


-- FINAL ANALYTICAL QUERIES (PROJECT QUERIES) --

-- 1.Total Loans & Default Rate
-- Business question: How healthy is the overall loan portfolio?

SELECT
    COUNT(*) AS total_loans,
    SUM(CASE WHEN LOWER(loan_status) = 'default' THEN 1 ELSE 0 END) AS default_loans,
    ROUND(
        100.0 * SUM(CASE WHEN LOWER(loan_status) = 'default' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS default_rate_percent
FROM loans;


-- 2. Default Rate by Loan Type
-- Business question: Which loan products are riskier?

SELECT
    loan_type,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN LOWER(loan_status) = 'default' THEN 1 ELSE 0 END) AS default_loans,
    ROUND(
        100.0 * SUM(CASE WHEN LOWER(loan_status) = 'default' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS default_rate_percent
FROM loans
GROUP BY loan_type;


-- 3. Total Default Exposure
-- Business question: How much loan amount is exposed to default risk?

SELECT
    SUM(loan_amount) AS default_exposure
FROM loans
WHERE LOWER(loan_status) = 'default';


-- 4.Default by Credit Score Band
-- Business question: Does credit score impact default?

SELECT
    cs.score_band,
    COUNT(l.loan_id) AS total_loans,
    SUM(CASE WHEN LOWER(l.loan_status) = 'default' THEN 1 ELSE 0 END) AS default_loans
FROM credit_score cs
JOIN loans l ON cs.customer_id = l.customer_id
GROUP BY cs.score_band;

-- 5.Income Group vs Default Risk
-- Business question: Are low-income customers more risky?

SELECT
    CASE
        WHEN annual_income < 400000 THEN 'Low Income'
        WHEN annual_income BETWEEN 400000 AND 700000 THEN 'Medium Income'
        ELSE 'High Income'
    END AS income_group,
    COUNT(l.loan_id) AS total_loans,
    SUM(CASE WHEN LOWER(l.loan_status) = 'default' THEN 1 ELSE 0 END) AS default_loans
FROM customers c
JOIN loans l ON c.customer_id = l.customer_id
GROUP BY income_group;


-- 6. Loans with High Delay Frequency
-- Business question: Which loans show repayment stress?

SELECT
    loan_id,
    COUNT(*) AS delayed_emi_count
FROM repayments
WHERE payment_status = 'Delayed'
GROUP BY loan_id
HAVING COUNT(*) >= 3
ORDER BY delayed_emi_count DESC;

-- 7. Average Delay Days per Loan
-- Business question: Which loans are under stress based on delay duration?-- 

SELECT
    loan_id,
    AVG(
        CASE
            WHEN DATEDIFF(paid_date, due_date) > 0
            THEN DATEDIFF(paid_date, due_date)
        END
    ) AS avg_delay_days
FROM repayments
WHERE payment_status = 'Delayed'
GROUP BY loan_id;


-- 8. Customers with Frequent Delays
-- Business question: Which customers delay most often?

SELECT
    c.customer_id,
    COUNT(*) AS delayed_emi_count
FROM customers c
JOIN loans l ON c.customer_id = l.customer_id
JOIN repayments r ON l.loan_id = r.loan_id
WHERE r.payment_status = 'Delayed'
GROUP BY c.customer_id
ORDER BY delayed_emi_count DESC
LIMIT 10;


-- 9. City-wise Default Exposure
-- Business question: Which cities contribute most to default exposure?

SELECT
    c.city,
    SUM(l.loan_amount) AS default_exposure
FROM customers c
JOIN loans l ON c.customer_id = l.customer_id
WHERE LOWER(l.loan_status) = 'default'
GROUP BY c.city
ORDER BY default_exposure DESC;


-- 10. Simple Risk Segmentation (FINAL QUERY)
-- Business question: Which customers should be classified as high, medium, or low risk?

SELECT
    c.customer_id,
    cs.credit_score,
    COUNT(CASE WHEN r.payment_status = 'Delayed' THEN 1 END) AS delayed_emi_count,
    CASE
        WHEN cs.credit_score < 600 
             AND COUNT(CASE WHEN r.payment_status = 'Delayed' THEN 1 END) >= 10
        THEN 'High Risk'
        WHEN cs.credit_score BETWEEN 600 AND 699 
             AND COUNT(CASE WHEN r.payment_status = 'Delayed' THEN 1 END) >= 5
        THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS risk_category
FROM customers c
JOIN credit_score cs ON c.customer_id = cs.customer_id
JOIN loans l ON c.customer_id = l.customer_id
LEFT JOIN repayments r ON l.loan_id = r.loan_id
GROUP BY c.customer_id, cs.credit_score
ORDER BY delayed_emi_count DESC;