# India Tech Job Market & Skills Demand Analysis

An end-to-end Data Analytics project exploring technology job listings, popular roles, fresher-friendly opportunities, salary information, and in-demand skills across India, with a special focus on Hyderabad.

## Project Overview

The goal of this project is to analyse an India-focused technology job listings dataset and extract useful insights about the technology employment market.

The project follows a complete data analytics workflow using Python, SQL, Excel, and Power BI.

## Objectives

- Analyse the most in-demand technology job roles.
- Identify cities with the highest job listing counts.
- Examine fresher-friendly opportunities.
- Understand work mode distribution.
- Analyse disclosed salary information.
- Identify frequently mentioned technical skills.
- Explore Hyderabad's technology job market.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and exploratory data analysis |
| Pandas & NumPy | Data manipulation |
| Matplotlib & Seaborn | Data visualisation |
| MySQL | Data storage and analytical queries |
| Microsoft Excel | PivotTables, PivotCharts, slicers and dashboard |
| Power BI | Interactive dashboards and DAX measures |
| GitHub | Project version control and presentation |

## Dataset

**Dataset:** [India Tech Job Market 2026 – Kaggle](https://www.kaggle.com/datasets/shree0910/india-tech-job-market-2026-23k-records)

- Records analysed: 23,201
- Original columns: 32
- Additional cleaned city column: `primary_city_clean`
- Missing job URLs: 53
- Duplicate records: 0

**Important:** All records contain a scrape date of 10 June 2025. The dataset is a snapshot and does not represent live vacancies or a complete 2026 job market.

The raw dataset is not included in this repository.

## Key Findings

### India Overview

| Metric | Result |
|---|---:|
| Total job listings | 23,201 |
| Fresher-friendly listings | 4,182 |
| Fresher-friendly percentage | 18.03% |
| Average disclosed salary midpoint | 15.33 LPA |

### Top Job Roles

| Job Role | Listings |
|---|---:|
| Data Engineer | 861 |
| Business Analyst | 847 |
| Data Scientist | 535 |
| Data Analyst | 412 |
| Senior Data Engineer | 246 |
| Python Developer | 246 |

### Hyderabad Overview

| Metric | Result |
|---|---:|
| Total job listings | 539 |
| Fresher-friendly listings | 38 |
| Fresher-friendly percentage | 7.05% |
| On-site listings | 316 |
| Hybrid listings | 223 |
| Average disclosed salary midpoint | 19.82 LPA |
| Median disclosed salary midpoint | 20 LPA |

Hyderabad salary statistics include multiple experience levels and should not be interpreted as fresher salary expectations.

### Top Technology Skills

Frequently mentioned skills include:

- Python
- Data Analysis
- Machine Learning
- SQL
- Analytical Skills
- Business Analysis
- AI
- Automation
- Analytics

The Power BI Skills Demand page displays a top-15 skills summary. Its total of 33,787 represents mentions across those 15 skills only.

## Project Workflow

1. **Python:** Inspected, cleaned, standardised, and explored the dataset.
2. **SQL:** Imported the cleaned data into MySQL and wrote 25 analytical queries.
3. **Excel:** Created PivotTables, PivotCharts, KPI cards, and an interactive dashboard with slicers.
4. **Power BI:** Built a three-page interactive report using DAX measures and visualisations.
5. **Reporting:** Documented findings and data limitations.

## Power BI Dashboard

The report contains three pages:

### 1. Market Overview

![Market Overview](screenshots/01_Market_Overview.png)

### 2. Hyderabad Focus

![Hyderabad Focus](screenshots/02_Hyderabad_Focus.png)

### 3. Skills Demand

![Skills Demand](screenshots/03_Skills_Demand.png)

## Repository Structure

```text
DataAnalystProject/
├── data/
│   ├── raw/
│   └── processed/
├── notebooks/
├── sql/
├── excel/
├── powerbi/
├── screenshots/
└── reports/
    └── project_summary.md
```

## Data Limitations

- Dataset records are not independently verified active vacancies.
- All records have the same scrape date: 10 June 2025.
- Salary analysis excludes records with zero or unavailable salary midpoint values.
- Salary averages include different experience levels.
- The skills dashboard uses a top-15 summary, not the complete skills dataset.

## Conclusion

This project demonstrates an end-to-end data analytics workflow involving data cleaning, exploratory data analysis, SQL querying, Excel reporting, and Power BI dashboard development.

It provides insights into India's technology job listings and explores Hyderabad's job market, while highlighting frequently mentioned technical skills and fresher-friendly opportunities.

---

**Project Category:** Data Analytics  
**Tools:** Python | MySQL | Excel | Power BI  
**Focus:** India Technology Job Market | Hyderabad