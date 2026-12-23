-- Q7. attrition by survey answers (job satisfaction, environment, work-life balance)
SELECT 'Job satisfaction' AS survey, JobSatisfaction AS answer, COUNT(*) AS employees, ROUND(AVG("Left") * 100, 1) AS attrition_pct
FROM employees GROUP BY JobSatisfaction
UNION ALL
SELECT 'Environment satisfaction', EnvironmentSatisfaction, COUNT(*), ROUND(AVG("Left") * 100, 1)
FROM employees GROUP BY EnvironmentSatisfaction
UNION ALL
SELECT 'Work-life balance', WorkLifeBalance, COUNT(*), ROUND(AVG("Left") * 100, 1)
FROM employees GROUP BY WorkLifeBalance
ORDER BY survey, attrition_pct DESC;
