use SqlTraining

-- CRUD (Create, Read, Update, Delete)
-- 
-- How to create a Table

Create Table Pet
(PetID INT Null,
 PetName VARCHAR(30) Null,
 PetColor VARCHAR(30) Null
 )

 -- How to read the data

 Select *
 FROM Pet

 -- How to update or Modify data or add data in a  table

 INSERT into Pet
 (PetID, PetName, PetColor)
 VALUES
 (1, 'Jack', 'Black'),
 (2, 'Smith', 'White'),
 (3, 'Bingo', 'Black'),
 (4, 'Star', 'Brown'),
 (5, 'Moon', 'Black')

 Select*
 FROM Pet

 -- How to Update records

 UPDATE Pet
 SET PetName = 'Sun'
 WHERE PetName = 'Moon'

 SELECT *
 FROM Pet

 -- How to delete records from a table

 DELETE 
 FROM Pet
 WHERE PetName = 'Jack'

 SELECT *
 FROM Pet

 --Stored Procedure - a code that can be re-used.
 -- A code that can be used to hide code for security purposes.
 --To improve performance



Create Procedure sp_PetInfo
AS
SELECT *
FROM Pet

-- How to execute a stored procedure

Exec sp_PetInfo


-- Parametarized stored procedure
use SqlTraining

Select * 
From Noble

Create Procedure spNobelByYear
(
-- Add parameters
@YearAwarded VARCHAR(50)
)
AS
SELECT *
FROM Nobel
WHERE YearAwarded =@YearAwarded

Exec spNobelByYear '1963'