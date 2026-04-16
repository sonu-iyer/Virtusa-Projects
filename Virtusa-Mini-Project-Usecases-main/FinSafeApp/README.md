# Retail Insights – Stock Health Report

## Project Overview
This project is designed for a supermarket chain to analyze inventory and improve stock management. It identifies:
- Products that are about to expire
- Products that are not selling (Dead Stock)
- Revenue contribution by category

## Objectives
- Design a relational database schema
- Perform inventory analysis using SQL queries
- Generate actionable insights for business decisions

## Database Schema

### Tables:
1. Categories
   - CategoryID (Primary Key)
   - CategoryName

2. Products
   - ProductID (Primary Key)
   - ProductName
   - CategoryID (Foreign Key)
   - ExpiryDate
   - StockCount
   - Price

3. SalesTransactions
   - TransactionID (Primary Key)
   - ProductID (Foreign Key)
   - Quantity
   - TransactionDate

## Key Queries

1. Expiring Soon Products  
Find products expiring within 7 days with high stock.

2. Dead Stock Analysis  
Identify products not sold in the last 60 days.

3. Revenue Contribution  
Calculate total revenue per category for the last month.

## How to Run

1. Open MySQL Workbench or phpMyAdmin
2. Create database:
   CREATE DATABASE retail_db;
   USE retail_db;

3. Run the SQL script (retail_insights.sql)
4. Execute queries to view results

## Tools Used
- MySQL

## Outcome
- Improved inventory planning
- Reduced wastage
- Data-driven stock decisions
