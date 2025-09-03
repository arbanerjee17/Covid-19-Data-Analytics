🦠** COVID-19 Data Analysis Project **

📌 Project Overview

This project analyzes global COVID-19 data using MySQL, Excel, and Power BI.
The workflow covers data cleaning, SQL analysis, reporting, and dashboard creation to derive insights on cases, deaths, and vaccinations across countries.

⚙️ Tools & Technologies

MySQL → Database, cleaning, and analytical queries

Excel → Quick charts and reporting

Power BI → Interactive dashboards and data visualization

📂 Project Workflow
🔹 Step 1: Database & Data Import

Created a database covid_project in MySQL.

Imported raw CSV (sample_covid_data.csv) into table covid_data.

🔹 Step 2: Data Cleaning & Transformation

Removed NULL values and replaced them with 0.

Added constraints (Primary Key, Auto Increment).

Ensured correct data types (DATE, INT).

🔹 Step 3: SQL Analysis

Key queries performed:

Top 10 countries by deaths

Top 10 countries by total cases

Daily & weekly case/death trends

Vaccination progress per country

Death percentage = (Total Deaths ÷ Total Cases) × 100

Highest new cases in a day

🔹 Step 4: Excel Reporting

Exported SQL resultsets into CSV files.

Created charts in Excel:

Bar Chart → Top 10 countries by deaths/cases

Line Chart → India daily case/death trend

Pie Chart → Country-wise share of global cases

Compiled all visuals into a single Excel workbook.

🔹 Step 5: Power BI Dashboard

Imported CSVs into Power BI.

Built interactive visuals:

Bar Chart → Country-wise deaths/cases

Line Chart → Trend over time

Pie Chart → Case/death distribution

Card → Key global metrics (e.g., total cases, total deaths)

Designed a clear, interactive dashboard.

📊 Deliverables

SQL File → All queries (covid_analysis.sql)

Excel File → Charts & reports (covid_charts.xlsx)

Power BI File → Dashboard (covid_dashboard.pbix)

README File → Project documentation

📈 Key Insights

Top 10 countries contribute the majority of global cases/deaths.

India shows a clear trend of case surges across specific dates.

Vaccination coverage varies significantly across regions.

Death-to-case ratio highlights countries with higher fatality risk.
