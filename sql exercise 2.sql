--========--
-- Week 2 --
--========--
/* Make the following selects using the AdventureWorks database applying the conditions bellow:
- select all the data from [AdventureWorks2016CTP3].[Sales].[CreditCard] where the expyear = 2006
- select TransactionId, ProductId and TransactionDate [AdventureWorks2016CTP3].[Production].[TransactionHistory]
ordered by TransactionDate in ascending order
- select BusinessEntityID and count SalesLastYear from [AdventureWorks2016CTP3].[Sales].[SalesPerson] 
*/
SELECT 
	*
FROM 
	Sales.CreditCard AS s
WHERE 
	s.ExpYear=2006

SELECT 
	p.TransactionID AS TransactionID, p.ProductId AS ProductId, p.TransactionDate AS TransactionDate
FROM 
	Production.TransactionHistory AS p
ORDER BY 
	p.TransactionDate ASC


--ne ja sfativ bash poentata na ova za da bide so count, mozhebi ste mislele na sum(s.SalesLastYear) mesto count() zatoa eve vaka
SELECT 
	s.BusinessEntityID, SUM(s.SalesLastYear) AS Suma
FROM 
	Sales.SalesPerson AS s
GROUP BY 
	s.BusinessEntityID








/* Make the following selects using the AdventureWorks database:
- using the CONCAT() function select columns [LoginID] and [JobTitle] into single column named 'CONCATED'
 where HireDate is greater or equal to '2005-02-18' from table [AdventureWorks].[HumanResources].[Employee] */

SELECT 
	CONCAT(hr.LoginID,hr.JobTitle) AS CONCATED
FROM 
	HumanResources.Employee as hr
WHERE 
	hr.HireDate >= '2005-02-18' 



/* select the productid as first column, the name as second column and apply the ROUND() function on the
 ListPrice with 2 decimals from table [AdventureWorks].Production.Product where the first five letters 
 from colum Name = 'Chain' using the SUBSTRING() function */
SELECT 
	p.ProductID, p.[Name], ROUND(p.ListPrice,2) as ListPrice
FROM 
	Production.[Product] as p
WHERE 
	SUBSTRING(p.[Name],1,5)='Chain'

/* select the SalesOrderID as first column, the OrderDate  as second column 
and the year() of the OrderDate as third column from table [AdventureWorks].Sales.SalesOrderHeader
 where the OrderDate is between '2006-06-30' and '2007-06-30' and the SalesOrderId begins with '466'
 */

SELECT 
	s.SalesOrderID ,s.OrderDate, YEAR(s.OrderDate) as YearOfOrderDate
FROM 
	Sales.SalesOrderHeader as s
WHERE 
	s.OrderDate BETWEEN '2011-06-30' AND '2012-06-30' AND s.SalesOrderID LIKE '466%'


/* select the ProductNumber as first Column, average - AVG() of the ListPrice as second column from the 
[AdventureWorks].Production.Product having the average ListPrice greater than 0  */
SELECT p.ProductNumber,AVG(p.ListPrice) AS AverageListPrice
FROM Production.[Product] as p
GROUP BY p.ProductNumber,p.ListPrice
HAVING p.ListPrice>0



/* Make the following select using the conditions bellow:
- select the BusinessEntityID - Column 1, 
- calculate the difference in years between the birthdate and the hiredate - Column 2
- classify the Marital status using "case" expression to distiquish between 'Married' and 'Single' - Column 3
- sum the VacationHours - Column 4
from the table [AdventureWorks2016CTP3].[HumanResources].[Employee] where JobTitle contains 'Chief'
and order the sum of vacation hours in descending order
 */
SELECT 
	hr.BusinessEntityID,YEAR(hr.HireDate)-YEAR(hr.BirthDate) AS [Difference], 
	CASE 
        WHEN hr.MaritalStatus='S' THEN 'Single'
        ELSE 'Married'
    END AS MartialStatus,
	SUM(hr.VacationHours)  as SumOfVacationHours
FROM 
	HumanResources.Employee as hr
WHERE 
	hr.JobTitle LIKE '%Chief%'
GROUP BY 
	hr.BusinessEntityID,hr.HireDate,hr.BirthDate,hr.MaritalStatus,hr.VacationHours
ORDER BY 
	hr.VacationHours DESC



