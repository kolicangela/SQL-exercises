--========--
-- Week 6 --
--========--
/* Using table [AdventureWorks].[HumanResources].[Department] create a dimension table "DimDepartment2" 
The columns that should be included are: 
 - DepartmentKey - this column should be a unique column and data type should be in numerical format
 - DepartmentID which should be filled from column [DepartmentID] and follow the data type
 - Name which should be filled from column [Name] and follow the data type
 - GroupName which should be filled from column [Name] and follow the data type

 
Create a staging table as well. Create the staging table based on the definiton from "DimDepartment2" and 
decide which column is not necessary.

Using table [AdventureWorks].[HumanResources].[Employee] create a dimension table "DimEmployees2" 
The columns that should be included are:
- EmployeeKey - this column should be a unique column and data type should be in numerical format
- EmployeeId which should be filled from column [BusinessEntityID] and follow the data type
- JobTitle which should be filled from column [JobTitle] and follow the data type
- MaritalStatus which should be filled from column [MaritalStatus] and follow the data type
- HireDate which should be filled from column [HireDate] and follow the data type.

Create a staging table as well. Create the staging table based on the definiton from "DimEmployees2" and 
decide which column is not necessary. 
*/
--Ne sfativ malce, kako obratno da e objasnet tekot, tekot shto jas kje go reshavam kje odi vaka:
--[AdventureWorks].[HumanResources].[Department]->DimDepartment2_Staging->DimDepartment2

USE AdventureWorksSTG2022
CREATE TABLE DimDepartment2_Staging
(
	DepartmentID SMALLINT,
	[Name] NVARCHAR(50),
	GroupName NVARCHAR(50)
)

USE AdventureWorksSTG2022
CREATE OR ALTER PROCEDURE LoadDimDepartment2_Staging
AS
BEGIN
	truncate table DimDepartment2_Staging

	INSERT INTO DimDepartment2_Staging
	SELECT 
		DepartmentID,
		[Name],
		GroupName	
	FROM
		AdventureWorks2022.HumanResources.Department
END

EXEC LoadDimDepartment2_Staging
SELECT * FROM DimDepartment2_Staging


USE AdventureWorksDW2022
CREATE TABLE DimDepartment2
(
	DepartmentKey INT IDENTITY(1,1) PRIMARY KEY,
	DepartmentID SMALLINT,
	[Name] NVARCHAR(50),
	GroupName NVARCHAR(50)
)
USE AdventureWorksDW2022
CREATE OR ALTER PROCEDURE LoadDimDepartment2
AS
BEGIN
	MERGE AdventureWorksDW2022.dbo.DimDepartment2 AS Target
	USING AdventureWorksSTG2022.dbo.DimDepartment2_Staging	AS Source
	ON Source.DepartmentID = Target.DepartmentID
	-- For Inserts
	WHEN NOT MATCHED BY Target THEN
	    INSERT (
		DepartmentID,
		[Name],
		GroupName)
		VALUES (
		Source.DepartmentID, 
		Source.[Name], 
		Source.GroupName)
	    
	-- For Updates
	WHEN MATCHED THEN UPDATE SET
	    Target.[Name]	= Source.[Name],
	    Target.GroupName	= Source.GroupName
	
	 --For Deletes
	WHEN NOT MATCHED BY Source THEN
	    DELETE
	        
	 --Checking the actions by MERGE statement
	OUTPUT $action, 
	DELETED.DepartmentID AS TargetDepartmentID, 
	DELETED.[Name] AS TargetName, 
	DELETED.GroupName AS TargetGroupName, 
	INSERTED.DepartmentID AS TargetDepartmentID, 
	INSERTED.[Name] AS TargetName, 
	INSERTED.GroupName AS TargetGroupName;

END;
EXEC LoadDimDepartment2
SELECT * FROM DimDepartment2

---------------------------------------------
-- [AdventureWorks].[HumanResources].[Employee] ->DimEmployees2_Staging->DimEmployees2
USE AdventureWorksSTG2022
CREATE TABLE DimEmployees2_Staging
(
	EmployeeId INT,
	JobTitle NVARCHAR(50),
	MaritalStatus NCHAR(1),
	HireDate DATE
)


USE AdventureWorksSTG2022
CREATE OR ALTER PROCEDURE LoadDimEmployees2_Staging
AS
BEGIN
	truncate table DimEmployees2_Staging

	INSERT INTO DimEmployees2_Staging
	SELECT 
		BusinessEntityID,
		JobTitle,
		MaritalStatus,
		HireDate	
	FROM
		AdventureWorks2022.HumanResources.Employee
	WHERE 
		HireDate >= '2004-04-10'
END

EXEC LoadDimEmployees2_Staging
SELECT * FROM DimEmployees2_Staging


USE AdventureWorksDW2022
CREATE TABLE DimEmployees2
(
	EmployeeKey INT IDENTITY(1,1) PRIMARY KEY,
	EmployeeId INT,
	JobTitle NVARCHAR(50),
	MaritalStatus NCHAR(1),
	HireDate DATE,
	IsCurrent BIT,
	ValidFrom DATE,
	ValidTo DATE
)

USE AdventureWorksDW2022

CREATE OR ALTER PROCEDURE LoadDimEmployees2 (@reportingDate DATE)
WITH RECOMPILE
AS
BEGIN
	-- merge statement to load into warehouse
 
	MERGE AdventureWorksDW2022.dbo.DimEmployees2 AS Target
	USING AdventureWorksSTG2022.dbo.DimEmployees2_Staging AS Source
	ON Source.EmployeeId = Target.EmployeeId AND Source.MaritalStatus = Target.MaritalStatus  
	--and Source.PositionID = Target.PositionID
	    
	-- For Inserts
	WHEN NOT MATCHED BY Target THEN
	    INSERT (
		EmployeeId, 
		JobTitle, 
		MaritalStatus, 
		HireDate
		) 
	    VALUES (
		Source.EmployeeId, 
		Source.JobTitle, 
		Source.MaritalStatus, 
		Source.HireDate)
	    
	-- For Updates
	WHEN MATCHED THEN UPDATE SET
	    Target.EmployeeId	= Source.EmployeeId,
	    Target.JobTitle	= Source.JobTitle,
	    Target.HireDate	    = Source.HireDate
	    
	
	    
	-- For Deletes
	--WHEN NOT MATCHED BY Source THEN
	--    DELETE
	        
	-- Checking the actions by MERGE statement
	OUTPUT $action, 
	DELETED.EmployeeId AS TargetEmployeeID, 
	DELETED.JobTitle AS TargetJobTitle, 
	DELETED.HireDate AS TargetHireDate,
	INSERTED.EmployeeId AS TargetEmployeeID, 
	INSERTED.JobTitle AS TargetJobTitle, 
	INSERTED.HireDate AS TargetHireDate;
	
	--truncate table DimEmployeesStaging
	-- updating IsCurrent flag, validfrom and validto
	--declare @reportingdate date = '2024-06-02' --'2023-01-02' --'2024-06-02'
	-- new inserts 
	;with new_Inserts as
	(
	select 
		EmployeeId
	from
		DimEmployees2
	Group by
		EmployeeId
	having count(EmployeeId) = 1
	)
	update DimEmployees2
	set validto = '9999-12-31', 
		validfrom = '1900-01-01',
		IsCurrent = 1
	from
		DimEmployees2 DE
		join new_Inserts ni on DE.EmployeeId = ni.EmployeeId
	where 
		IsCurrent is null
		
	-- update current records
	;with update_current as
	(
	select 
		EmployeeID
	from
		DimEmployees2
	where 
		IsCurrent is null
	)
	update DimEmployees2
	set validto = dateadd(d, -1,  EOMONTH(@reportingdate)), 
		--validfrom = '1900-01-01',
		IsCurrent = 0
	from
		DimEmployees2 DE
		join update_current uc on DE.EmployeeId = uc.EmployeeId
	where 
		IsCurrent = 1
	
	update DimEmployees2
	set validto = '9999-12-31', 
		validfrom = EOMONTH(@reportingdate),
		IsCurrent = 1
	from
		DimEmployees2 DE
		--join update_current uc on DE.EmployeeId = uc.EmployeeId
	where 
		IsCurrent is null
END;

EXEC LoadDimEmployees2 '2023-01-02' --'2024-06-02'

select * FROM DimEmployees2

/* 
Create a store procedure to insert data from [AdventureWorks].[HumanResources].[Department]
into the staging table "DimDepartment2_Staging". 

Use the merge statement to load data from the staging "DimDepartment2_Staging" 
to the "DimDepartment2". 
*/
/* 
Create a store procedure to insert data into the staging table with date parameter on HireDate. 
Execute the store procedue where the hire date will be older on equal to "2004-04-10".

Use the merge statement to load data from the staging to the "DimEmployees". Column "MaritalStatus" should be 
Slowly changing dimension - 2 data type.
*/
