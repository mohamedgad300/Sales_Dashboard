----------------------------------------------------------
-- 1️⃣  نظرة عامة على المبيعات (Sales Overview)
----------------------------------------------------------
SELECT 
    SUM(Total_Sales) AS Total_Sales,
    SUM(Total_Sales * Profit_Margin / 100.0) AS Total_Profit,
    AVG(Profit_Margin) AS Avg_Profit_Margin,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Units_Sold) AS Total_Units_Sold
FROM clean_sales_data_fixed;

----------------------------------------------------------
-- 2️⃣  المبيعات حسب الدولة والمدينة
----------------------------------------------------------
SELECT 
    Country,
    City,
    SUM(Total_Sales) AS Total_Sales,
    SUM(Total_Sales * Profit_Margin / 100.0) AS Total_Profit
FROM clean_sales_data_fixed
GROUP BY Country, City
ORDER BY Total_Sales DESC;

----------------------------------------------------------
-- 3️⃣  المبيعات الشهرية (Monthly Sales Trend)
----------------------------------------------------------
SELECT 
    YEAR(Date) AS Sales_Year,
    MONTH(Date) AS Sales_Month,
    SUM(Total_Sales) AS Total_Sales,
    SUM(Total_Sales * Profit_Margin / 100.0) AS Total_Profit
FROM clean_sales_data_fixed
GROUP BY YEAR(Date), MONTH(Date)
ORDER BY Sales_Year, Sales_Month;

----------------------------------------------------------
-- 4️⃣  أداء العملاء (Customer Insights)
----------------------------------------------------------
SELECT 
    COUNT(DISTINCT Customer_Name) AS Total_Customers,
    AVG(Age) AS Avg_Customer_Age,
    AVG(Customer_Satisfaction) AS Avg_Satisfaction,
    SUM(CASE WHEN Gender = 'Male' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS Male_Percent,
    SUM(CASE WHEN Gender = 'Female' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS Female_Percent
FROM clean_sales_data_fixed;

----------------------------------------------------------
-- 5️⃣  أعلى 10 عملاء من حيث المبيعات
----------------------------------------------------------
SELECT TOP 10
    Customer_Name,
    SUM(Total_Sales) AS Total_Sales,
    SUM(Total_Sales * Profit_Margin / 100.0) AS Total_Profit
FROM clean_sales_data_fixed
GROUP BY Customer_Name
ORDER BY Total_Sales DESC;

----------------------------------------------------------
-- 6️⃣  أداء المنتجات والفئات
----------------------------------------------------------
SELECT 
    Category,
    Sub_Category,
    Product_Name,
    SUM(Units_Sold) AS Total_Units_Sold,
    AVG(Unit_Price) AS Avg_Unit_Price,
    AVG(Discount) AS Avg_Discount,
    SUM(Total_Sales) AS Total_Sales
FROM clean_sales_data_fixed
GROUP BY Category, Sub_Category, Product_Name
ORDER BY Total_Sales DESC;

----------------------------------------------------------
-- 7️⃣  أعلى 5 فئات حسب المبيعات
----------------------------------------------------------
SELECT TOP 5 
    Category,
    SUM(Total_Sales) AS Total_Sales
FROM clean_sales_data_fixed
GROUP BY Category
ORDER BY Total_Sales DESC;

----------------------------------------------------------
-- 8️⃣  قنوات البيع (Sales Channels)
----------------------------------------------------------
SELECT 
    Sales_Channel,
    COUNT(DISTINCT Order_ID) AS Orders_Count,
    SUM(Total_Sales) AS Total_Sales,
    SUM(Total_Sales * Profit_Margin / 100.0) AS Total_Profit
FROM clean_sales_data_fixed
GROUP BY Sales_Channel
ORDER BY Total_Sales DESC;

----------------------------------------------------------
-- 9️⃣  أداء مندوبي المبيعات (Sales Representatives)
----------------------------------------------------------
SELECT 
    Sales_Rep,
    COUNT(DISTINCT Order_ID) AS Orders_Count,
    SUM(Total_Sales) AS Total_Sales,
    SUM(Total_Sales * Profit_Margin / 100.0) AS Total_Profit
FROM clean_sales_data_fixed
GROUP BY Sales_Rep
ORDER BY Total_Sales DESC;

----------------------------------------------------------
-- 🔟  حالة التوصيل (Delivery Performance)
----------------------------------------------------------
SELECT 
    Delivery_Status,
    COUNT(Order_ID) AS Orders_Count,
    SUM(Total_Sales) AS Total_Sales,
    SUM(Total_Sales * Profit_Margin / 100.0) AS Total_Profit
FROM clean_sales_data_fixed
GROUP BY Delivery_Status
ORDER BY Orders_Count DESC;

----------------------------------------------------------
-- 11️⃣  معدل نجاح التوصيل (Delivery Success Rate)
----------------------------------------------------------
SELECT 
    CAST(SUM(CASE WHEN Delivery_Status = 'Delivered' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS DECIMAL(5,2)) AS Delivery_Success_Rate
FROM clean_sales_data_fixed;

----------------------------------------------------------
-- 12️⃣  التحليل الزمني للأرباح (Yearly Profit Trend)
----------------------------------------------------------
SELECT 
    YEAR(Date) AS Sales_Year,
    SUM(Total_Sales * Profit_Margin / 100.0) AS Total_Profit
FROM clean_sales_data_fixed
GROUP BY YEAR(Date)
ORDER BY Sales_Year;

----------------------------------------------------------
-- 13️⃣  معدل الخصم والربحية حسب الفئة
----------------------------------------------------------
SELECT 
    Category,
    AVG(Discount) AS Avg_Discount,
    AVG(Profit_Margin) AS Avg_Profit_Margin
FROM clean_sales_data_fixed
GROUP BY Category
ORDER BY Avg_Profit_Margin DESC;

----------------------------------------------------------
-- 14️⃣  العملاء حسب الرضا (Customer Satisfaction Groups)
----------------------------------------------------------
SELECT 
    CASE 
        WHEN Customer_Satisfaction >= 4 THEN 'High Satisfaction'
        WHEN Customer_Satisfaction BETWEEN 2 AND 3.9 THEN 'Medium Satisfaction'
        ELSE 'Low Satisfaction'
    END AS Satisfaction_Group,
    COUNT(*) AS Customer_Count,
    AVG(Total_Sales) AS Avg_Sales
FROM clean_sales_data_fixed
GROUP BY 
    CASE 
        WHEN Customer_Satisfaction >= 4 THEN 'High Satisfaction'
        WHEN Customer_Satisfaction BETWEEN 2 AND 3.9 THEN 'Medium Satisfaction'
        ELSE 'Low Satisfaction'
    END
ORDER BY Avg_Sales DESC;
