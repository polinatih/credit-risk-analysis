-- 01_data_quality_checks.sql
-- Database: SQLite, table `loans` (cleaned data, 27,837 rows).
-- Goal: make sure the data is loaded correctly before any analysis.

-- Q1. How many rows are in the table?
SELECT COUNT(*) AS total_rows
FROM loans;

-- Q2. Are there missing values in the columns that had gaps before cleaning?
SELECT
    SUM(person_emp_length IS NULL) AS missing_emp_length,
    SUM(loan_int_rate IS NULL)     AS missing_int_rate,
    SUM(person_income IS NULL)     AS missing_income
FROM loans;

-- Q3. Do the minimum and maximum values look realistic?
SELECT
    MIN(person_age)      AS min_age,
    MAX(person_age)      AS max_age,
    MIN(person_income)   AS min_income,
    MAX(person_income)   AS max_income,
    MIN(person_emp_length) AS min_emp_length,
    MAX(person_emp_length) AS max_emp_length,
    MIN(loan_int_rate)   AS min_rate,
    MAX(loan_int_rate)   AS max_rate
FROM loans;

-- Q4. How are the two outcomes distributed (0 = repaid, 1 = default)?
SELECT
    loan_status,
    COUNT(*) AS loans
FROM loans
GROUP BY loan_status;

-- Q5. Which categories exist in the text columns?
SELECT DISTINCT loan_grade FROM loans ORDER BY loan_grade;
SELECT DISTINCT person_home_ownership FROM loans;
SELECT DISTINCT loan_intent FROM loans;
