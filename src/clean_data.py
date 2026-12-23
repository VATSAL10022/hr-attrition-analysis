# cleans the raw hr data and saves it as csv, excel (for pivots) and sqlite (for the sql part)
import os
import sqlite3

import pandas as pd

df = pd.read_csv("data/raw/hr_attrition.csv", encoding="utf-8-sig")
print(df.shape, "| missing:", df.isna().sum().sum(), "| duplicates:", df.duplicated().sum())

# same value for every employee, so they tell us nothing
df = df.drop(columns=["EmployeeCount", "Over18", "StandardHours"])

# survey answers are stored as 1-4, change them to words so charts are readable
levels = {1: "Low", 2: "Medium", 3: "High", 4: "Very High"}
for col in ["EnvironmentSatisfaction", "JobSatisfaction", "RelationshipSatisfaction", "JobInvolvement"]:
    df[col] = df[col].map(levels)
df["WorkLifeBalance"] = df["WorkLifeBalance"].map({1: "Bad", 2: "Good", 3: "Better", 4: "Best"})
df["Education"] = df["Education"].map({1: "Below College", 2: "College", 3: "Bachelor", 4: "Master", 5: "Doctor"})
df["PerformanceRating"] = df["PerformanceRating"].map({3: "Excellent", 4: "Outstanding"})

# 1/0 column, so the average of it is the attrition rate
df["Left"] = (df["Attrition"] == "Yes").astype(int)

# groups for age, salary and years at the company
df["AgeBand"] = pd.cut(df["Age"], [17, 25, 35, 45, 60], labels=["18-25", "26-35", "36-45", "46-60"]).astype(str)
df["IncomeBand"] = pd.qcut(df["MonthlyIncome"], 4, labels=["Low", "Medium", "High", "Very High"]).astype(str)
df["TenureBand"] = pd.cut(df["YearsAtCompany"], [-1, 2, 5, 10, 40],
                          labels=["0-2 yrs", "3-5 yrs", "6-10 yrs", "10+ yrs"]).astype(str)

os.makedirs("data/processed", exist_ok=True)
df.to_csv("data/processed/hr_clean.csv", index=False)
df.to_excel("data/processed/hr_clean.xlsx", index=False, sheet_name="employees")
with sqlite3.connect("data/hr.db") as con:
    df.to_sql("employees", con, if_exists="replace", index=False)

print(len(df), "employees saved |", df["Left"].sum(), "left |", f"attrition rate {df['Left'].mean():.1%}")
