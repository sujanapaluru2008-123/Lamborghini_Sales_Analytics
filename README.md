# Lamborghini Sales Analytics

> **Portfolio Project | Data Analytics | Business Intelligence**

An end-to-end data analytics project using **Excel, SQL, Python, and Power BI** to analyze Lamborghini sales performance across models, regions, fuel types, colors, pricing, and vehicle characteristics.

The project focuses on transforming raw sales data into **business questions, analytical insights, and data-driven recommendations**.

---

## ⭐ Project Highlights

- Analyzed Lamborghini sales data from 2020–2025
- Cleaned and prepared the dataset using Excel
- Performed business analysis using SQL/MySQL
- Conducted exploratory analysis using Python
- Built a two-page interactive Power BI dashboard
- Developed KPI cards, interactive slicers, dynamic titles, tooltips, navigation, and reset functionality
- Generated business findings and data-driven recommendations

---

## 📌 Project Overview

This project analyzes Lamborghini sales data from **2020–2025** to understand model performance, revenue distribution, regional performance, and product-level sales patterns.

The analysis combines data cleaning, SQL-based business analysis, Python exploratory analysis, and an interactive Power BI dashboard.

The objective is not only to visualize the data, but to identify meaningful patterns that could support business decision-making.

---

## 🎯 Business Problem

Luxury automotive companies operate in a high-value and competitive market where understanding product performance, regional demand, and customer preferences can support better decision-making.

This project explores the available sales data to answer key business questions related to:

- Model performance
- Revenue generation
- Regional performance
- Fuel-type preferences
- Color-wise sales
- Horsepower
- Pricing
- Relationships between vehicle characteristics and sales

> **Note:** This project is based on the available dataset and is intended for analytical and portfolio purposes. The findings should not be interpreted as official Lamborghini business data or actual company strategy.

---

## ❓ Business Questions

The analysis was designed around the following business questions:

### Model & Revenue Performance
1. Which Lamborghini models generate the highest sales?
2. Which models generate the highest revenue?

### Regional & Product Performance
3. Which regions contribute the most revenue?
4. Which fuel types have the highest sales?
5. Which vehicle colors have the highest sales?

### Vehicle Characteristics
6. How does average horsepower vary across models?
7. What observable relationships exist between price, horsepower,
   revenue, and sales performance?

The answers to these questions are explored through the interactive Power BI dashboard and supporting SQL and Python analysis included in this repository.

These questions were selected to move the analysis beyond simple reporting and toward **business interpretation and decision support**.

---

# 📊 Dataset

The dataset contains Lamborghini sales information covering **2020–2025**.

### Key fields used

| Category | Variables |
|---|---|
| Product | Model, Color, Fuel Type |
| Sales | Sales Volume, Revenue |
| Vehicle | Horsepower |
| Pricing | Price |
| Geography | Region |
| Time | Year |

The dataset was cleaned and prepared before being used for SQL, Python, and Power BI analysis.

> **Dataset Disclaimer:** This is a portfolio analysis based on the available dataset and does not represent official Lamborghini sales or financial data.

---

# 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| **Excel** | Data cleaning and preparation |
| **SQL / MySQL** | Data querying and business analysis |
| **Python** | Exploratory data analysis |
| **Pandas** | Data manipulation and analysis |
| **Matplotlib** | Data visualization |
| **Power BI** | Interactive dashboard and business insights |
| **Git & GitHub** | Version control and project documentation |

---

# 🔄 Analysis Workflow

```text
Raw Dataset
     ↓
Data Cleaning & Preparation
     ↓
SQL Business Analysis
     ↓
Python Exploratory Data Analysis
     ↓
Power BI Dashboard Development
     ↓
Business Insights
     ↓
Recommendations

```
---

# 📊 Power BI Dashboard

The Power BI solution contains two pages:

Sales Overview
Business Insights

## 1. Sales Overview

The first page provides a high-level view of overall sales performance.

### Key Performance Indicators

- Total Sales
- Revenue
- Average Sales
- Average Horsepower
- Total Models
- Total Regions

### Visual Analysis

- Sales by Model
- Horsepower by Model
- Revenue by Region
- Sales by Fuel Type
- Sales by Color
- Revenue by Model

![Sales Overview](Screenshots/Dashboard.png)

## 2. Business Insights

The second page focuses on deeper analysis rather than only reporting totals.

### Analysis Included

- Revenue by Model
- Average Horsepower by Model
- Price vs Sales
- Average Horsepower vs Revenue
- Key Findings
- Business Recommendations

![Business Insights](Screenshots/Insights.png)

---

# 🔍 Key Findings

The analysis produced several notable patterns.

1. Model Performance

- Urus and Huracan are among the stronger-performing models in terms of sales and revenue within the analyzed dataset.

- This suggests that model-level performance should be considered when evaluating product focus and demand.

2. Regional Performance

- Americas and EMEA represent important revenue-generating regions in the dataset.

- Regional performance can therefore be considered when evaluating market-level opportunities.

3. Fuel Type

- Gasoline vehicles account for a larger share of recorded sales than hybrid vehicles in the analyzed data.

- However, this should be interpreted as a pattern within the dataset rather than evidence of long-term market preference.

4. Horsepower vs Sales

- Higher horsepower does not consistently correspond to higher sales across the analyzed models.

- This indicates that horsepower alone is not sufficient to explain sales performance.

- Other factors such as model, price, region, fuel type, and customer preferences should also be considered.

5. Color Performance

- Sales vary across vehicle colors, suggesting that color preference may be a useful dimension for understanding product-level demand.

---

# 💡 Business Recommendations

Based on the patterns identified in the analysis:

1. Focus on High-Performing Models

- Continue monitoring strong-performing models such as Urus and Huracan and investigate the factors contributing to their performance.

2. Investigate Lower-Performing Models

- Analyze weaker-performing models further to understand whether differences are related to pricing, regional demand, product positioning, or    customer preferences.

3. Monitor Color-Level Demand

- Use color-wise sales patterns as an additional input when evaluating product configurations and potential inventory decisions.

4. Track Hybrid Adoption

- Continue monitoring hybrid sales trends before making broader conclusions about electrified vehicle demand.

5. Avoid Single-Factor Decision Making

- Horsepower should not be treated as a standalone predictor of sales. A stronger analysis would combine price, model, region, fuel type, and vehicle characteristics.

- These recommendations are intended as analytical suggestions based on the available dataset, not as actual Lamborghini business recommendations. Real-world business decisions would require additional information such as profit margins, production costs, inventory levels, customer demographics, market share, competitor data, and detailed customer behavior.

---

## 📁 Project Structure

```text
Lamborghini_Sales_Analytics/
│
├── Dataset/
│   └── Sales dataset
│
├── SQL/
│   └── SQL analysis queries
│
├── Python/
│   ├── analysis.ipynb
│   └── analysis.py
│
├── Power BI/
│   └── Power BI dashboard
│
├── Screenshots/
│   ├── Dashboard.png
│   └── Insights.png
│
└── README.md
```

## 🧠 Skills Demonstrated

### Data Analysis
- Data cleaning
- Exploratory data analysis
- Business question formulation
- Pattern identification
- Insight generation
- Data interpretation

### Technical Skills
- SQL
- MySQL
- Python
- Pandas
- Matplotlib
- Excel
- Power BI

### Business & Visualization
- KPI development
- Interactive dashboard design
- Data storytelling
- Business recommendations
- Translating analytical findings into actionable insights

### Development Workflow
- Git
- GitHub
- Version control
- Repository organization
- Project documentation

---

## ⚠️ Analysis Limitations

This analysis is limited to the variables available in the dataset.

The dataset does not provide information such as:

- Profit margins
- Production costs
- Inventory levels
- Customer demographics
- Marketing expenditure
- Competitor sales
- Market share
- Customer purchase behavior

Therefore, the findings describe patterns within the available data and should not be treated as causal conclusions or official business strategy.

---

# 🚀 Future Improvements

The current project focuses primarily on descriptive and exploratory analytics.

Future improvements could include:

- Profit and profit-margin analysis
- Customer segmentation
- Sales forecasting
- Model-level profitability analysis
- More detailed regional analysis
- Predictive sales modeling
- Integration of external market and competitor data
- Customer demographic analysis
- Inventory and demand analysis

---

# 📌 Key Takeaway

This project demonstrates an end-to-end analytics workflow:

Data → SQL → Python → Power BI → Insights → Recommendations

The main objective was not simply to build a dashboard, but to use data to:

- Define relevant business questions
- Analyze sales patterns
- Build interactive visualizations
- Identify meaningful insights
- Translate findings into data-driven recommendations

This project helped strengthen my practical understanding of data cleaning, SQL analysis, Python EDA, Power BI visualization, and business-oriented data storytelling.

---

# 👩‍💻 Author

Sujana Paluru

AI & Data Science Student

Interested in Data Analytics, AI/ML, Python, SQL, Power BI, and Data Visualization.

---