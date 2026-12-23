-- Q9. high risk group: entry level (job level 1) employees who work overtime
-- how big is it, and what share of all leavers does it cover?
WITH flagged AS (
    SELECT
        *,
        CASE WHEN OverTime = 'Yes' AND JobLevel = 1 THEN 'Entry level + overtime'
             ELSE 'Everyone else' END AS risk_group
    FROM employees
)
SELECT
    risk_group,
    COUNT(*)                                                 AS employees,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1)       AS share_of_staff_pct,
    SUM("Left")                                              AS left_company,
    ROUND(AVG("Left") * 100, 1)                              AS attrition_pct,
    ROUND(SUM("Left") * 100.0 / SUM(SUM("Left")) OVER (), 1) AS share_of_leavers_pct
FROM flagged
GROUP BY risk_group;
