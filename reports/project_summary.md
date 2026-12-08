# India Tech Job Market & Skills Demand Analysis

## 1. Project Overview

This project analyses an India-focused technology job listings dataset to understand job role demand, city-wise job distribution, fresher-friendly opportunities, work modes, salary information, and in-demand technical skills.

A special focus is given to Hyderabad to understand its technology job market and opportunities for entry-level candidates.

## 2. Project Objectives

- Identify the most frequently listed technology job roles in India.
- Compare job listing distribution across cities.
- Analyse fresher-friendly opportunities.
- Understand work mode distribution (On-site, Hybrid, Remote).
- Explore disclosed salary information.
- Identify frequently mentioned technology skills.
- Examine Hyderabad-specific job market patterns.

## 3. Tools and Technologies

- **Python:** Pandas, NumPy, Matplotlib, Seaborn
- **SQL:** MySQL
- **Microsoft Excel:** PivotTables, PivotCharts, slicers, dashboard
- **Power BI:** DAX measures, KPI cards, interactive reports
- **GitHub:** Version control and project presentation

## 4. Dataset Information

- Dataset: India Tech Job Market 2026
- Source: [Kaggle – India Tech Job Market 2026](https://www.kaggle.com/datasets/shree0910/india-tech-job-market-2026-23k-records)
- Total records analysed: 23,201
- Original columns: 32
- Additional cleaned city column: `primary_city_clean`
- Missing job URLs: 53
- Duplicate records: 0

The dataset's `scraped_at` field contains the same date, **10 June 2025**, for all records. Therefore, this analysis represents the supplied dataset snapshot and should not be interpreted as a live or complete 2026 job market report.

## 5. Data Cleaning and Preparation

Python and Pandas were used to:

- Inspect the dataset structure and data types.
- Check missing values and duplicate records.
- Standardise city names.
- Create a cleaned city column.
- Prepare salary midpoint values for analysis.
- Extract and organise job skills for analysis.
- Export processed datasets for SQL, Excel, and Power BI.

The original records were preserved during cleaning.

## 6. Key Findings

### India Job Market

- Total job listings analysed: **23,201**
- Fresher-friendly listings: **4,182 (18.03%)**
- Average disclosed salary midpoint: **15.33 LPA**

The average salary calculation excludes records with zero or unavailable salary midpoint values.

### Popular Job Roles

Some of the most frequently listed roles were:

| Job Role | Listings |
|---|---:|
| Data Engineer | 861 |
| Business Analyst | 847 |
| Data Scientist | 535 |
| Data Analyst | 412 |
| Senior Data Engineer | 246 |
| Python Developer | 246 |

### City-wise Distribution

The cities with the highest listing counts included:

- Mumbai: 3,382
- Bangalore: 2,830
- Chennai: 2,717
- Pune: 2,692
- Noida: 2,585

Hyderabad had **539 listings** after city-name standardisation.

### Hyderabad Job Market

- Total listings: **539**
- Fresher-friendly listings: **38 (7.05%)**
- Work mode — On-site: **316 (58.63%)**
- Work mode — Hybrid: **223 (41.37%)**
- Average disclosed salary midpoint: **19.82 LPA**
- Median disclosed salary midpoint: **20 LPA**

The Hyderabad salary figures include different experience levels and must not be interpreted as fresher salary expectations.

### Technology Skills

Frequently mentioned skills included:

- Python
- Data Analysis
- Machine Learning
- SQL
- Analytical Skills
- Business Analysis
- AI
- Automation
- Computer Science
- Analytics

The Power BI Skills Demand page uses a summary of the **top 15 skills**. Its total of 33,787 represents mentions across those 15 skills only, not all skill mentions in the dataset.

## 7. Dashboard Deliverables

The project includes three Power BI report pages:

1. **Market Overview** – Overall job listings, popular roles, city distribution, fresher opportunities, work modes, and top skills.
2. **Hyderabad Focus** – Hyderabad job listings, fresher opportunities, salary information, work modes, and popular roles.
3. **Skills Demand** – Top technology skills and their job listing counts.

An Excel dashboard was also developed with KPI cards, PivotCharts, PivotTables, and interactive slicers.

## 8. Important Data Limitations

- The dataset is a snapshot, not a live job vacancy feed.
- All records have a scrape date of 10 June 2025, despite the dataset title mentioning 2026.
- Job listing counts represent records in the supplied dataset, not independently verified active vacancies.
- Salary analysis includes only records with disclosed salary midpoint values.
- Salary averages include multiple experience levels.
- The Power BI skills page uses a top-15 summary rather than the complete detailed skills dataset.
- Skill labels and job titles may contain variations that affect grouping and counting.

## 9. Conclusion

This project demonstrates an end-to-end data analytics workflow, from raw data inspection and cleaning to SQL analysis, Excel dashboards, and Power BI reporting.

The analysis highlights the demand for data-related roles and technical skills across India while providing a focused view of Hyderabad's job market.

It also demonstrates practical skills in data preparation, exploratory analysis, querying, visualisation, and communicating business insights.

## 10. Project Structure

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