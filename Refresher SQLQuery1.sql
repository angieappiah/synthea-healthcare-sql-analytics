
--How To Create a Database
Create Database CompanyInfo
Go

--How To Use a Database
Use CompanyInfo

--How To Create a Table
Create Table Pet
(
PetId INT NULL,
PetName VARCHAR(50) NULL,
PetColor VARCHAR(50) NULL,
PetAge INT NULL,
PetStatus VARCHAR (50) NULL,
PetBreed  VARCHAR (50) NULL,
PetGender  VARCHAR (50) NULL
)


--How To Load Data To a Table
Insert Into Pet
(PetId, PetName, PetColor, PetAge, PetStatus, PetBreed, PetGender)
Values
(1,'Jack', 'Brown', 25, 'Alive', 'German Shepherd', 'Male'),
(2,'Tom', 'Blue', 30, 'Dead', 'German Shepherd', 'Female'),
(3,'Jerry', 'Brown', 35, 'Alive', 'African Shepherd', 'Male'),
(4,'Bingo', 'Black', 40, 'Alive', 'German Shepherd', 'Female'),
(5,'Kit', 'Brown', 45, 'Alive', 'Asian Shepherd', 'Male'),
(6,'Don', 'Black', 50, 'Alive', 'German Shepherd', 'Male'),
(7,'Lillie', 'Brown', 55, 'Dead', 'USA Shepherd', 'Female'),
(8,'Shawn', 'White', 60, 'Alive', 'Asian Shepherd', 'Male'),
(9,'Billy', 'Brown', 65, 'Alive', 'German Shepherd', 'Male'),
(10,'Dell', 'White', 70, 'Alive', 'USA Shepherd', 'Male')


--How To Check Data in a Table
Select *
From Pet


-- Write a report Showing pets with PetStatus="Alive'
Select * 
From Pet
WHERE PetStatus = 'Alive'


-- Produce a report showing Pets That are female
Select * 
From Pet
WHERE PetGender = 'Female'

--Produce a report showing pets that are below age 50

Select * 
From Pet
WHERE PetAge < 50 

--Produce a report showing the oldest pets
-- using Outer Query (outside, External or Main Query)
SELECT *
FROM Pet
Where PetAge=
(

-- This is an Inner query (Subquery)
	SELECT MAX(PetAge) As 'Oldest Pet'
	FROM PET
)

-- Another way to show the oldest pet in the table
SELECT TOP 1 *
FROM Pet
ORDER BY PetAge desc

-- Produce a report showing the youngest pet in the table
-- using Outer Query (outside, External or Main Query)

SELECT *
FROM Pet
Where PetAge=
(
-- This is an Inner query (Subquery)
	SELECT MIN(PetAge) As 'Youngest Pet'
	FROM PET
)


-- Produce a View for the report showing Pet Information
-- How to create a view
Create View vwPet AS 
SELECT *
FROM Pet

-- How to check a view
SELECT *
FROM vwPet


--Produce a report showing the ages of (25, 30, 35, 40)
Select * 
From Pet
WHERE PetAge IN (25, 30, 35, 40)

Select * 
From Pet
WHERE PetAge between 25 and 40

--Or
SELECT *
FROM Pet
WHERE PetAge <=40



--DATA FLOW LOGIC
USE SqlTraining

Select * 
FROM Employee

SELECT [employeeid], 
[FirstName], 
[LastName], 
[Gender], 
[Country],
Continent,
CASE
 WHEN [Country]= 'USA' THEN 'Best'
 WHEN [Country]= 'Ghana' THEN 'Good'
 WHEN [Country]= 'China' THEN 'Better'
ELSE 'Bad'
END AS CountryStatus
FROM[dbo].[Employee]

-- Another example of data flow using CASE statement
-- Produce a report showing Job position
-- If Salary is no more than 25,000 show JobsPosition AS Intern
-- If Salary is more than 25,000 but not up to 45,000 show JobsPosition AS Developer
-- If Salary is above 45,000 but below 60,000 show JobPosition AS Senior Developer
-- If Salary is more than 60,000 show JobsPosition AS Manager


SELECT [name], 
[occupation], 
[working_date], 
[working_hours], 
[salary],
CASE
	WHEN SALARY > 60000 THEN 'Manager'
	WHEN Salary <= 25000 THEN 'Intern'
	WHEN (Salary > 25000 AND Salary < 45000) THEN 'Developer'
	WHEN (Salary <= 45000 AND Salary < 60000) THEN 'Senior Developer'
	END AS JobPosition
FROM [dbo].[EmadeConsultingEmployee]

--2nd option

SELECT [name], 
[occupation], 
[working_date], 
[working_hours], 
[salary],
CASE
	WHEN SALARY > 60000 THEN 'Manager'
	WHEN Salary <= 25000 THEN 'Intern'
	WHEN Salary BETWEEN 45000 AND 60000 THEN 'Senior Developer'
	ELSE 'Developer'
	END AS JobPosition
FROM [dbo].[EmadeConsultingEmployee]

-- Data Validation Process (UAT, Gap Analysis and Metrics)
-- EXISTS and NOT EXISTS functions
---Create a table using an existing table



Drop table IF EXISTS EmadeConsultingEmployeeBackup
SELECT * INTO EmadeConsultingEmployeeBackup
FROM [dbo].[EmadeConsultingEmployee]
WHERE working_hours IN (9,10) 

SELECT *
FROM EmadeConsultingEmployeeBackup

-- Gap analysis - What are the records matching in both existing and backup

SELECT * 
FROM EmadeConsultingEmployee AS A
WHERE EXISTS
(SELECT 1
FROM EmadeConsultingEmployeeBackup AS B
WHERE A.working_hours = B.working_hours
)

-- Gap analysis - What are the records not matching in both existing and backup

SELECT * 
FROM EmadeConsultingEmployee AS A
WHERE NOT EXISTS
(SELECT 1
FROM EmadeConsultingEmployeeBackup AS B
WHERE A.working_hours = B.working_hours
)

-- Gap analysis - What are the records matching in both existing and backup
--Using IN and NOT IN operator

SELECT * 
FROM EmadeConsultingEmployee AS A
WHERE working_hours IN
(SELECT working_hours
FROM EmadeConsultingEmployeeBackup AS B
WHERE A.working_hours = B.working_hours
)

-- Gap analysis - What are the records not matching in both existing and backup

SELECT * 
FROM EmadeConsultingEmployee AS A
WHERE working_hours NOT IN
(SELECT working_hours
FROM EmadeConsultingEmployeeBackup AS B
WHERE A.working_hours = B.working_hours
)

--Union and Union ALL 
-- The number of columns have to match in both tables
--Union ALL is used to comnbine records from 2 or more tables. This will also include duplicates.
SELECT *
FROM EmadeConsultingEmployee
UNION ALL
SELECT*
FROM EmadeConsultingEmployeeBackup

--Union is used to comnbine records from 2 or more tables. This will not include duplicates.
SELECT *
FROM EmadeConsultingEmployee
UNION 
SELECT*
FROM EmadeConsultingEmployeeBackup

--Intersect and Except
--Intersect is used to comnbine records from 2 or more tables.
--This will exclude duplicates. This will return common or matching records in both tables

-- Intersect and Exists are the same thing 
SELECT *
FROM EmadeConsultingEmployee
INTERSECT
SELECT*
FROM EmadeConsultingEmployeeBackup

--EXCEPT is used to comnbine records from 2 or more tables. This exclude duplicates and is used to find missing records. 
-- EXCEPT and NOT EXISTS are the same thing

SELECT *
FROM EmadeConsultingEmployee
EXCEPT
SELECT*
FROM EmadeConsultingEmployeeBackup