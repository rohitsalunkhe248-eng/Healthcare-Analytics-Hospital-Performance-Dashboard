# 🏥 Healthcare Analytics & Hospital Performance Dashboard

An end-to-end data analytics project that analyzes hospital admissions, revenue, patient outcomes and doctor performance using **MySQL**, **Excel** and **Power BI**.

## 📌 Project Overview

Hospital management needs clear answers to questions like: *How many patients are we admitting? Where is revenue lost? Which specialties and diagnoses drive readmissions? How satisfied are patients?*

This project turns raw admission records into an interactive Power BI dashboard that answers those questions.

## 🎯 Business Objectives

- Track total admissions, patients and doctor workload
- Monitor revenue: total charges, net paid and waived amounts
- Measure 30-day readmission rate and average length of stay
- Understand patient satisfaction across admission types and specialties
- Identify top diagnoses and busiest doctors

## 🗂️ Dataset

| Table | Type | Rows | Description |
|---|---|---|---|
| `Fact_Admissions` | Fact | 9,000 | Admissions, diagnoses, charges, satisfaction, readmission |
| `Dim_Patients` | Dimension | 3,500 | Gender, age, insurance provider |
| `Dim_Doctors` | Dimension | 50 | Doctor name and specialty |

- **Period covered:** January – December 2025
- **Admission types:** Emergency, Elective, Urgent, Trauma
- **Specialties:** Neurology, General Surgery, Orthopedics, Internal Medicine, Pulmonology, Cardiology
- **Insurance providers:** Medicare, Medicaid, Blue Cross, Cigna, Aetna, Self-Pay

> Note: this is a sample / synthetic dataset used for learning and portfolio purposes. It contains no real patient information.

## 🛠️ Tools & Technologies

- **MySQL**: data validation, joins and exploratory queries
- **Excel**: data cleaning and preparation
- **Power BI**: data modeling, DAX measures and dashboard design

## 🔄 Project Workflow

1. **Data collection** – Fact and dimension tables prepared as CSV files
2. **Data cleaning** – Fixed formats, checked missing values and duplicates (Excel + SQL)
3. **SQL analysis** – Row counts, null checks, duplicate checks, joins and aggregations
4. **Data modeling** – Star schema in Power BI (one fact table, two dimensions)
5. **Dashboard creation** – KPIs, charts and slicers for interactive analysis

## 🧮 SQL Highlights

The script in [sql/Healthcare Analytics & Hospital Performance Dashboard.sql](sql/Healthcare%20Analytics%20%26%20Hospital%20Performance%20Dashboard.sql) covers:

- Table row counts and sample previews
- Missing-value and duplicate `Encounter_ID` checks
- Patient gender distribution
- Top 10 doctors by admissions
- `INNER JOIN` / `LEFT JOIN` across fact and dimension tables
- Admissions per patient

## 📊 Key Metrics (KPIs)

| Metric | Value |
|---|---|
| Total admissions | 9,000 |
| Total charges | ≈ $147.4M |
| Net paid | ≈ $115.9M |
| Waived amount | ≈ $31.5M |
| Average length of stay | ≈ 4.0 days |
| Avg. patient satisfaction | ≈ 3.6 / 5 |
| 30-day readmission rate | ≈ 18.1% |

## 💡 Key Insights

*(Update these after reviewing your final dashboard.)*

- Which admission type has the highest readmission rate?
- Which specialty generates the most revenue?
- Which insurance provider has the highest waived amount?

## 🚀 How to Use This Project

1. **Clone the repository**
   ```bash
   git clone https://github.com/rohitsalunkhe248-eng/Healthcare-Analytics-Hospital-Performance-Dashboard.git
   ```
2. **Open the dashboard:** open `powerbi/Healthcare_Analytics.pbix` in [Power BI Desktop](https://powerbi.microsoft.com/desktop/) (free).
3. **Refresh data source paths** if Power BI asks: *Home → Transform data → Data source settings*, then point to the CSV files in `data/raw_or_csv/`.
4. **Run the SQL (optional):** import the CSVs into MySQL, then run `sql/healthcare_analytics_queries.sql`.

## 📁 Repository Structure

```
├── data/
│   ├── raw_or_csv/   # Fact and dimension CSV files
│   └── cleaned/      # Cleaned Excel workbook
├── sql/              # SQL queries
├── powerbi/          # Power BI (.pbix) file
├── images/           # Dashboard screenshots
└── README.md
```

## 🔮 Future Improvements

- Add predictive analysis for readmission risk
- Add cost-per-diagnosis analysis
- Publish the report to Power BI Service

## 👤 Author

**Rohit Salunkhe**
Aspiring Data Analyst | SQL | Power BI | Advanced Excel | Python | Data Visualization | Business Intelligence

[LinkedIn](https://www.linkedin.com/in/rohit-salunkhe-40424b369/) · [GitHub](https://github.com/rohitsalunkhe248-eng)

⭐ If you found this project useful, please give it a star!
