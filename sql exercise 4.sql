--========--
-- Week 4 --
--========--

/* Create a store procedure that will return as a select statement the columns bellow from 
AdventureWorks table Sales.SalesOrderHeader. The value of column SalesOrderID 
should match the value of input parameter @SalesOrderID 
- SalesOrderId,
- OrderDate,
- Status,
- TotalDue,
- SalesPersonID
- CustomerID
 */
 CREATE PROCEDURE ProcedureOne(@SalesOrderID INT)
 AS
 BEGIN
	SELECT
		s.SalesOrderID,
		s.OrderDate,
		s.Status,
		s.TotalDue,
		s.SalesPersonID,
		s.CustomerID

	FROM
		Sales.SalesOrderHeader as s
	WHERE
		s.SalesOrderID=@SalesOrderID
 END

 EXEC ProcedureOne 43659

/* Create user defined function with input parameter EmployeeID.
The function should return the JobTitle from the HumanResources.Employee for the 
EmployeeID that matches the value from column BusinessEntityID */
CREATE FUNCTION Function1(@EmployeeID INT)
RETURNS NVARCHAR(50)
AS
BEGIN
	DECLARE @returnValue NVARCHAR(50)= (SELECT e.JobTitle
				FROM HumanResources.Employee AS e
				WHERE e.BusinessEntityID=@EmployeeID)
	RETURN @returnValue

END

SELECT dbo.Function1(1)



/* Creaete a store procedure that will use EmployeeID as input parameter. This Input parameter should match 
value from AdventureWorks database table HumanResources.Employee.BusinessEntityID.
Create global temporary table that should be named EmployeeDetails with columns:
- EmployeeID as INT 
- JobTitle as NVARCHAR(255)
- HireDate as DATE

Insert into the temporary table the following columns from the table HumanResources.Employee
- BusinessEntityID
- JobTitle
- HireDate

Limit the select query only to the value of EmployeeID as input parameter.

Select the data from the temp table
*/
CREATE PROCEDURE Procedure2(@EmployeeID INT)
AS
BEGIN
	IF OBJECT_ID('tempdb..##EmployeeDetails') IS NOT NULL DROP TABLE ##EmployeeDetails
	CREATE TABLE ##EmployeeDetails
	(
	EmployeeID INT ,
	JobTitle NVARCHAR(255),
	HireDate DATE
	)
	INSERT INTO ##EmployeeDetails
	SELECT
		e.BusinessEntityID,
		e.JobTitle,
		e.HireDate
	FROM
		HumanResources.Employee AS e
	WHERE 
		e.BusinessEntityID=@EmployeeID

	SELECT
		*
	FROM
	 ##EmployeeDetails


END

EXEC Procedure2 3

  

/* Create store procedure with @SalesOrderID input parameter. 
Create local temporary table named #SalesOrderDetails. This temp table should contain the following columns:
- SalesOrderId - the value should come from Sales.SalesOrderHeader.SalesOrderID
- ProductName - the value should come from Production.Product.Name
- OrderQty - the value should come from Sales.SalesOrderDetail.OrderQty
- LineTotal - the value should come from Sales.SalesOrderDetail.LineTotal
The column definition should reflect the column definition of source columns

Once the local temporary table is defined, use insert statement to load into the table.
The insert should be a inner join between the above noted tables and their columns. 
Explore the tables to define joining columns. 

Apply update statement on the local temp table to change "ProductName' to value 'Too long'
in all the cases where the length of the "ProductName' is greater or equal to 20 characters.

Apply delete statement on the local temp table where "OrderQty" has value between 20 and 100

Select the data from the temporary table

Drop the temp table
*/

CREATE PROCEDURE Procedure3(@SalesOrderID INT)
AS
BEGIN
	IF OBJECT_ID('tempdb..#SalesOrderDetails') IS NOT NULL DROP TABLE #SalesOrderDetails
	CREATE TABLE #SalesOrderDetails
	(
	SalesOrderId INT,
	ProductName NVARCHAR(255),
	OrderQty INT,
	LineTotal NUMERIC(38,6)
	)
	INSERT INTO #SalesOrderDetails
	SELECT
	s.SalesOrderId,
	p.Name,
	o.OrderQty,
	o.LineTotal
	FROM Sales.SalesOrderHeader AS s inner join Sales.SalesOrderDetail AS o ON s.SalesOrderID=o.SalesOrderID inner join Production.Product AS p ON o.ProductID=p.ProductID
	WHERE s.SalesOrderID=@SalesOrderID
	--ovoj where ^ go staviv samo za procedurata
	UPDATE #SalesOrderDetails
	SET ProductName = 'Too long'
	WHERE LEN(ProductName) >= 20

	DELETE FROM #SalesOrderDetails
	WHERE OrderQty BETWEEN 20 AND 100

	SELECT * 
	FROM #SalesOrderDetails

    DROP TABLE #SalesOrderDetails
	
	


END

EXEC Procedure3 43659

