--Create a database to store HR information
Create Database Emade_Dev

--create table employee records
Drop Table if exists Employee_Records

Create Table Employee_Records(
First_Name Varchar (50),
Last_Name Varchar (50),
Email Varchar (50),
Department Varchar (50),
Active_Employee varchar(50)
)


--check if table was created successfully
Select * from Employee_Records

--Add data into table
Insert INTO Employee_Records (First_Name, Last_Name,Email, Department, Active_Employee)
Values ('Kay', 'Jones','kay@yahoo.com','Finance', 'true'),
('Louis', 'Stones','stones@gmail.com','IT', 'true'),
('Jay', 'Jones','jay@yahoo.com','Finance', 'true'),
('Annelle', 'Scott','ascott@gmail.com','IT', 'false'),
('Frank', 'Stampley','Frstampley@outlook.com','Finance', 'true'),
('Akua', 'Jack','stones@gmail.com','IT', 'false'),
('Thomas', 'Ray','ray@yahoo.com','Finance', 'false')

--Update a record
Update Employee_Records
Set Last_Name ='Ford'
Where Last_Name = 'Jones'

--Delete a record
Delete FROM Employee_Records
WHERE First_Name = 'Lukas'