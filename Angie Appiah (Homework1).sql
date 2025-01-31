--Create a database and name it SQLTraining
create database SQLTraining
Go
--HOMEWORK1 (Angela Appiah)
--Create tables Noble, Games, World

Create table Noble
(year Int,
subject varchar(50) Null,
winner varchar(50) Null
)

--Insert Data Into Noble
INSERT into Noble
(year, subject, winner)
values
('1960', 'Chemistry', 'Willard F. Libby'),
('1961', 'Literature', 'Saint-John Perse'),
('1962', 'Medicine', 'Sir Frank Macfariane Burnet'),
('1963', 'Medicine', 'Peter Madawar')

-- Q1 Write a query to show the year 1962
Select * from Noble WHERE year='1962'

--Q2 Write a query to show the subject of Medicine
select * from Noble WHERE subject='Medicine'

--Q3 Write a query to show the latest year in the Noble table
Select MAX(year) FROM Noble

--Q4 Add the next Noble winner in the year 2024, the subject should be Economi
INSERT into Noble (year, subject,winner)
values
('2024','Economi', 'Kiesha King')

--Q5 Create a VIEW and name it vwOldNoble,this should only include records showing year before 1962

Create VIEW vwOldNoble AS
Select *
FROM Noble
WHERE year < 1962

--Q6 Write a query to show the number of records in the Noble table
Select COUNT(*) FROM Noble

--Q7 Write a query to show result which would exclude medicine.
Select * From Noble WHERE subject != 'Medicine'

--Homework2
Create Table Games
(year INT, city Varchar(50))

--Put Values into Games

INSERT Into Games(
year, city)
values (2000, 'Sydney'),
 (2004, 'Athens'),
 (2008, 'Beijing'),
 (2012, 'London')

 --Q1. Write a query to show the year 2004
 Select year From Games WHERE year= '2004'

--Q2. Write a query to show the city of London
Select city From Games WHERE city= 'London'

--Q3. Write a query to show the latest year in the games table
Select MAX(year) From Games

--Q4. Add the next Olympic games, in the year 2024, which will be held in the city of Paris.
Insert Into Games
(year, city)
values
(2024, 'Paris')

--Q5. Create a VIEW and name it wOldGames, this should only include records showing year before 2008
Create VIEW wOldGames AS
Select * From Games WHERE year < 2008

--Q6. Write a query to show the number of records in the Games table
Select COUNT(*) From Games 

--Q7. Write a query to show result which would exclude London and Athens
Select * From Games WHERE city NOT IN ('London','Athens') 

--Homework3
--Create Table World
Create Table World (
    CountryName Varchar(50),
    Continent Varchar(50),
    Area bigint,
    Population Int,
    Gdp bigint
)

Insert Into World (CountryName, Continent, Area, Population, Gdp) 
Values
('Afghanistan', 'Asia', 652230, 25500100, 20343000000),
('Albania', 'Europe', 28748, 2831741, 12960000000),
('Algeria', 'Africa', 2381741, 37100000, 188681000000),
('Andorra', 'Europe', 468, 78115, 3712000000),
('Angola', 'Africa', 1246700, 20609294, 100990000000)


--Q1. Write a query to show the area of 468
Select Area FROM World WHERE Area = 468 

--Q2. Write a query to show the county name of Angola
Select CountryName FROM World WHERE CountryName = 'Angola'

--Q3. Write a query to show the country with the lowest Gdp in the world table
Select MIN(Gdp) From World

--Q4. Create a VIEW and name it vwlowGdpCountries this should only include record with the lowest GDP
Create VIEW vwlowGdpCountries AS
Select * FROM World 
WHERE Gdp = (Select MIN(Gdp) FROM World)


--Q5. Write a query to show the number of records in the World table
Select COUNT(*) From World 