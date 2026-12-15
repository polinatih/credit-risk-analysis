-- 02_risk_analysis.sql
-- Business questions from the README, answered in SQL.
-- loan_status = 1 means default, so AVG(loan_status) is the default rate.

-- Q1. What share of loans default?
SELECT
    COUNT(*)                                AS loans,
    ROUND(100.0 * AVG(loan_status), 1)      AS default_rate_pct
FROM loans;

-- Q2. How does risk depend on the loan grade (A-G)?
SELECT
    loan_grade,
    COUNT(*)                                AS loans,
    ROUND(100.0 * AVG(loan_status), 1)      AS default_rate_pct
FROM loans
GROUP BY loan_grade
ORDER BY loan_grade;

-- Q3. Which loan purposes are the riskiest?
SELECT
    loan_intent,
    COUNT(*)                                AS loans,
    ROUND(100.0 * AVG(loan_status), 1)      AS default_rate_pct
FROM loans
GROUP BY loan_intent
ORDER BY default_rate_pct DESC;

-- Q4. Does home ownership matter?
SELECT
    person_home_ownership,
    COUNT(*)                                AS loans,
    ROUND(100.0 * AVG(loan_status), 1)      AS default_rate_pct
FROM loans
GROUP BY person_home_ownership
ORDER BY default_rate_pct DESC;

-- Q5. How does income affect default? (income groups with CASE WHEN)
-- Group edges are inclusive on the upper side (same as pd.cut in the notebook).
SELECT
    CASE
        WHEN person_income <= 30000 THEN '1. low (up to 30k)'
        WHEN person_income <= 60000 THEN '2. mid (30-60k)'
        WHEN person_income <= 100000 THEN '3. high (60-100k)'
        ELSE                             '4. very high (over 100k)'
    END                                     AS income_group,
    COUNT(*)                                AS loans,
    ROUND(100.0 * AVG(loan_status), 1)      AS default_rate_pct
FROM loans
GROUP BY income_group
ORDER BY income_group;

-- Q6. How does the loan size relative to income affect default?
SELECT
    CASE
        WHEN loan_percent_income <= 0.10 THEN '1. up to 10%'
        WHEN loan_percent_income <= 0.20 THEN '2. 10-20%'
        WHEN loan_percent_income <= 0.30 THEN '3. 20-30%'
        ELSE                                 '4. over 30%'
    END                                     AS loan_to_income,
    COUNT(*)                                AS loans,
    ROUND(100.0 * AVG(loan_status), 1)      AS default_rate_pct
FROM loans
GROUP BY loan_to_income
ORDER BY loan_to_income;

-- Q7. How does the interest rate relate to default?
SELECT
    CASE
        WHEN loan_int_rate <= 8  THEN '1. up to 8%'
        WHEN loan_int_rate <= 12 THEN '2. 8-12%'
        WHEN loan_int_rate <= 16 THEN '3. 12-16%'
        ELSE                         '4. over 16%'
    END                                     AS rate_group,
    COUNT(*)                                AS loans,
    ROUND(100.0 * AVG(loan_status), 1)      AS default_rate_pct
FROM loans
GROUP BY rate_group
ORDER BY rate_group;

-- Q8. Do borrowers with a previous default repeat it?
SELECT
    cb_person_default_on_file               AS had_default_before,
    COUNT(*)                                AS loans,
    ROUND(100.0 * AVG(loan_status), 1)      AS default_rate_pct
FROM loans
GROUP BY cb_person_default_on_file;
