--========--
-- Week 6 --
--========--
/* 1.	Create a SQL view named v_SalesSummary that joins data from the FactResellerSales table with the DimReseller and DimDate tables to provide summarized sales information per reseller per year.

Join the following tables:
•	FactResellerSales
•	DimReseller
•	DimDate

The view should include the following columns:
•	Reseller Name 
•	Calendar Year 
•	Total Sales Amount 
•	Total Order Quantity 

*/
create View v_SalesSummary AS

SELECT
	dr.ResellerName,
	dd.CalendarYear,
	sum(SalesAmount) as TotalSalesAmount ,
	sum(OrderQuantity) as TotalOrderQuantity 

FROM
	AdventureWorksDW2022.dbo.FactResellerSales frs
	JOIN AdventureWorksDW2022.dbo.DimReseller dr ON frs.ResellerKey=dr.ResellerKey
	JOIN AdventureWorksDW2022.dbo.DimDate dd ON frs.OrderDateKey=dd.DateKey
GROUP BY
	dr.ResellerName,
	dd.CalendarYear



/* 
2. Design and create a new fact table - "FactCustomerEngagement" that captures customer engagement metrics, 
such as order frequency, total spend, and average order value.
The columns should be: 
    CustomerKey ,
    Year ,
    TotalOrders,
    TotalSpend,
    AvgOrderValue,
    FirstPurchaseDate,
    LastPurchaseDate
	DateKey

Add foreign key relationship to tables: DimCustomer and DimDate. Define the columns for referencing 

*/
USE AdventureWorksDW2022
CREATE TABLE FactCustomerEngagement
(
 CustomerKey INT,
    Year SMALLINT,
    TotalOrders NVARCHAR(20),
    TotalSpend MONEY,
    AvgOrderValue MONEY,
    FirstPurchaseDate DATE,
    LastPurchaseDate DATE,
	DateKey INT
)
ALTER TABLE FactCustomerEngagement
ADD CONSTRAINT FK_FactCustomerEngagement_DimCustomer
FOREIGN KEY (CustomerKey)
REFERENCES DimCustomer(CustomerKey);

ALTER TABLE FactCustomerEngagement
ADD CONSTRAINT FK_FactCustomerEngagement_DimDate
FOREIGN KEY (DateKey)
REFERENCES DimDate(DateKey);

/* 
3. Create an insert script that will load data into FactCustomerEngagement with the logic bellow:
   - Year should be the CalendarYear 
   - TotalOrders should represent the number of SalesOrderNumber records from table FactInternetSales,
   - TotalSpend should represent the total sum of the SalesAmount from table FactInternetSales,
   - AvgOrderValue should represent the average of the SalesAmount from table FactInternetSales,
   - FirstPurchaseDate should be the minimal FullDateAlternateKey,
   - LastPurchaseDate should be the maximal FullDateAlternateKey

Based on the  given information, define which tables you need for the joins and which columns will be joined
*/
INSERT INTO FactCustomerEngagement (
    CustomerKey,
    Year,
    TotalOrders,
    TotalSpend,
    AvgOrderValue,
    FirstPurchaseDate,
    LastPurchaseDate,
    DateKey
)
SELECT 
    fis.CustomerKey,
    dd.CalendarYear AS Year,
    COUNT(fis.SalesOrderNumber) AS TotalOrders,
    SUM(fis.SalesAmount) AS TotalSpend,
    AVG(fis.SalesAmount) AS AvgOrderValue,
    MIN(dd.FullDateAlternateKey) AS FirstPurchaseDate,
    MAX(dd.FullDateAlternateKey) AS LastPurchaseDate,
    MAX(fis.OrderDateKey) AS DateKey
FROM FactInternetSales fis
JOIN DimCustomer dc ON fis.CustomerKey = dc.CustomerKey
JOIN DimDate dd ON fis.OrderDateKey = dd.DateKey
GROUP BY 
    fis.CustomerKey,
    dd.CalendarYear; 

SELECT *
FROM FactCustomerEngagement
