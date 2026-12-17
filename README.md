# 🏢 Data Warehouse Project

## 📌 Project Overview

This project demonstrates the development of an end-to-end Data Warehouse using Microsoft SQL Server. It integrates data from CRM and ERP source systems, transforms raw data, and prepares structured data for analytical reporting.

## 🏗️ Project Architecture

The project follows a three-layer Data Warehouse architecture:

- **🥉 Bronze Layer:** Stores raw data from CRM and ERP source systems.
- **🥈 Silver Layer:** Performs data cleaning, transformation, standardization, and data quality validation.
- **🥇 Gold Layer:** Contains business-ready fact and dimension tables for analytical reporting.

## 🛠️ Technologies Used

- Microsoft SQL Server
- SQL
- Draw.io
- Notion

## ⭐ Data Model

The Gold Layer follows a Star Schema consisting of:

- `gold.fact_sales`
- `gold.dim_customers`
- `gold.dim_products`

## 🔍 Key Project Activities

- Created Bronze, Silver, and Gold layers.
- Cleaned and standardized customer, product, and sales data.
- Handled duplicates, NULL values, and invalid dates.
- Performed data quality checks and validation.
- Built fact and dimension tables.
- Created customer and product reporting views.

## 📊 Final Data Warehouse Results

| **Gold Table** | **Records** |
| -------------- | ----------: |
| dim_customers  | 18,484      |
| dim_products   | 295         |
| fact_sales     | 60,398      |

**💰 Sales Reconciliation Total:** 29,355,721

## 📁 Project Documentation

- **Project Execution Plan:** https://app.notion.com/p/SQL-Data-Warehouse-Project-3fa9043e648380daac1edc61fcd99ae0?source=copy_link
- **Final Project Documentation:** [View Documentation](docs/SQL_Data_Warehouse_Project_Documentation.pdf)
- **Architecture & Data Model Diagrams:** [View Diagrams](architecture/)

## 👩‍💻 Author

**Shivangi Banerjee**
