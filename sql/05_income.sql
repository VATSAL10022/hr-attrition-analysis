-- Q5. attrition by salary band, and how much leavers earned vs people who stayed
SELECT
    IncomeBand,
    MIN(MonthlyIncome)                                         AS min_income,
    MAX(MonthlyIncome)                                         AS max_income,
    COUNT(*)                                                   AS employees,
    ROUND(AVG("Left") * 100, 1)                                AS attrition_pct,
    ROUND(AVG(CASE WHEN "Left" = 1 THEN MonthlyIncome END))    AS avg_income_left,
    ROUND(AVG(CASE WHEN "Left" = 0 THEN MonthlyIncome END))    AS avg_income_stayed
FROM employees
GROUP BY IncomeBand
ORDER BY min_income;
