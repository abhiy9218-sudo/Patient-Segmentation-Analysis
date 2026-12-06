# loading the dataset

import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

df = pd.read_csv(r"C:\Project_Dataset\MedicalHealthcare Industry\Patient Segmentation Analysis.csv")

print(df.head())
print(df.info())
print(df.describe())

# checking for null values 
print("--checking for null values --")
print(df.isnull().sum())

# Average charges by gender 
print("--Average charges by gender --")
print(df.groupby("sex")["charges"].mean())

# Average Charges by Smoker 
print("--Average Charges by Smoker--")
print(df.groupby("smoker")["charges"].mean())

# Create Age Group
print("--Age Group--")
df["Age_Group"] = pd.cut(
    df["age"],
    bins=[0,30,50,100],
    labels=["Young","Middle Age","Senior"]
)
print(df.Age_Group.value_counts())

# Create BMI Category
print("--BMI Category--")
df["BMI_Category"] = pd.cut(
    df["bmi"],
    bins=[0,18.5,25,30,100],
    labels=[
        "Underweight",
        "Normal",
        "Overweight",
        "Obese"
    ]
)
print(df.BMI_Category.value_counts())

# Age Group vs Charges
print("--Age Group vs Charges--")
sns.barplot(
x="Age_Group",
y="charges",
data=df
)
plt.show()

# Smoking Impact
sns.boxplot(
x="smoker",
y="charges",
data=df
)
plt.show()

# BMI vs Charges 
sns.scatterplot(
x="bmi",
y="charges",
hue="smoker",
data=df
)
plt.show()

# Region Analysis 
sns.barplot(
x="region",
y="charges",
data=df
)
plt.show()

