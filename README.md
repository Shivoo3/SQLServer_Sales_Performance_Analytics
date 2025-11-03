# 📊 SQL Server Sales Performance Analytics Dashboard

## 🧠 Overview
This project demonstrates how to build an **advanced sales analytics layer entirely in SQL Server**.  
It tracks key business metrics—**sales, profit, growth trends, top products, and regions**—and prepares data for BI dashboards (Power BI, Tableau, etc.).

---

## ⚙️ Features
- Star-schema design (`factSales` + `dimDate`, `dimProduct`, `dimCustomer`)
- Computed & persisted KPIs such as `TotalSales` and `Profit`
- Advanced SQL Server analytics:
  - **CTEs**
  - **Window functions** (`RANK`, `LAG`, `LEAD`)
  - **Stored procedures** for dynamic summaries
- Month-over-month (MoM) and year-over-year (YoY) growth calculations
- GitHub-ready sample dataset for demonstration

---

## 🧱 Database Schema
| Table | Purpose |
|--------|----------|
| **dimDate** | Calendar dimension |
| **dimCustomer** | Customer information (region, country) |
| **dimProduct** | Product details (category, price) |
| **factSales** | Transaction facts with computed `TotalSales` and `Profit` |

---

## 🧮 Key Analytics Queries
| Query | Description |
|--------|-------------|
| **Monthly Sales & Profit** | Tracks total sales/profit by month |
| **Top 10 Products** | Highest-revenue products |
| **Regional Performance** | Sales by region/country |
| **MoM Growth** | Uses `LAG()` to compute monthly growth % |
| **Top 5 Customers** | Highest-profit customers |
