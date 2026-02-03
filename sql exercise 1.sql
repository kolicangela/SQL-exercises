USE BRAINSTER
--========--
-- Week 1 --
--========--
/*
1.	Work on database named “Brainster”

2.	Within the database, create tables "HWEmployees”, “HWClients” and “HWSales”, 
and define the column types of each table. Employees.EmployeeName must be in Latin alphabet.
- “HWEmployees” table should have the following columns. One column must be primary key column, and 
date column must include time
a.	EmployeeID
b.	EmployeeName
c.	SalaryAmount
d.	DateOfHiring
*/
CREATE TABLE HWEmployees
(
	EmployeeID INT PRIMARY KEY IDENTITY(1,1),
	EmployeeName VARCHAR(100),
	SalaryAmount DECIMAL(10,2),
	DateOfHiring DATETIME,
	CONSTRAINT chk_EmployeeName CHECK (EmployeeName NOT LIKE '%[^a-zA-Z ]%')
)





/*
- “HWClients” table should have the following columns. One column  must be primary key column 
while Clients.ClientName must be in non-Latin alphabet
a.	ClientID
b.	ClientName
*/
CREATE TABLE HWClients
(
	ClientID INT PRIMARY KEY IDENTITY(1,1),
	ClientName NVARCHAR(100),
	CONSTRAINT chk_ClientName CHECK (ClientName LIKE '%[^a-zA-Z ]%')
)


/*
- “HWSales” table should have the following columns, one being primary key, while date column 
must contain only date without the time.
a.	SalesID
b.	EmployeeID
c.	ClientID
d.	SalesAmount
e.	SalesDate
*/

CREATE TABLE HWSales
(
	SalesID INT PRIMARY KEY IDENTITY(1,1),
	EmployeeID INT,
	ClientID INT,
	SalesAmount DECIMAL(10,2),
	SalesDate DATE
)



/*
1.	Create foreign key relation between HWEmployees table as a parent table 
and HWSales table as a child table, and define which columns to use
*/
ALTER TABLE HWSales
ADD CONSTRAINT FK_EmployeeID FOREIGN KEY(EmployeeID) REFERENCES HWEmployees(EmployeeID)


/*
2.	Create foreign key relation between Clients table as a parent table 
and Sales table as child table, and define which columns to use
*/
ALTER TABLE HWSales
ADD CONSTRAINT FK_ClientID FOREIGN KEY(ClientID) REFERENCES HWClients(ClientID)



/*
1.	Create table “HWOrders”. Define the column types for table “Orders” where column “OrderCode” 
must be combination of letters and numbers. Define the column for primary key
HWOrders columns:
o	OrderId
o	OrderCode
o	ClientID
o	OrderAmount
o	OrderDate
2.	
*/
CREATE TABLE HWOrders
(
	OrderId INT PRIMARY KEY IDENTITY(1,1),
	OrderCode NVARCHAR(500),
	ClientID INT,
	OrderAmount DECIMAL(10,2),
	OrderDate TIMESTAMP
)


/*
3.	Create foreign key relation between HWClients table as a parent table and
 HWOrders table as child table, and define which columns to use
*/
ALTER TABLE HWOrders
ADD CONSTRAINT Fk_ClientIDHW FOREIGN KEY(ClientID) REFERENCES HWClients(ClientID)


/*
4.	Alter table “HWSales”, remove Columne "ClientID", 
remove foreign key relation to “HWClients” table
and add relation to HWOrders table where Order table will be parent, 
and HWSales table will be child table.
*/
ALTER TABLE HWSales
DROP CONSTRAINT FK_ClientID

ALTER TABLE HWSales
DROP COLUMN ClientID

ALTER TABLE HWSales
ADD OrderID INT

ALTER TABLE HWSales
ADD CONSTRAINT FK_OrderID FOREIGN KEY(OrderID) REFERENCES HWOrders(OrderId)



/*
5.	Alter table “HWSales”, add Column "OrderID", 
add foreign key relation to “HWOrders” table where Order table will be parent, 
and HWSales table will be child table.
*/
--NE ZNAM DALI NA OVA SE MISLESHE, BARANJETO E ISTO POD 4 I POD 5
--SAMO SHTO SO CEL DA GO IZVRSHAM PO VTOR PAT MORAV NAJPRVO DA DROP :)
ALTER TABLE HWSales
DROP CONSTRAINT FK_OrderID

ALTER TABLE HWSales
DROP COLUMN OrderID

ALTER TABLE HWSales
ADD OrderID INT

ALTER TABLE HWSales
ADD CONSTRAINT FK_OrderID FOREIGN KEY(OrderID) REFERENCES HWOrders(OrderId)



