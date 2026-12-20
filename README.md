# ✈️ Aviation Flight Performance Analysis

### SQL Data Analytics Project | MySQL

## 📌 Project Overview

Aviation Flight Performance Analysis is a data analytics project developed using **MySQL** to explore U.S. airline operations and flight performance from January 2018 to July 2022.

The project analyzes approximately **29.19 million flight records** to identify patterns in flight volume, airline performance, arrival delays, cancellations, diversions, and route-level operations.

The primary objective is to transform large-scale flight data into meaningful insights using SQL queries and relational database analysis.

## 🎯 Project Objectives

- Analyze yearly flight volume and operational trends.
- Identify airlines with the highest average arrival delays.
- Compare airline cancellation rates.
- Identify routes with high arrival delay rates.
- Analyze airline diversion patterns.
- Examine monthly cancellation trends.
- Calculate year-over-year flight volume changes.
- Rank the top five on-time airlines for each year.

## 📊 Dataset Information

- **Dataset:** Flight Delay Dataset (2018–2022)
- **Source:** [Kaggle – Flight Delay Dataset](https://www.kaggle.com/datasets/robikscube/flight-delay-dataset-20182022)
- **Time Period:** January 2018 – July 2022
- **Records Analyzed:** Approximately 29.19 million
- **Included in Repository:** Airlines.csv

The five yearly Parquet files are not included in this repository because they exceed GitHub's regular file upload limit. They can be downloaded from the original Kaggle dataset.

## 🗄️ Database Design

The project uses a relational database named `Flight_Operations_Intelligence`.

It consists of five main analysis tables:

| Table | Description |
|---|---|
| `Flights` | Main fact table containing flight-level information |
| `Flight_Dates` | Flight date and calendar information |
| `Marketing_Airlines` | Marketing airline details |
| `Operating_Airlines` | Operating airline details |
| `Airports` | Airport information |

A staging table was also used for initial data import and preparation.

The database structure and table relationships are represented in the ER diagram included in this repository.

## 🔍 SQL Analysis

The project addresses eight major business questions:

1. **Year-wise Flight Volume:** Analyze the number of flights across different years.
2. **Average Arrival Delay:** Identify airlines with the highest average arrival delays.
3. **Cancellation Rate:** Compare cancellation rates among airlines.
4. **Route Delay Analysis:** Identify routes with the highest arrival delay rates.
5. **Airline Diversions:** Find airlines with the highest number of diverted flights.
6. **Monthly Cancellation Trends:** Examine monthly cancellation patterns.
7. **Year-over-Year Analysis:** Evaluate changes in flight volume across years.
8. **On-Time Airline Ranking:** Identify the top five airlines based on on-time arrival performance for each year.

## ⚙️ SQL Concepts & Techniques

- Database and Table Creation
- Data Import and Data Cleaning
- Data Validation and Profiling
- Joins and Aggregate Functions
- GROUP BY and HAVING
- Subqueries
- Common Table Expressions (CTEs)
- Views
- Window Functions
- ROW_NUMBER() and PARTITION BY
- Stored Procedures
- CASE Statements

## 💡 Key Insights

- Analyzed approximately 29.19 million flight records covering multiple years.
- Identified variations in flight volume and airline operations over time.
- Compared airline cancellation and diversion patterns.
- Evaluated arrival delay performance across airlines and routes.
- Ranked airlines annually based on on-time arrival percentages.

## 🛠️ Tools & Technologies

- **Database:** MySQL
- **IDE:** MySQL Workbench
- **Query Language:** SQL
- **Presentation:** Microsoft PowerPoint

## 📁 Repository Structure

```text
Aviation-Flight-Performance-Analysis/
│
├── Dataset/
│   └── Airlines.csv
│
├── Presentation/
│   └── SQL Unq PPT.pptx
│
├── SQL_Scripts/
│   └── SQL query files
│
├── aviation_ER_Diagram.mwb
├── aviation_ER_Diagram.mwb.png
└── README.md
```

## 📂 Project Files

- **SQL_Scripts:** Contains SQL scripts for database creation, data preparation, validation, and analysis.
- **Dataset:** Contains the airline reference CSV file. The complete flight datasets are available through Kaggle.
- **Presentation:** Contains the project presentation explaining the methodology, database design, analysis, and findings.
- **ER Diagram:** Includes the editable MySQL Workbench model and its PNG representation.

## 🔗 Project Links

**LinkedIn Project Post:** [View Project on LinkedIn](https://lnkd.in/p/dDiWVxUs)

---

*This project demonstrates the application of SQL for large-scale data handling, relational database management, analytical querying, and extracting business insights from real-world aviation data.*
