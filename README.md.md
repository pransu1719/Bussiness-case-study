<div align="center">

# -- ! SkyRoutes Profit Lab ! --
### *Identifying Profitable Airline Routes using SQL & Excel Dashboard*

[![SQL](https://img.shields.io/badge/SQL-MySQL%208.x-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Excel](https://img.shields.io/badge/Excel-Dashboard-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white)](https://www.microsoft.com/microsoft-365/excel)
[![Data](https://img.shields.io/badge/Data-20%2C000%20Flights-FF6F00?style=for-the-badge&logo=databricks&logoColor=white)](https://www.mysql.com/)
[![Analytics](https://img.shields.io/badge/Analytics-Route%20Profitability-9C27B0?style=for-the-badge&logo=googleanalytics&logoColor=white)](https://www.mysql.com/)

<br/>

> *"Data tells you where the money flies — and where it quietly lands."*

</div>

---

## 📋 Table of Contents

- [📌 Overview](#-overview)
- [🎯 Problem Statement](#-problem-statement)
- [✨ Key Features](#-key-features)
- [🏗️ Project Structure](#️-project-structure)
- [🔄 Project Workflow](#-project-workflow)
- [🗄️ Dataset Description](#️-dataset-description)
- [🧮 Part 1 — SQL Analysis](#-part-1--sql-analysis)
- [📊 Part 2 — Excel Dashboard](#-part-2--excel-dashboard)
- [🛠️ Tech Stack](#️-tech-stack)
- [📈 Results & Insights](#-results--insights)
- [🏆 Advantages](#-advantages)
- [📄 License](#-license)
- [👤 Author](#-author)
- [🙏 Acknowledgements](#-acknowledgements)

---

## 📌 Overview

**SkyRoutes Profit Lab** is a business-oriented data analysis project for a fictional airline, **SkyRoutes Airlines**, which operates domestic and international routes. The project analyses **20,000 flights (Jan–Dec 2025)** to find out which routes make money, which routes lose money and why.

The work is done in two parts: **SQL** is used for all data analysis, and an **Excel dashboard** is used to visualize the key metrics through charts and tables.

This project is designed to:
- Practice writing SQL with `GROUP BY`, `HAVING`, `JOIN`, `CASE` and window functions
- Calculate business metrics such as profit, margin, seat occupancy and revenue per minute
- Build an interactive, formula-driven Excel dashboard with dropdown filters
- Turn raw numbers into clear business insights and recommendations

---

## 🎯 Problem Statement

> **Objective:** Analyse the profitability of airline routes based on passenger volume, cost, revenue and operational metrics.

You are hired as a data analyst for SkyRoutes Airlines. You must use **SQL** for the analysis and then use **Excel** to present the insights through charts and tables.

| 📂 Task | 📄 Type | 🔍 Description |
|---------|---------|----------------|
| Top 10 frequent routes | SQL | Routes with the highest number of flights |
| Avg revenue, cost, profit | SQL | Average money figures for every route |
| Underperforming routes | SQL | Routes where average profit is negative |
| Seat occupancy % | SQL | Seats sold vs seats available per route |
| Monthly profit trend | SQL | Profit of each route, month by month |
| Domestic vs International | SQL | Profitability comparison of the two route types |
| Revenue per minute rank | SQL | Routes ranked by revenue per flight minute |
| Route profitability dashboard | Excel | KPIs, charts, filters and insights |

The goal is to demonstrate **practical data analysis skills** from raw data to business recommendation.

---

## ✨ Key Features

| Feature | Description |
|--------|-------------|
| 🧮 **7 SQL Queries** | Cover frequency, profit, occupancy, trend, route type and rank |
| 🔗 **Table Joins** | Airports table joined twice to classify routes as Domestic or International |
| 🏅 **Window Function** | `RANK() OVER (...)` used to rank routes by revenue per minute |
| 📊 **4 Charts** | Top 10 bar, monthly line, occupancy donut, cost vs revenue stacked column |
| 🎛️ **3 Dropdown Filters** | Aircraft Type, Flight Month and Route Code |
| 🔢 **6 KPI Cards** | Flights, Revenue, Cost, Profit, Avg Occupancy, Loss-making Routes |
| 💡 **Key Insights Panel** | Six written findings placed directly on the dashboard |
| ♻️ **Formula-Driven** | Dashboard recalculates automatically when a filter changes |

---

## 🏗️ Project Structure

```
📦 skyroutes-profit-lab/
│
├── 📄 AirlineRoutesData.csv           ← Flight-level dataset (20,000 rows)
├── 📄 Airports.csv                    ← Airport lookup (country, latitude, longitude)
│
├── 📄 SkyRoutesAnalysis.sql           ← SQL script (setup + all 7 queries)
├── 📁 SQL_Results/                    ← CSV output of every query
│   ├── Q1_Top10_Frequent_Routes.csv
│   ├── Q2_Avg_Revenue_Cost_Profit.csv
│   ├── Q3_Underperforming_Routes.csv
│   ├── Q4_Seat_Occupancy.csv
│   ├── Q5_Monthly_Profit_Trend.csv
│   ├── Q6_Domestic_vs_International.csv
│   └── Q7_Revenue_Per_Minute_Rank.csv
│
├── 📄 Route_Profit_Dashboard.xlsx     ← Excel dashboard
├── 📄 RouteInsights.txt               ← Summary of findings
│
└── 📄 README.md                       ← Project documentation
```

---

## 🔄 Project Workflow

```
Raw CSV Data (20,000 flights)
      │
      ▼
┌─────────────────────────────┐
│   Import into MySQL         │  ← AirlineRoutesData + Airports tables
└────────────┬────────────────┘
             │
             ▼
┌─────────────────────────────┐
│   Run 7 SQL Queries         │  ← Frequency, Profit, Occupancy, Trend ...
└────────────┬────────────────┘
             │
     ┌───────┴────────┐
     ▼                ▼
┌─────────────┐   ┌──────────────────┐
│ Export CSV  │   │  Load data into  │
│ Results     │   │  Excel Dashboard │
└──────┬──────┘   └────────┬─────────┘
       │                   │
       ▼                   ▼
┌─────────────────────────────┐
│  KPIs + Charts + Filters    │
└────────────┬────────────────┘
             │
             ▼
   Insights & Recommendations ✅
```

---

## 🗄️ Dataset Description

**Main file:** `AirlineRoutesData.csv` — 20,000 flights, one row per flight.

| Column | Description |
|--------|-------------|
| `FlightID` | Unique identifier for each flight |
| `RouteCode` | Code representing the route (e.g. `BOM-DEL`) |
| `Origin` | Departure airport |
| `Destination` | Arrival airport |
| `FlightDate` | Date of the flight |
| `FlightDurationMins` | Total flight duration in minutes |
| `AircraftType` | Type of aircraft used |
| `SeatsAvailable` | Total seats offered on the flight |
| `SeatsSold` | Number of tickets sold |
| `Revenue` | Total revenue from ticket sales (INR) |
| `OperationalCost` | Cost to operate the flight (INR) |

**Lookup file:** `Airports.csv` — 13 airports with city, country, latitude and longitude.

**Derived metrics:**

| Metric | Formula |
|--------|---------|
| 💰 Profit | `Revenue − OperationalCost` |
| 💺 Seat Occupancy % | `Total SeatsSold ÷ Total SeatsAvailable × 100` |
| 📉 Profit Margin % | `Total Profit ÷ Total Revenue × 100` |
| ⏱️ Revenue per Minute | `Total Revenue ÷ Total FlightDurationMins` |
| 🌍 Route Type | Domestic if origin and destination country match, else International |

---

## 🧮 Part 1 — SQL Analysis

### 📝 1. Database Setup

The script `SkyRoutesAnalysis.sql` creates the `SkyRoutes` database with two tables: `AirlineRoutesData` and `Airports`. Both CSV files are imported using the MySQL Workbench Table Data Import Wizard (or `LOAD DATA LOCAL INFILE`).

A quick sanity check should return **20,000 flights** and **13 airports**.

---

### 🗺️ 2. Query Overview

| Query | Question Answered | Output File |
|-------|-------------------|-------------|
| 1️⃣ | Top 10 most frequent routes | `Q1_Top10_Frequent_Routes.csv` |
| 2️⃣ | Average revenue, cost and profit per route | `Q2_Avg_Revenue_Cost_Profit.csv` |
| 3️⃣ | Routes with negative average profit | `Q3_Underperforming_Routes.csv` |
| 4️⃣ | Seat occupancy % per route | `Q4_Seat_Occupancy.csv` |
| 5️⃣ | Monthly profit trend per route | `Q5_Monthly_Profit_Trend.csv` |
| 6️⃣ | Domestic vs International profitability | `Q6_Domestic_vs_International.csv` |
| 7️⃣ | Routes ranked by revenue per minute | `Q7_Revenue_Per_Minute_Rank.csv` |

---

### 🔺 3. Query 3 — Underperforming Routes

> Finds routes where the *average* profit per flight is below zero.

```sql
SELECT  RouteCode,
        COUNT(FlightID)                              AS TotalFlights,
        ROUND(AVG(Revenue), 2)                       AS AvgRevenue,
        ROUND(AVG(OperationalCost), 2)               AS AvgCost,
        ROUND(AVG(Revenue - OperationalCost), 2)     AS AvgProfit
FROM    AirlineRoutesData
GROUP BY RouteCode
HAVING  AVG(Revenue - OperationalCost) < 0
ORDER BY AvgProfit ASC;
```

---

### 🌍 4. Query 6 — Domestic vs International

> Joins the Airports table twice (origin and destination) to compare countries.

```sql
SELECT  CASE WHEN ao.Country = ad.Country THEN 'Domestic'
             ELSE 'International' END                 AS RouteType,
        COUNT(f.FlightID)                             AS TotalFlights,
        ROUND(SUM(f.Revenue - f.OperationalCost), 2)  AS TotalProfit,
        ROUND(SUM(f.Revenue - f.OperationalCost) * 100.0
              / SUM(f.Revenue), 2)                    AS ProfitMarginPct
FROM    AirlineRoutesData f
JOIN    Airports ao ON f.Origin      = ao.AirportCode
JOIN    Airports ad ON f.Destination = ad.AirportCode
GROUP BY RouteType;
```

---

### ⚡ 5. Query 7 — Revenue per Minute Rank

> Uses a window function to rank routes by how much revenue they earn per flight minute.

```sql
SELECT  RouteCode,
        ROUND(SUM(Revenue) / SUM(FlightDurationMins), 2) AS RevenuePerMinute,
        RANK() OVER (ORDER BY SUM(Revenue) / SUM(FlightDurationMins) DESC) AS RevPerMinRank
FROM    AirlineRoutesData
GROUP BY RouteCode
ORDER BY RevPerMinRank;
```

**Key Concepts Used:**

| Concept | Detail |
|---------|--------|
| 🧱 `GROUP BY` | Aggregates flights per route |
| 🚧 `HAVING` | Filters on an aggregate (negative average profit) |
| 🔗 `JOIN` | Connects flights to airport country data |
| 🔀 `CASE WHEN` | Labels routes as Domestic or International |
| 🏅 `RANK() OVER` | Window function for ranking |

---

## 📊 Part 2 — Excel Dashboard

### 🗂️ 6. Workbook Sheets

| Sheet | Purpose |
|-------|---------|
| 📈 **Dashboard** | The visual report: KPIs, filters, charts, table and insights |
| 🧮 **Calc** | Formula sheet that feeds the dashboard (do not edit) |
| 🗺️ **Map_Data** | Origin–destination coordinates for route pairs |
| 🗄️ **Data** | Full flight data with Profit and FlightMonth columns |
| ✈️ **Airports** | Airport lookup with country, latitude and longitude |

---

### 🔢 7. KPI Cards

| KPI | Value (unfiltered) |
|-----|--------------------|
| Total Flights | 20,000 |
| Total Revenue | ₹3,156.1 Cr |
| Total Cost | ₹2,757.4 Cr |
| Total Profit | ₹398.7 Cr |
| Avg Seat Occupancy | 78.4% |
| Loss-making Routes | 10 |

---

### 📊 8. Charts & Tables

| Chart | Type | Shows |
|-------|------|-------|
| 1️⃣ | **Bar Chart** | Top 10 most profitable routes |
| 2️⃣ | **Line Graph** | Monthly profit trend |
| 3️⃣ | **Donut** | Average seat occupancy rate |
| 4️⃣ | **Stacked Column** | Cost vs Revenue per route |
| 5️⃣ | **Table** | Domestic vs International comparison |
| 6️⃣ | **Text Panel** | Key insights for the full year |

---

### 🎛️ 9. Filters

| Filter | Location | Effect |
|--------|----------|--------|
| ✈️ **Aircraft Type** | Dropdown, row 5 | Updates KPIs and charts |
| 📅 **Flight Month** | Dropdown, row 5 | Updates KPIs and charts |
| 🛣️ **Route Code** | Dropdown, row 5 | Updates KPIs, trend and occupancy |

> Pick `All` in a dropdown to clear that filter. The **Key Insights** panel is written for the full year and does not change with filters.

---

## 🛠️ Tech Stack

| Tool | Version | Purpose |
|------|---------|---------|
| 🐬 **MySQL** | 8.x | Database and SQL analysis |
| 📗 **Microsoft Excel** | 2016+ | Dashboard, charts and dropdown filters |
| 🧮 **Excel Formulas** | `SUMIFS`, `COUNTIFS`, `INDEX/MATCH` | Dynamic, filter-driven calculations |
| 📄 **CSV** | — | Data import and query result export |
| 📝 **Markdown** | — | Project documentation |

---

## 📈 Results & Insights

Full details are in `RouteInsights.txt`. Main findings:

- 💰 **Overall performance** — ₹3,156 Cr revenue against ₹2,757 Cr cost gives **₹399 Cr profit (12.6% margin)** at **78.4%** average seat occupancy.
- 🌍 **International routes are the profit engine** — only 31% of flights but **₹341 Cr** of profit (13.9% margin), versus ₹58 Cr for domestic routes (8.3% margin).
- 🏆 **Top earners** — LHR-DEL (₹61 Cr), DEL-LHR (₹54 Cr) and DEL-JFK (₹45 Cr).
- 🔻 **10 of 36 routes lose money** — all of them fly at only 50–62% occupancy, while profitable routes run at 80–88%.
- 🔁 **Frequency ≠ profit** — DEL-BOM and BOM-DEL are the most frequent routes (1,200+ flights each) but earn little profit per flight.
- 📅 **Seasonality** — December is the peak (₹82 Cr) while July and August fall into loss.

**Recommendations:**
1. Reduce flights or switch to smaller aircraft on the 10 loss-making routes.
2. Add frequency on high-yield international routes.
3. Plan fares and promotions for the monsoon lean season (Jul–Sep).
4. Review ATR72 flying, which lost money overall.

---

## 🏆 Advantages

| Advantage | Detail |
|-----------|--------|
| 🎓 **Beginner Friendly** | Covers SQL, formulas and charting in one project |
| 🔄 **Reproducible** | Every number can be re-created from the SQL script |
| 📚 **Educational** | Shows joins, `HAVING`, `CASE` and window functions in a real scenario |
| 🖥️ **No Extra Software** | Needs only MySQL and Excel |
| 🎛️ **Interactive** | Dropdown filters update the dashboard instantly |
| 💼 **Business Focused** | Ends with clear insights and recommendations, not just tables |
| 🧪 **Extensible** | Easy to add new queries, charts or a Power BI version |

---

## 📄 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for full details.

```
MIT License — Free to use, modify, and distribute with attribution.
```

---

## 👤 Author

<div align="center">

### Your Name

[![GitHub](https://img.shields.io/badge/GitHub-yourhandle-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/yourhandle)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/yourprofile/)

> *"Every route has a story — the data just needs to be asked the right question."*

**🎓 Role:** Data Analyst | Analytics Enthusiast \
**📍 Location:** India\
**🛠️ Skills:** SQL · Excel · Dashboards · Data Analysis · Business Insights

</div>

---

## 🙏 Acknowledgements

Special thanks to the following resources and communities that made this project possible:

- 🏫 **Red & White Skill Education** — for the SkyRoutes Profit Lab exam project
- 🐬 [MySQL Documentation](https://dev.mysql.com/doc/) — SQL syntax and window function reference
- 📗 [Microsoft Excel Support](https://support.microsoft.com/excel) — Formulas, charts and data validation
- 📚 [W3Schools SQL](https://www.w3schools.com/sql/) — Beginner SQL reference
- 💬 [Stack Overflow Community](https://stackoverflow.com/) — Problem-solving support
- 📖 [Kaggle Learn](https://www.kaggle.com/learn) — SQL and data analysis courses

---

<div align="center">

---

*Made with ❤️ and ☕ — Last updated: 9 December, 2026*

</div>
