-- Q1. headline numbers: how many people left and what the attrition rate is
SELECT
    COUNT(*)                          AS employees,
    SUM("Left")                       AS left_company,
    ROUND(AVG("Left") * 100, 1)       AS attrition_pct,
    ROUND(AVG(MonthlyIncome))         AS avg_monthly_income,
    ROUND(AVG(YearsAtCompany), 1)     AS avg_years_at_company
FROM employees;
