# CRM Sales Performance Analysis (SQL Project)

## Project Overview

This project focuses on analyzing a Customer Relationship Management (CRM) sales dataset to understand sales performance, revenue trends, and opportunity pipeline behavior. The analysis explores how sales agents, products, accounts, and regional offices contribute to the overall revenue and business performance.

The goal of this project is to simulate a real-world business analysis scenario using SQL and derive meaningful insights that can support data-driven decision making.

---

## Dataset Description

The dataset represents a CRM sales pipeline and consists of the following tables:

### 1. Accounts

Information about client companies.

| Column           | Description                  |
| ---------------- | ---------------------------- |
| account          | Company name                 |
| sector           | Industry sector              |
| year_established | Year the company was founded |
| revenue          | Company revenue              |
| employees        | Number of employees          |
| office_location  | Company office location      |
| subsidiary_of    | Parent company if applicable |

---

### 2. Products

Details about products sold by the company.

| Column      | Description           |
| ----------- | --------------------- |
| product     | Product name          |
| series      | Product series        |
| sales_price | Product selling price |

---

### 3. Sales Teams

Information about the sales agents and their managers.

| Column          | Description              |
| --------------- | ------------------------ |
| sales_agent     | Sales representative     |
| manager         | Sales manager            |
| regional_office | Regional office location |

---

### 4. Sales Pipeline

Records of sales opportunities.

| Column         | Description                          |
| -------------- | ------------------------------------ |
| opportunity_id | Unique opportunity identifier        |
| sales_agent    | Sales agent handling the opportunity |
| product        | Product being sold                   |
| account        | Client company                       |
| deal_stage     | Stage of the sales deal              |
| engage_date    | Date of initial engagement           |
| close_date     | Deal closing date                    |
| close_value    | Revenue generated from the deal      |

---

## Database Schema

The project follows a relational database structure where the **sales_pipeline** table acts as the central fact table connected to other dimension tables.

Relationships include:

* sales_pipeline.sales_agent → sales_teams.sales_agent
* sales_pipeline.product → products.product
* sales_pipeline.account → accounts.account

The database schema is available in:

```
schema/database_schema.sql
```

---

## Tools & Technologies Used

* SQL (MySQL)
* Relational Database Design
* Git
* GitHub

---

## Project Structure

```
CRM-Sales-Analysis-SQL
│
├── data
│   └── crm_sales_dataset.csv
│
├── schema
│   └── database_schema.sql
│
├── sql_queries
│   ├── beginner_queries.sql
│   ├── intermediate_queries.sql
│   └── advanced_queries.sql
│
├── insights
    └── business_insights.md
```

---

## Key SQL Analysis Performed

This project includes SQL queries ranging from beginner to advanced levels.

### Basic Analysis

* Count total sales opportunities
* Identify distinct deal stages
* Calculate total revenue from closed deals

### Intermediate Analysis

* Revenue by sales agent
* Revenue by product
* Revenue by sector
* Win rate calculation
* Monthly revenue trends

### Advanced Analysis

* Ranking sales agents using window functions
* Sales cycle duration analysis
* Conversion rate analysis
* Running revenue totals
* Revenue contribution percentage

---

## Example SQL Queries

### Total Revenue from Won Deals

```sql
SELECT SUM(close_value) AS total_revenue
FROM sales_pipeline
WHERE deal_stage = 'Won';
```

### Top Performing Sales Agents

```sql
SELECT sales_agent, SUM(close_value) AS revenue
FROM sales_pipeline
WHERE deal_stage = 'Won'
GROUP BY sales_agent
ORDER BY revenue DESC;
```

### Monthly Revenue Trend

```sql
SELECT DATE_FORMAT(close_date,'%Y-%m') AS month,
SUM(close_value) AS revenue
FROM sales_pipeline
WHERE deal_stage='Won'
GROUP BY month
ORDER BY month;
```

---

## Business Insights

Key insights derived from the analysis include:

* Identification of top-performing sales agents based on revenue contribution.
* Recognition of products that generate the highest sales revenue.
* Analysis of sector-wise revenue performance.
* Evaluation of sales cycle duration for closed deals.
* Identification of regional offices with strong sales performance.
* Understanding revenue concentration among key accounts.

More detailed insights are available in:

```
insights/business_insights.md
```

---

## Learning Outcomes

Through this project, the following skills were developed:

* Writing complex SQL queries
* Performing business-focused data analysis
* Understanding relational database design
* Using joins, aggregations, and window functions
* Extracting actionable insights from CRM data

---

## Future Improvements

Possible enhancements to this project include:

* Building a sales dashboard using Power BI.
* Adding automated reporting
* Creating predictive models for sales forecasting
* Expanding the dataset for deeper analysis

---

## Author

Chetan Sharma

Aspiring Data Analyst passionate about using data to drive business insights.
