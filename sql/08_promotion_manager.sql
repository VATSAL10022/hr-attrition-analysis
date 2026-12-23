-- Q8. does waiting long for a promotion or changing managers matter?
WITH groups AS (
    SELECT
        "Left",
        CASE WHEN YearsSinceLastPromotion = 0 THEN 'Promoted this year'
             WHEN YearsSinceLastPromotion <= 3 THEN '1-3 yrs'
             ELSE '4+ yrs' END AS since_promotion,
        CASE WHEN YearsWithCurrManager = 0 THEN 'New manager (<1 yr)'
             WHEN YearsWithCurrManager <= 3 THEN '1-3 yrs'
             ELSE '4+ yrs' END AS with_manager
    FROM employees
)
SELECT 'Years since promotion' AS grouping, since_promotion AS band, COUNT(*) AS employees, ROUND(AVG("Left") * 100, 1) AS attrition_pct
FROM groups GROUP BY since_promotion
UNION ALL
SELECT 'Years with manager', with_manager, COUNT(*), ROUND(AVG("Left") * 100, 1)
FROM groups GROUP BY with_manager
ORDER BY grouping, attrition_pct DESC;
