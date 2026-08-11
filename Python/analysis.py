# ======================================================
# Lamborghini Sales Analysis Project
# Author: SUJANA PALURU
# ======================================================

# ======================================================
# BUSINESS UNDERSTANDING
# ======================================================

# Company:
# Lamborghini

# Business Objective:
# Analyze Lamborghini sales data to identify
# customer preferences,
# sales trends,
# regional demand,
# revenue drivers,
# pricing strategy,
# and business opportunities.

# Business Goal:
# Help management improve revenue,
# optimize production,
# improve dealership planning,
# and support business decisions.

# ======================================================
# Import Libraries
# ======================================================

import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# ======================================================
# Load Clean Dataset
# ======================================================

df = pd.read_excel("../Dataset/Lamborghini_Sales_Cleaned.xlsx")

# ======================================================
# Create Revenue Column
# ======================================================

df["Revenue"] = df["Base Price (USD)"] * df["Sales Volume"]

# ======================================================
# DATA VALIDATION
# ======================================================

print("=" * 50)
print("DATA VALIDATION")
print("=" * 50)

print("\nShape")
print(df.shape)

print("\nColumns")
print(df.columns)

print("\nData Types")
print(df.dtypes)

print("\nMissing Values")
print(df.isnull().sum())

print("\nDuplicate Rows")
print(df.duplicated().sum())

print("\nStatistical Summary")
print(df.describe())

print("\nModels")
print(df["Model"].unique())

print("\nRegions")
print(df["Region"].unique())

print("\nFuel Types")
print(df["Fuel Type"].unique())

print("\nTurbo")
print(df["Turbo (Yes/No)"].unique())

# ======================================================
# EXPLORATORY DATA ANALYSIS (EDA)
# ======================================================

print("\n" + "="*50)
print("1. Sales by Model")
print("="*50)

sales_by_model = (
    df.groupby("Model")["Sales Volume"]
    .sum()
    .sort_values(ascending=False)
)

print(sales_by_model)

# ------------------------------------------------------

print("\n" + "="*50)
print("2. Sales by Region")
print("="*50)

sales_by_region = (
    df.groupby("Region")["Sales Volume"]
    .sum()
    .sort_values(ascending=False)
)

print(sales_by_region)

# ------------------------------------------------------

print("\n" + "="*50)
print("3. Sales by Year")
print("="*50)

sales_by_year = (
    df.groupby("Year")["Sales Volume"]
    .sum()
    .sort_values()
)

print(sales_by_year)

# ------------------------------------------------------

print("\n" + "="*50)
print("4. Revenue by Model")
print("="*50)

revenue_model = (
    df.groupby("Model")["Revenue"]
    .sum()
    .sort_values(ascending=False)
)

print(revenue_model)

# ------------------------------------------------------

print("\n" + "="*50)
print("5. Sales by Fuel Type")
print("="*50)

fuel_sales = (
    df.groupby("Fuel Type")["Sales Volume"]
    .sum()
)

print(fuel_sales)

# ------------------------------------------------------

print("\n" + "="*50)
print("6. Average Horsepower")
print("="*50)

horsepower = (
    df.groupby("Model")["Horsepower"]
    .mean()
    .sort_values(ascending=False)
)

print(horsepower)

# ------------------------------------------------------

print("\n" + "="*50)
print("7. Average Base Price")
print("="*50)

price = (
    df.groupby("Model")["Base Price (USD)"]
    .mean()
    .sort_values(ascending=False)
)

print(price)

# ------------------------------------------------------

print("\n" + "="*50)
print("8. Sales by Color")
print("="*50)

color_sales = (
    df.groupby("Color")["Sales Volume"]
    .sum()
    .sort_values(ascending=False)
)

print(color_sales)

# ------------------------------------------------------

print("\n" + "="*50)
print("9. Color Ranking")
print("="*50)

for i, (color, sales) in enumerate(color_sales.items(), start=1):
    print(f"{i}. {color} : {sales}")

# ------------------------------------------------------

print("\n" + "="*50)
print("10. Horsepower vs Sales Correlation")
print("="*50)

hp_corr = df["Horsepower"].corr(df["Sales Volume"])

print(round(hp_corr,3))

# ------------------------------------------------------

print("\n" + "="*50)
print("11. Price vs Sales Correlation")
print("="*50)

price_corr = df["Base Price (USD)"].corr(df["Sales Volume"])

print(round(price_corr,3))

# ------------------------------------------------------

print("\n" + "="*50)
print("12. Best Selling Color by Year")
print("="*50)

year_color = (
    df.groupby(["Year","Color"])["Sales Volume"]
    .sum()
    .reset_index()
)

best_color = year_color.loc[
    year_color.groupby("Year")["Sales Volume"].idxmax()
]

print(best_color)

# ------------------------------------------------------

print("\n" + "="*50)
print("13. Region vs Model")
print("="*50)

region_model = df.pivot_table(
    values="Sales Volume",
    index="Region",
    columns="Model",
    aggfunc="sum",
    fill_value=0
)

print(region_model)

# ------------------------------------------------------

print("\n" + "="*50)
print("14. Revenue by Region")
print("="*50)

revenue_region = (
    df.groupby("Region")["Revenue"]
    .sum()
    .sort_values(ascending=False)
)

print(revenue_region)

# ------------------------------------------------------

print("\n" + "="*50)
print("15. Top 10 Revenue Records")
print("="*50)

top10 = (
    df.sort_values(
        by="Revenue",
        ascending=False
    )
    .head(10)
)

print(top10)

# ------------------------------------------------------

print("\n" + "="*50)
print("16. Average Sales by Fuel Type")
print("="*50)

avg_sales = (
    df.groupby("Fuel Type")["Sales Volume"]
    .mean()
)

print(avg_sales)

# ------------------------------------------------------

print("\n" + "="*50)
print("17. Yearly Growth Rate")
print("="*50)

year_sales = (
    df.groupby("Year")["Sales Volume"]
    .sum()
)

growth = year_sales.pct_change() * 100

print(growth.round(2))

# ======================================================
# VISUALIZATIONS
# ======================================================

# Sales by Model

plt.figure(figsize=(10,6))
plt.bar(sales_by_model.index, sales_by_model.values)
plt.title("Sales Volume by Lamborghini Model")
plt.xlabel("Model")
plt.ylabel("Sales Volume")
plt.xticks(rotation=30)
plt.grid(axis="y", linestyle="--", alpha=0.4)
plt.show()

# Revenue by Model

plt.figure(figsize=(10,6))
plt.bar(revenue_model.index, revenue_model.values)
plt.title("Revenue by Lamborghini Model")
plt.xlabel("Model")
plt.ylabel("Revenue (USD)")
plt.xticks(rotation=30)
plt.grid(axis="y", linestyle="--", alpha=0.4)
plt.show()

# Sales by Region

plt.figure(figsize=(8,5))
plt.bar(sales_by_region.index, sales_by_region.values)
plt.title("Sales by Region")
plt.xlabel("Region")
plt.ylabel("Sales Volume")
plt.grid(axis="y", linestyle="--", alpha=0.4)
plt.show()

# Sales by Color

plt.figure(figsize=(10,5))
plt.bar(color_sales.index, color_sales.values)
plt.title("Sales by Color")
plt.xlabel("Color")
plt.ylabel("Sales Volume")
plt.xticks(rotation=30)
plt.grid(axis="y", linestyle="--", alpha=0.4)
plt.show()

# Horsepower vs Sales

plt.figure(figsize=(8,5))
plt.scatter(df["Horsepower"], df["Sales Volume"])
plt.title("Horsepower vs Sales Volume")
plt.xlabel("Horsepower")
plt.ylabel("Sales Volume")
plt.grid(True)
plt.show()

# Price vs Sales

plt.figure(figsize=(8,5))
plt.scatter(df["Base Price (USD)"], df["Sales Volume"])
plt.title("Price vs Sales Volume")
plt.xlabel("Base Price (USD)")
plt.ylabel("Sales Volume")
plt.grid(True)
plt.show()

print("\nAnalysis Completed Successfully.")

print("\n" + "="*60)
print("BUSINESS QUESTION 1")
print("Which Lamborghini model should receive higher production?")
print("="*60)

model_sales = (
    df.groupby("Model")["Sales Volume"]
      .sum()
      .sort_values(ascending=False)
)

print(model_sales)

plt.figure(figsize=(10,6))

plt.bar(
    model_sales.index,
    model_sales.values
)

plt.title("Total Sales by Lamborghini Model")

plt.xlabel("Model")

plt.ylabel("Sales Volume")

plt.xticks(rotation=30)

plt.grid(axis="y",linestyle="--",alpha=0.4)

plt.show()

top_model = model_sales.idxmax()

print("\nBusiness Insight")

print(f"{top_model} is the best-selling Lamborghini model.")

print("\nRecommendation")

print(f"""
Increase production capacity for {top_model}.

Ensure dealerships maintain higher inventory.

Allocate larger marketing budgets to this model.

Launch additional variants to maximize revenue.
""")

print("\nExpected Business Impact")

print("""
• Higher customer satisfaction

• Reduced waiting time

• Increased annual revenue

• Better inventory planning
""")

print("\n" + "="*60)
print("BUSINESS QUESTION 2")
print("Which region has the highest demand?")
print("="*60)

region_sales = (
    df.groupby("Region")["Sales Volume"]
      .sum()
      .sort_values(ascending=False)
)

print(region_sales)

plt.figure(figsize=(8,5))

plt.bar(
    region_sales.index,
    region_sales.values
)

plt.title("Total Sales by Region")

plt.xlabel("Region")

plt.ylabel("Sales Volume")

plt.grid(axis="y", linestyle="--", alpha=0.4)

plt.show()

top_region = region_sales.idxmax()

print("\nBusiness Insight")

print(f"{top_region} has the highest customer demand.")

print("\nRecommendation")

print(f"""
Increase dealership presence in {top_region}.

Allocate more marketing budget.

Increase inventory availability.

Improve customer experience programs.
""")

print("\nExpected Business Impact")

print("""
• Higher regional revenue

• Better customer satisfaction

• Reduced delivery time

• Increased market share
""")

print("\n" + "="*60)
print("BUSINESS QUESTION 3")
print("Which colors are most preferred by customers?")
print("="*60)

color_sales = (
    df.groupby("Color")["Sales Volume"]
      .sum()
      .sort_values(ascending=False)
)

print(color_sales)

plt.figure(figsize=(10,5))

plt.bar(
    color_sales.index,
    color_sales.values
)

plt.title("Customer Color Preference")

plt.xlabel("Color")

plt.ylabel("Sales Volume")

plt.xticks(rotation=30)

plt.grid(axis="y", linestyle="--", alpha=0.4)

plt.show()

top_color = color_sales.idxmax()

print("\nBusiness Insight")

print(f"{top_color} is the most preferred color among customers.")

print("\nRecommendation")

print(f"""
Increase production of {top_color} vehicles.

Keep sufficient inventory.

Offer premium customization while focusing production
on high-demand colors.
""")

print("\nExpected Business Impact")

print("""
• Faster inventory turnover

• Better production planning

• Reduced manufacturing waste

• Higher customer satisfaction
""")

print("\n" + "="*60)
print("BUSINESS QUESTION 4")
print("Which model generates the highest revenue?")
print("="*60)

revenue_model = (
    df.groupby("Model")["Revenue"]
      .sum()
      .sort_values(ascending=False)
)

print(revenue_model)

plt.figure(figsize=(10,6))

plt.bar(
    revenue_model.index,
    revenue_model.values
)

plt.title("Revenue by Lamborghini Model")

plt.xlabel("Model")

plt.ylabel("Revenue (USD)")

plt.xticks(rotation=30)

plt.grid(axis="y", linestyle="--", alpha=0.4)

plt.show()

top_revenue = revenue_model.idxmax()

print("\nBusiness Insight")

print(f"{top_revenue} generates the highest total revenue.")

print("\nRecommendation")

print(f"""
Increase investment in {top_revenue}.

Continue product innovation.

Launch premium editions.

Maintain strong dealership inventory.
""")

print("\nExpected Business Impact")

print("""
• Higher company revenue

• Better return on investment

• Stronger premium brand positioning

• Increased profitability
""")

print("\n" + "="*60)
print("BUSINESS QUESTION 5")
print("Which fuel type has the highest demand?")
print("="*60)

fuel_sales = (
    df.groupby("Fuel Type")["Sales Volume"]
      .sum()
      .sort_values(ascending=False)
)

print(fuel_sales)

plt.figure(figsize=(7,5))

plt.bar(
    fuel_sales.index,
    fuel_sales.values
)

plt.title("Sales by Fuel Type")

plt.xlabel("Fuel Type")

plt.ylabel("Sales Volume")

plt.grid(axis="y", linestyle="--", alpha=0.4)

plt.show()

top_fuel = fuel_sales.idxmax()

print("\nBusiness Insight")

print(f"{top_fuel} is the most preferred fuel technology.")

print("\nRecommendation")

print(f"""
Continue investing in {top_fuel} technology.

Increase R&D investment.

Expand future product lineup based on market demand.
""")

print("\nExpected Business Impact")

print("""
• Better long-term competitiveness

• Improved customer satisfaction

• Stronger innovation strategy

• Higher future sales
""")
