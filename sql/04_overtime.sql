-- Q4. does overtime make people leave? split by job level too
SELECT
    JobLevel,
    OverTime,
    COUNT(*)                    AS employees,
    ROUND(AVG("Left") * 100, 1) AS attrition_pct
FROM employees
GROUP BY JobLevel, OverTime
ORDER BY JobLevel, OverTime;
