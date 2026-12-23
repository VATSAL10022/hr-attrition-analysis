-- Q2. attrition by department, and each department's share of all leavers
SELECT
    Department,
    COUNT(*)                                            AS employees,
    SUM("Left")                                         AS left_company,
    ROUND(AVG("Left") * 100, 1)                         AS attrition_pct,
    ROUND(SUM("Left") * 100.0 / SUM(SUM("Left")) OVER (), 1) AS share_of_leavers_pct
FROM employees
GROUP BY Department
ORDER BY attrition_pct DESC;
