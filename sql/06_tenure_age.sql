-- Q6. are new joiners and young employees more likely to leave?
SELECT 'Tenure' AS grouping, TenureBand AS band, MIN(YearsAtCompany) AS band_start,
       COUNT(*) AS employees, ROUND(AVG("Left") * 100, 1) AS attrition_pct
FROM employees GROUP BY TenureBand
UNION ALL
SELECT 'Age', AgeBand, MIN(Age), COUNT(*), ROUND(AVG("Left") * 100, 1)
FROM employees GROUP BY AgeBand
ORDER BY grouping, band_start;
