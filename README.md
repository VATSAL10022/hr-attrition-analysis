# HR Attrition Analysis

Why do employees leave? I used the IBM HR Attrition dataset (1,470 employees, 237 left) to find out which groups leave the most. I did the analysis in three tools: SQL, Excel and Power BI.

## Tools
- Python (pandas) for cleaning the data
- SQLite for the analysis queries
- Excel for pivot tables, a slicer and an employee lookup
- Power BI for the dashboard

## Dashboard

**Overview page**

![Overview](images/powerbi_overview.png)

**Drivers page**

![Drivers](images/powerbi_drivers.png)

## Key findings
- Overall attrition is **16.1%** (237 of 1,470).
- **Overtime** matters most: 30.5% of people who work overtime leave, compared with 10.4% of those who don't.
- **Overtime + Job Level 1** is the riskiest group, with 52.6% leaving. These are only 10.6% of staff (156 people) but 34.6% of all leavers.
- **Sales Representatives** have the highest attrition by role (39.8%), and Research Directors the lowest (2.5%).
- **Pay:** 29.3% leave in the lowest income band, against 10.3% in the highest. Leavers earned $4,787 a month on average, against $6,833 for people who stayed.
- **New joiners and young staff:** 29.8% leave within 0-2 years at the company, and 35.8% of 18-25 year olds leave.
- **Manager:** 32.3% of people with a new manager leave, against 12.6% of the rest.
- **Work-life balance:** 31.3% of people who rated it "Bad" left.

## What I would suggest to HR
1. Limit overtime for junior (Level 1) staff, since that group is half of the problem.
2. Review pay for the lowest income band, especially for Sales Reps and Lab Technicians.
3. Add better onboarding and a mentor for the first 2 years.
4. Support employees when their manager changes.

## Project structure
```
src/            download_data.py, clean_data.py, run_sql.py
sql/            9 queries (overview, department, job role, overtime, income, tenure/age, satisfaction, manager, high risk)
outputs/        query results as CSV
excel/          workbook with pivots, slicer and lookup
dashboard/      Power BI file (.pbix)
images/         screenshots
```

## How to run
```
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
python src/download_data.py
python src/clean_data.py
python src/run_sql.py
```
Open `dashboard/hr_attrition_dashboard.pbix` in Power BI Desktop to see the dashboard.

## Excel

![Excel summary](images/excel_summary.png)

![Excel pivots](images/excel_pivots.png)

## Data
IBM HR Analytics Employee Attrition dataset (fictional data made by IBM data scientists).
