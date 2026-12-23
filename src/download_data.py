# downloads the IBM HR attrition dataset (1,470 employees) into data/raw
import os
import urllib.request

URL = "https://raw.githubusercontent.com/IBM/employee-attrition-aif360/master/data/emp_attrition.csv"

os.makedirs("data/raw", exist_ok=True)
urllib.request.urlretrieve(URL, "data/raw/hr_attrition.csv")
print("saved data/raw/hr_attrition.csv")
