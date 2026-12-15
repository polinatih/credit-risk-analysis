-- 03_joins_and_subqueries.sql
-- JOIN, HAVING and subquery examples on the same data.

-- Helper table: a description for each loan grade.
DROP TABLE IF EXISTS grade_info;
CREATE TABLE grade_info (
    loan_grade  TEXT PRIMARY KEY,
    description TEXT
);
INSERT INTO grade_info (loan_grade, description) VALUES
    ('A', 'Best quality borrowers'),
    ('B', 'Good quality'),
    ('C', 'Average quality'),
    ('D', 'Below average'),
    ('E', 'Weak'),
    ('F', 'Very weak'),
    ('G', 'Worst quality');

-- Q1. JOIN: default rate by grade together with the grade description.
-- INNER JOIN keeps only grades that exist in both tables.
SELECT
    g.loan_grade,
    g.description,
    COUNT(*)                                AS loans,
    ROUND(100.0 * AVG(l.loan_status), 1)    AS default_rate_pct
FROM loans AS l
INNER JOIN grade_info AS g
        ON l.loan_grade = g.loan_grade
GROUP BY g.loan_grade, g.description
ORDER BY g.loan_grade;

-- Q2. LEFT JOIN: start from grade_info and keep every grade,
-- even one that has no loans (it would show 0 loans, not disappear).
SELECT
    g.loan_grade,
    COUNT(l.loan_status)                    AS loans
FROM grade_info AS g
LEFT JOIN loans AS l
       ON g.loan_grade = l.loan_grade
GROUP BY g.loan_grade
ORDER BY g.loan_grade;

-- Q3. HAVING: which purpose + home ownership groups are risky (more than 25% defaults)
-- and large enough to trust (at least 100 loans)?
-- WHERE filters rows before grouping, HAVING filters groups after grouping.
SELECT
    loan_intent,
    person_home_ownership,
    COUNT(*)                                AS loans,
    ROUND(100.0 * AVG(loan_status), 1)      AS default_rate_pct
FROM loans
GROUP BY loan_intent, person_home_ownership
HAVING COUNT(*) >= 100
   AND AVG(loan_status) > 0.25
ORDER BY default_rate_pct DESC;

-- Q4. Subquery: default rate of borrowers with income above the average.
SELECT
    COUNT(*)                                AS loans,
    ROUND(100.0 * AVG(loan_status), 1)      AS default_rate_pct
FROM loans
WHERE person_income > (SELECT AVG(person_income) FROM loans);

-- Q5. Subquery: grades whose default rate is above the overall default rate.
SELECT
    loan_grade,
    ROUND(100.0 * AVG(loan_status), 1)      AS default_rate_pct
FROM loans
GROUP BY loan_grade
HAVING AVG(loan_status) > (SELECT AVG(loan_status) FROM loans)
ORDER BY loan_grade;
