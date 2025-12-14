USE SERA ;
-----------------------------------------
SELECT * FROM SERA.Categories ;
SELECT * FROM SERA.Products ;
SELECT * FROM SERA.Traders  ;
SELECT * FROM SERA.Customers  ;
SELECT * FROM SERA.Factory ;
SELECT * FROM SERA.Branches  ;
SELECT * FROM SERA.Payment_Methods ;
SELECT * FROM SERA.Sales_Date ;
SELECT * FROM SERA.Orders ;
SELECT * FROM SERA.Fact_Sales ;
SELECT * FROM SERA.Fact_Production ;

----------------------------------------------(KPIS)-------------------------------------------------

--------------------------------------- Revenue & Sales KPIs-------------------------------------

------ (1) Total Revenue------
SELECT SUM(Quantity * Unit_Price) AS Total_Revenue
FROM SERA.Fact_Sales;

----- (2) Revenue by Product & Category-----
SELECT ca.Category_name, SUM(fs.Quantity * fs.Unit_Price) AS Total_Sales
FROM SERA.Fact_Sales fs
JOIN SERA.Products p ON fs.Product_id = p.Product_id
JOIN SERA.Categories ca ON p.Category_id = ca.Category_id
GROUP BY ca.Category_name
ORDER BY Total_Sales DESC;

----- (3) Top Selling Products (Quantity & Revenue) ------
SELECT TOP 10 p.Product_name, SUM(fs.Quantity) AS Total_Quantity, SUM(fs.Quantity * fs.Unit_Price) AS Total_Revenue
FROM SERA.Fact_Sales fs
JOIN SERA.Products p ON fs.Product_id = p.Product_id
GROUP BY p.Product_name
ORDER BY Total_Revenue DESC;

------ (4) Revenue by Customer Segment------
SELECT c.Customer_Segment, SUM(fs.Quantity * fs.Unit_Price) AS Total_Revenue
FROM SERA.Fact_Sales fs
JOIN SERA.Customers c ON fs.Customer_id = c.Customer_id
GROUP BY c.Customer_Segment
ORDER BY Total_Revenue DESC; 

----------- (5) Revenue Lost from Returns --------------
SELECT SUM(fs.Quantity * fs.Unit_Price) AS Lost_Revenue
FROM SERA.Fact_Sales fs
WHERE fs.Return_Flag = 1;

------------- (6) Total_Discount-----------
SELECT SUM(fs.Discount_amount) AS Total_Discount
FROM SERA.Fact_Sales fs; 

---------- (7) YEAR & MONTH REVENUE ------------------
SELECT YEAR(d.Full_Date) AS Year, MONTH(d.Full_Date) AS Month, SUM(fs.Quantity * fs.Unit_Price) AS Revenue
FROM SERA.Fact_Sales fs
JOIN SERA.Sales_Date d ON fs.Date_id = d.Date_id
GROUP BY YEAR(d.Full_Date), MONTH(d.Full_Date)
ORDER BY Revenue DESC; 


-------------------------------------  Customer KPIs  ------------------------------------

-------- (8)CUSTOMER TOTAL_SALES -----------
SELECT TOP 10 c.Customer_name, c.Customer_Segment , SUM(fs.Quantity * fs.Unit_Price) AS Customer_Total_Sales
FROM SERA.Fact_Sales fs
JOIN SERA.Customers c ON fs.Customer_id = c.Customer_id
GROUP BY c.Customer_name ,c.Customer_Segment
ORDER BY Customer_Total_Sales DESC;

------- (9)Number of Orders per Customer ---------------
SELECT TOP 10 c.Customer_name, COUNT(DISTINCT fs.Order_id) AS Num_Orders
FROM SERA.Fact_Sales fs
JOIN SERA.Customers c ON fs.Customer_id = c.Customer_id
GROUP BY c.Customer_name
ORDER BY Num_Orders DESC;

-----------------------------------------Branch & Trader KPIs--------------------------

---------- (10)Revenue per Branch ------------------
SELECT b.Branch_name,b.Manager, SUM(fs.Quantity * fs.Unit_Price) AS Total_Revenue
FROM SERA.Fact_Sales fs
JOIN SERA.Branches b ON fs.Branch_id = b.Branch_id
GROUP BY b.Branch_name ,b.Manager
ORDER BY Total_Revenue DESC; 

---------- (11) Revenue per Trader
SELECT t.Trader_Name , t.Segment , t.City ,SUM(fs.Quantity) AS Total_Quantity, SUM(fs.Quantity * fs.Unit_Price) AS Total_Sales
FROM SERA.Fact_Sales fs
JOIN SERA.Traders t ON fs.Trader_id = t.Trader_id
GROUP BY  t.Trader_Name, t.Segment, t.City
ORDER BY Total_Sales DESC; 

--------- (12) SHOW TRADERS SALES BASED ON PRODUCTS AND QUANTITY ------------
SELECT TOP 10 t.Trader_Name , P.Product_name ,p.Size , P.Salary , SUM(fs.Quantity) AS Total_Quantity 
FROM SERA.Fact_Sales fs 
JOIN SERA.Traders t ON fs.Trader_id = t.Trader_id 
JOIN SERA.Products p ON fs.Product_id = p.Product_id 
GROUP BY t.Trader_Name , P.Product_name ,p.Size , P.Salary
ORDER BY Total_Quantity DESC;

------------------------------------------Product & Category Performance KPIS --------------------------

---------(13) Average Unit Price per Product ------------------
SELECT p.Product_name, AVG(fs.Unit_Price) AS Avg_Unit_Price
FROM SERA.Fact_Sales fs
JOIN SERA.Products p ON fs.Product_id = p.Product_id
GROUP BY p.Product_name;

----------(14)Max Salary & MIN Salary --------------
WITH MAX_MIN AS (
SELECT Product_name , MAX(Salary) AS MAX_Salary , MIN(Salary) AS MIN_Salary 
FROM SERA.Products 
GROUP BY Product_name )

SELECT * FROM MAX_MIN ORDER BY MAX_Salary DESC ,MIN_Salary DESC; 

----------(15) SHOW IF PRODUCT IS CANCELLED OR NOT 
SELECT p.Product_name ,p.Size,p.Color,p.Salary ,  AVG(fs.Unit_Price) AS Avg_Unit_Price,  SUM(fs.Quantity) AS Total_Quantity,
SUM(CASE WHEN fs.IsCancelled = 1 THEN 1 ELSE 0 END) AS Cancelled_Count , ca.Category_name
FROM SERA.Fact_Sales fs 
JOIN SERA.Products p 
ON fs.Product_id = p.Product_id 
JOIN SERA.Categories ca 
ON P.Category_id = CA.Category_id 
GROUP BY p.Product_name, p.Size, p.Color, p.Salary, ca.Category_name 
ORDER BY  Total_Quantity DESC 

-------------------------------------- Factory and Productions KPIS --------------------------

----------------------- (16) Production Quantity by Factory -----------------------
SELECT f.Factory_name, SUM(fp.QuantityProduced) AS Production_Quantity
FROM SERA.Fact_Production fp
JOIN SERA.Factory f 
ON fp.Factory_id = f.Factory_id
GROUP BY f.Factory_name
ORDER BY Production_Quantity DESC;
--------------------(17)Production Quantity by Product--------------------
SELECT p.Product_name, SUM(fp.QuantityProduced) AS Production_Quantity
FROM SERA.Fact_Production fp
JOIN SERA.Products p 
ON fp.Product_id = p.Product_id
GROUP BY p.Product_name
ORDER BY Production_Quantity DESC;


------------------------ (18) Total Production Cost ---------------
SELECT  SUM(fp.QuantityProduced * fp.Unit_Production_Cost) AS Total_Production_Cost
FROM SERA.Fact_Production fp;

---------------------(19) Average Unit Production Cost --------------
SELECT  ROUND(AVG(fp.Unit_Production_Cost), 2) AS Avg_Unit_Production_Cost
FROM SERA.Fact_Production fp;


-------------------- (20) Production  (Monthly) ---------------------
SELECT d.Year, d.Month,SUM(fp.QuantityProduced) AS Production_Quantity
FROM SERA.Fact_Production fp
JOIN SERA.Sales_Date d 
ON fp.Date_id = d.Date_id
GROUP BY d.Year, d.Month
ORDER BY d.Year, d.Month;






