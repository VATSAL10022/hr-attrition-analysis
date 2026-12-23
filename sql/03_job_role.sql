-- Q3. which job roles lose the most people (ranked)
SELECT
    RANK() OVER (ORDER BY AVG("Left") DESC) AS rank,
    JobRole,
    COUNT(*)                                AS employees,
    SUM("Left")                             AS left_company,
    ROUND(AVG("Left") * 100, 1)             AS attrition_pct,
    ROUND(AVG(MonthlyIncome))               AS avg_monthly_income
FROM employees
GROUP BY JobRole
ORDER BY rank;
