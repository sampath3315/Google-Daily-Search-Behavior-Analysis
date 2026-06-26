USE google_search_analysis;

CREATE TABLE search_data (
    Search_ID VARCHAR(20),
    Search_Date DATE,
    Day_Name VARCHAR(20),
    Time_Block VARCHAR(50),
    Hour INT,
    Search_Query VARCHAR(255),
    Category VARCHAR(100),
    Sub_Category VARCHAR(100),
    Search_Intent VARCHAR(100),
    User_Segment VARCHAR(100),
    Device VARCHAR(100),
    Search_Mode VARCHAR(100),
    Language VARCHAR(100),
    State VARCHAR(100),
    City VARCHAR(100),
    Location_Type VARCHAR(100),
    Sample_Estimated_Searches INT,
    Trend_Score_0_100 INT,
    Urgency_Level VARCHAR(50),
    Expected_Action VARCHAR(150),
    Query_Details TEXT,
    Search_Month VARCHAR(20),
    Search_Year INT
);

-- 1. Check total rows
SELECT COUNT(*) AS Total_Rows
FROM search_data;

-- 2. Top 10 Search Queries
SELECT 
    Search_Query,
    SUM(Sample_Estimated_Searches) AS Total_Searches
FROM search_data
GROUP BY Search_Query
ORDER BY Total_Searches DESC
LIMIT 10;

-- 3. Category-wise Searches
SELECT 
    Category,
    SUM(Sample_Estimated_Searches) AS Total_Searches
FROM search_data
GROUP BY Category
ORDER BY Total_Searches DESC;

-- 4. Device-wise Searches
SELECT 
    Device,
    SUM(Sample_Estimated_Searches) AS Total_Searches
FROM search_data
GROUP BY Device
ORDER BY Total_Searches DESC;

-- 5. State-wise Searches
SELECT 
    State,
    SUM(Sample_Estimated_Searches) AS Total_Searches
FROM search_data
GROUP BY State
ORDER BY Total_Searches DESC;

-- 6. Top 10 City-wise Searches
SELECT 
    City,
    SUM(Sample_Estimated_Searches) AS Total_Searches
FROM search_data
GROUP BY City
ORDER BY Total_Searches DESC
LIMIT 10;

-- 7. High urgency searches
SELECT Search_Query,Category,City,State,Sample_Estimated_Searches FROM search_data 
WHERE Urgency_Level = 'High' ORDER BY Sample_Estimated_Searches DESC LIMIT 10;

