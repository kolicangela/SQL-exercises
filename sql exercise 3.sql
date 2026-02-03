--========--
-- Week 3 --
--========--
/* Using the AdwentureWorks database apply inner join between tables
 Production.ProductSubcategory and Production.ProductCategory using the column ProductCategoryID
Using the where statement limit the query to the records where the 
Production.ProductSubcategory.Name is in one of the three categories:
'Mountain Bikes','Road Bikes','Touring Bikes' */

SELECT
	*
FROM
	Production.ProductSubcategory as p inner join Production.ProductCategory as s on p.ProductCategoryID=s.ProductCategoryID
WHERE
	p.Name LIKE 'Mountain Bikes' or p.Name LIKE 'Road Bikes' or p.Name LIKE 'Touring Bikes'


/* Using the AdwentureWorks database apply left join between tables
HumanResources.EmployeeDepartmentHistory and HumanResources.Department using the column DepartmentID
Select the first 100 records based on the Ascending EmployeeDepartmentHistory.ModifiedDate and return 
columns DepartmentID, ShiftID and ModifiedDate */
SELECT 
	TOP(100) e.DepartmentID,e.ShiftID,e.ModifiedDate
FROM
	HumanResources.EmployeeDepartmentHistory as e left join HumanResources.Department as d on e.DepartmentID=d.DepartmentID
ORDER BY
	e.ModifiedDate ASC




/* Using the AdwentureWorks database apply full outer join between tables
 Production.Product, Sales.SalesOrderDetail and Sales.SalesOrderHeader. Explore the relationship 
 between Production.Product and Sales.SalesOrderDetail and the relationship between Sales.SalesOrderDetail
 and Sales.SalesOrderHeade. First column should be Production.Product.ProductName and the
 second column should be Sales.SalesOrderHeader.SalesOrderID, making sure that 
 NULL values for Sales.SalesOrderHeader.SalesOrderID should be replaceed by 0 using ISNULL() function */

 SELECT 
	prod.[Name],ISNULL(ord_head.SalesOrderID,0)
 FROM 
	Production.[Product] as prod full outer join Sales.SalesOrderDetail as ord_detail on prod.ProductID=ord_detail.ProductID full outer join  Sales.SalesOrderHeader as ord_head
	on ord_detail.SalesOrderID=ord_head.SalesOrderID



/* Using the AdwentureWorks database apply the relationship between tables
- HumanResources.Employee to Sales.SalesOrderHeader using columns BusinessEntityID and SalesPersonID 
- Sales.SalesOrderHeader to Sales.SalesOrderDetail using SalesOrderID
- Sales.SalesOrderDetail to Production.Product using ProductID
Select the HumanResources.Employee.BusinessEntityID as column 1 and JobTitle as column 2,
Sales.SalesOrderHeader.AccountNumber as Column 3, 
Sales.SalesOrderDetail.CarrierTrackingNumber as Column 4,
and Production.Product.DaysToManufacture as Column 5.
Document how many records are returned if:
- inner join is applied between all tables
- left join between HumanResources.Employee to Sales.SalesOrderHeader, right join 
between Sales.SalesOrderHeader to Sales.SalesOrderDetail and left join 
between Sales.SalesOrderDetail to Production.Product.
*/

--INNER JOIN 60919 ROWS
--LEFT RIGHT LEFT 121.317 ROWS


	 SELECT
	e.BusinessEntityID as Column1,
	e.JobTitle as Column2,
	s.AccountNumber as Column3,
	sd.CarrierTrackingNumber as Column4,
	p.DaysToManufacture as Column5
 FROM
	HumanResources.Employee as e inner join Sales.SalesOrderHeader as s on e.BusinessEntityID=s.SalesPersonID inner join Sales.SalesOrderDetail as sd on s.SalesOrderID=sd.SalesOrderID
	inner join Production.[Product] as p on p.ProductID=sd.ProductID

	 SELECT
	e.BusinessEntityID as Column1,
	e.JobTitle as Column2,
	s.AccountNumber as Column3,
	sd.CarrierTrackingNumber as Column4,
	p.DaysToManufacture as Column5
 FROM
	HumanResources.Employee as e left join Sales.SalesOrderHeader as s on e.BusinessEntityID=s.SalesPersonID right join Sales.SalesOrderDetail as sd on s.SalesOrderID=sd.SalesOrderID
	left join Production.[Product] as p on p.ProductID=sd.ProductID
 
