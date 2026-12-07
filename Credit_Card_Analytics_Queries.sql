-- =========================================================
-- Credit Card Customer & Spending Analytics
-- SQL Analysis Queries
-- Database: credit_card_analytics
-- Table: Credit_Card_Analytics
-- =========================================================

-- 1. Create and select the database
CREATE DATABASE IF NOT EXISTS credit_card_analytics;
USE credit_card_analytics;

-- 2. Check the total number of records
SELECT COUNT(*) AS Total_Records
FROM Credit_Card_Analytics;

-- 3. Preview the first 10 records
SELECT *
FROM Credit_Card_Analytics
LIMIT 10;

-- =========================================================
-- BUSINESS ANALYSIS QUESTIONS
-- =========================================================

-- Question 1: Which card type has the highest average monthly spending?
SELECT
    Card_Type,
    AVG(Monthly_Spending) AS Avg_Monthly_Spending
FROM Credit_Card_Analytics
GROUP BY Card_Type
ORDER BY Avg_Monthly_Spending DESC;

-- Question 2: Which card type generates the highest total monthly spending?
SELECT
    Card_Type,
    SUM(Monthly_Spending) AS Total_Monthly_Spending
FROM Credit_Card_Analytics
GROUP BY Card_Type
ORDER BY Total_Monthly_Spending DESC;

-- Question 3: How many customers are there in each card type,
-- and what is their total monthly spending?
SELECT
    Card_Type,
    COUNT(Customer_ID) AS Customer_Count,
    SUM(Monthly_Spending) AS Total_Monthly_Spending
FROM Credit_Card_Analytics
GROUP BY Card_Type
ORDER BY Total_Monthly_Spending DESC;

-- Question 4: Which card type has the highest average credit limit?
SELECT
    Card_Type,
    AVG(Credit_Limit) AS Avg_Credit_Limit
FROM Credit_Card_Analytics
GROUP BY Card_Type
ORDER BY Avg_Credit_Limit DESC;

-- Question 5: What is the average payment ratio for each card type?
SELECT
    Card_Type,
    AVG(Payment_Ratio) AS Avg_Payment_Ratio
FROM Credit_Card_Analytics
GROUP BY Card_Type
ORDER BY Avg_Payment_Ratio DESC;

-- Question 6: Which card type has the highest average cash advance amount?
SELECT
    Card_Type,
    AVG(Cash_Advance_Amount) AS Avg_Cash_Advance_Amount
FROM Credit_Card_Analytics
GROUP BY Card_Type
ORDER BY Avg_Cash_Advance_Amount DESC;

-- Question 7: How many customers fall into High, Medium, and Low Risk categories?
-- Risk levels are based on the custom rules defined below.
SELECT
    CASE
        WHEN Credit_Utilization > 0.70
             AND Payment_Ratio < 0.50
            THEN 'High Risk'
        WHEN Credit_Utilization > 0.50
             OR Payment_Ratio < 0.75
            THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS Risk_Level,
    COUNT(*) AS Customer_Count
FROM Credit_Card_Analytics
GROUP BY Risk_Level
ORDER BY Customer_Count;

-- Question 8: Who are the top 10 customers by monthly spending?
SELECT
    Customer_ID,
    Card_Type,
    Monthly_Spending,
    Annual_Income,
    Credit_Limit
FROM Credit_Card_Analytics
ORDER BY Monthly_Spending DESC
LIMIT 10;
