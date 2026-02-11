# SQL Layoffs Data Analysis
**Data Cleaning & Exploratory Analysis (Beginner Project – October 2024)**


---

## Project Overview
This project demonstrates the use of SQL to clean, prepare, and analyze a real-world company layoffs dataset.  
The work was completed in **October 2024** during my early learning phase in data analysis, with a focus on understanding how businesses use data to make informed decisions.

The project follows a realistic analytics workflow:
1. Cleaning raw, inconsistent data
2. Preparing the dataset for analysis
3. Exploring trends and patterns that are relevant to business stakeholders

---

## Business Context
Companies, investors, and policymakers often analyze layoff data to:
- Understand workforce trends
- Assess industry stability
- Identify high-risk sectors or regions
- Evaluate the impact of funding, company stage, and time on layoffs

This project answers business-driven questions such as:
- Which companies and industries recorded the highest layoffs?
- How layoffs vary across countries and company stages
- How layoffs trend over time
- Which companies experienced the most significant workforce reductions by year

---

## Tools Used
- **SQL (MySQL)**
- **Visual Studio Code**
- **Git & GitHub**

---

## Data Cleaning Process
The data cleaning phase focused on improving data quality and reliability:

1. Created a working copy of the original dataset
2. Identified duplicate records using `ROW_NUMBER()`
3. Removed duplicates using a helper column
4. Standardized text fields (company and industry names)
5. Handled null values in percentage fields
6. Removed temporary columns used for cleaning

This ensured the dataset was consistent and suitable for analysis.

---

## Exploratory Data Analysis (EDA)
After cleaning, SQL was used to explore and summarize the data from a business perspective:

- Identified maximum layoffs and layoff percentages
- Analyzed layoffs by:
  - Company
  - Industry
  - Country
  - Company stage
- Evaluated funding levels in relation to layoffs
- Analyzed layoff trends across time
- Calculated rolling totals to observe cumulative layoff patterns
- Ranked companies by total layoffs per year using window functions

---

## SQL Concepts Demonstrated
- `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`
- Aggregate functions (`SUM`, `MAX`, `MIN`)
- Window functions (`ROW_NUMBER`, `DENSE_RANK`, rolling totals)
- Common Table Expressions (CTEs)
- Date and string manipulation
- Data standardization and null handling
- Business-focused analytical queries

---
### Top Companies by Layoffs
The table below shows the companies with the highest layoffs in the dataset:

![Top Companies by Layoffs](images/top_layoffs.png)

## Key Insights
Through exploratory analysis of the company layoffs dataset, several notable trends were uncovered across industries, company stages, and geographies.  

- **Post-IPO companies experienced some of the largest layoffs**, suggesting that workforce reductions can occur even in mature, publicly listed companies. For example, Airbnb (United States, Post-IPO) recorded 916 layoffs, Atlassian (Australia, Post-IPO) 500, and SiriusXM (United States, Post-IPO) 750.  

- **Real market companies faced significant layoffs globally**, highlighting the impact of operational scaling and market challenges. Notable examples include Loft (Brazil, 385 layoffs), Lendi (Australia, 200), and Alerzo (Nigeria, 400).  

- **Industry-specific patterns** were observed:  
  - Education sector layoffs included UpGrad (India, 120) and MasterClass (United States, 79).  
  - Media companies varied widely, from smaller reductions at CNET (18) to larger cuts at SiriusXM (750).  
  - Healthcare and fitness sectors generally had fewer layoffs, reflecting relative stability.  

- **Company stage influences layoffs**, but workforce reductions occurred across all stages including Acquired, Series-stage, and Post-IPO companies, demonstrating that layoffs are not limited to early-stage startups.  

- **Global perspective**: Layoffs occurred across multiple countries, indicating that workforce adjustments are a common challenge worldwide, influenced by both local and global economic conditions.  

> **These are just some of the insights discovered in the dataset. Additional analyses, including trends over time, rolling totals, and cross-industry comparisons, reveal even more patterns that demonstrate how layoffs are impacted by business stage, industry, and geography.**


These insights illustrate an ability to **translate SQL queries into actionable business observations**, reflecting both technical SQL skills and an understanding of real-world company dynamics.


---

## What I Learned
- How to clean and prepare messy real-world data using SQL
- How to think beyond queries and ask **business-relevant questions**
- How to structure SQL scripts for clarity and readability
- How exploratory analysis supports strategic business decisions

---

## Project Note
This project reflects my **beginner stage in data analysis (October 2024)** and demonstrates my foundational understanding of:
- Business thinking
- Data cleaning
- SQL-based exploratory analysis

It also represents the starting point of my growth into more advanced data analytics projects.
