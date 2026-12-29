# Credit Card Fraud Detection & Risk Analytics

An end-to-end Data Analytics project focused on identifying fraud patterns, understanding transaction behaviour, and generating business insights using Python, MySQL, Excel, and Power BI.

## 1. Project Overview

Credit card fraud creates financial risks for banks, payment providers, and customers. This project analyzes a large credit card transaction dataset to identify fraud trends, high-risk transaction patterns, and factors associated with fraudulent transactions.

The project follows an end-to-end data analytics workflow, from data cleaning and feature engineering to SQL analysis and interactive dashboard development.

## 2. Project Objectives

- Analyze fraudulent and legitimate transactions.
- Identify high-risk transaction categories and time periods.
- Understand the relationship between transaction amount and fraud.
- Analyze customer and transaction behaviour.
- Create an interactive Power BI dashboard.
- Generate actionable business insights from data.

## 3. Tools & Technologies Used

| Tool | Purpose |
|---|---|
| Python | Data cleaning, EDA and feature engineering |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical operations |
| Matplotlib & Seaborn | Data visualization |
| MySQL | SQL queries and business analysis |
| Excel | Data review and analysis |
| Power BI | Interactive dashboard and reporting |
| DAX | KPI calculations and measures |
| Jupyter Notebook | Python analysis environment |
| GitHub | Project documentation and version control |

## 4. Dataset Information

**Dataset:** Credit Card Transactions Fraud Detection Dataset  
**Source:** Kaggle

- Total Transactions: 1,852,394
- Fraud Transactions: 9,651
- Legitimate Transactions: 1,842,743
- Overall Fraud Rate: 0.52%
- Training Records: 1,296,675
- Testing Records: 555,719

[Download Project Dataset](https://drive.google.com/drive/folders/1O_mIF2dJnBtT6sZrOTyuB01R700aEv2b?usp=drive_link)

## 5. Project Workflow

1. **Data Understanding:** Examined dataset structure, columns, data types and transaction records.
2. **Data Cleaning:** Checked missing values, duplicate records and removed the unnecessary `Unnamed: 0` column.
3. **Data Transformation:** Converted date and time columns into appropriate formats.
4. **Feature Engineering:** Created additional analytical features to understand transaction patterns.
5. **Exploratory Data Analysis:** Analyzed fraud trends across transaction categories, hours, days, months and transaction amounts.
6. **SQL Analysis:** Used MySQL to perform business-focused queries and extract insights.
7. **Dashboard Development:** Created an interactive Power BI dashboard with KPIs, charts and slicers.

## 6. Feature Engineering

The following features were created to improve the analysis:

| Feature | Description |
|---|---|
| transaction_hour | Hour of the transaction |
| transaction_day | Day of the transaction |
| transaction_month | Month of the transaction |
| customer_age | Customer age at transaction time |
| distance_km | Distance between customer and merchant |
| amount_category | Low, Medium, High and Very High transaction amount groups |
| age_group | Customer age segments |
| distance_category | Distance-based transaction groups |
| year_month | Monthly analysis period |
| day_of_week | Day-wise transaction analysis |
| dataset_type | Training or Testing dataset |

These features helped analyze transaction behaviour from different perspectives.

## 7. Power BI Dashboard

The interactive dashboard contains KPI cards, fraud analysis charts and slicers to explore transaction patterns.

### Full Dashboard

![Complete Credit Card Fraud Detection Dashboard](Images/Dashboard_Images/01_Full_Dashboard.png)

### KPI Cards

![Dashboard KPI Cards](Images/Dashboard_Images/02_KPI_Cards.png)

The dashboard tracks:
- Total Transactions
- Fraud Transactions
- Fraud Rate
- Total Fraud Amount
- Total Transaction Amount

### Dashboard Filters / Slicers

![Dashboard Slicers](Images/Dashboard_Images/03_Dashboard_Slicers.png)

Interactive filters allow analysis by:
- Transaction Category
- Transaction Month
- Time Group
- Amount Group
- Day of Week

### Day-Wise Fraud Analysis

![Day Wise Fraud Analysis](Images/Dashboard_Images/04_Day_Wise_Fraud_Analysis.png)

**Insight:** Thursday and Friday recorded a higher fraud rate of approximately 0.64%, compared with Monday at approximately 0.40%.

### Transaction Amount vs Fraud

![Transaction Amount vs Fraud](Images/Dashboard_Images/05_Transaction_Amount_vs_Fraud.png)

**Insight:** Fraud-labelled transactions had a higher average transaction amount (531.32) than legitimate transactions (67.67).

### Hour-Wise Fraud Trend

![Hour Wise Fraud Trend](Images/Dashboard_Images/06_Hour_Wise_Fraud_Trend.png)

**Insight:** Late-night hours showed higher fraud rates. The highest rates were observed around 10 PM (2.60%) and 11 PM (2.55%) in the combined dataset.

### Category-Wise Fraud Rate

![Category Wise Fraud Rate](Images/Dashboard_Images/07_Category_Wise_Fraud_Rate.png)

**Insight:** Shopping-related online transactions showed higher fraud rates. Shopping_net recorded approximately 1.59%, followed by misc_net at 1.30%.

### Monthly Fraud Trend

![Monthly Fraud Trend](Images/Dashboard_Images/08_Monthly_Fraud_Trend.png)

**Insight:** February 2019 recorded the highest monthly fraud rate at approximately 1.04%, while December 2020 recorded the lowest at approximately 0.18%.

### Fraud vs Legitimate Transaction Amount

![Fraud vs Legitimate Transaction Amount](Images/Dashboard_Images/09_Fraud_vs_Legitimate_Transaction_Amount.png)

**Insight:** Fraud-labelled transactions accounted for 5,121,413.29 in transaction value, compared with 124,663,918.72 for legitimate transactions.

### Key Business Insights

![Key Business Insights](Images/Dashboard_Images/10_Key_Business_Insights.png)

**Key findings:**
- Overall fraud rate was approximately 0.52%.
- Very High and High amount groups together contained approximately 75.79% of fraud-labelled transactions.
- Shopping_net, misc_net and grocery_pos showed comparatively higher fraud rates.
- Late-night transaction hours showed higher fraud rates.
- Fraud-labelled transactions had substantially higher average transaction amounts.

## 8. SQL Analysis

MySQL was used to perform business-oriented analysis, including:

- Total and fraudulent transaction analysis.
- Fraud percentage calculation.
- Category-wise fraud analysis.
- Hour-wise and day-wise fraud trends.
- Monthly fraud analysis.
- Transaction amount comparisons.
- High-value transaction analysis.
- Customer and merchant-level transaction analysis.

SQL queries and the SQL analysis report are included in the project repository.

## 9. Key Business Takeaways

1. **Transaction Amount:** Higher transaction amount groups showed a stronger association with fraud labels.
2. **Transaction Timing:** Late-night hours deserve additional monitoring in further risk analysis.
3. **Transaction Category:** Online shopping categories showed comparatively higher fraud rates.
4. **Business Monitoring:** Category, amount and transaction timing can be useful signals for further investigation.

These are analytical observations, not confirmed fraud rules. They should be validated before being used in real-world transaction blocking decisions.

## 10. Project Folder Structure

```text
Credit-Card-Fraud-Detection-Risk-Analytics/
│
├── Data/
│   ├── Raw/
│   └── Processed/
│
├── Python/
│   ├── Notebooks/
│   └── Scripts/
│
├── SQL/
│
├── Excel/
│
├── PowerBI/
│
├── Reports/
│
├── Images/
│   └── Dashboard_Images/
│
├── README.md
└── .gitignore
```

## 11. Project Files & Dashboard

**Power BI Dashboard (.pbix):**

[Open Power BI Dashboard](https://drive.google.com/file/d/1TDKiP77tXc_URJVFopS28CtiNwL-LVyU/view?usp=drive_link)

**Project Dataset:**

[Access Dataset Folder](https://drive.google.com/drive/folders/1O_mIF2dJnBtT6sZrOTyuB01R700aEv2b?usp=drive_link)

## 12. Limitations

- This project focuses on historical transaction data analysis.
- Fraud labels are analyzed as provided in the Kaggle dataset.
- The project does not include a deployed machine learning model or real-time fraud detection system.
- Fraud-labelled transaction value should not be interpreted as confirmed financial loss.
- Observed patterns require further validation before operational use.

## 13. Author

**Mohd Azeem**  
Aspiring Data Analyst

Skills: Python | SQL | Excel | Power BI | Data Cleaning | EDA | Data Visualization | Business Analysis

[Connect with me on LinkedIn](https://www.linkedin.com/in/mohd-azeem-597a55230/)

---

*This project demonstrates an end-to-end Data Analytics workflow using real-world-style transaction analysis and business-focused insights.*
