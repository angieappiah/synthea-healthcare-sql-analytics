--Angela, test on CRUD
--Create a database to store HR information
Create Database Emade_Dev

--create table employee records
Drop Table if exists Employee_Records

Create Table Employee_Records(
Employee_ID Varchar(5),
First_Name Varchar (50),
Last_Name Varchar (50),
Email Varchar (50),
Department Varchar (50),
Active_Employee varchar(50)
)


--check if table was created successfully
Select * from Employee_Records

--Add data into table
Insert INTO Employee_Records (Employee_ID, First_Name, Last_Name,Email, Department, Active_Employee)
Values ('1','Kay', 'Jones','kay@yahoo.com','Finance', 'true'),
('2','Louis', 'Stones','stones@gmail.com','IT', 'true'),
('3','Jay', 'Jones','jay@yahoo.com','Finance', 'true'),
('4','Annelle', 'Scott','ascott@gmail.com','IT', 'false'),
('5','Frank', 'Stampley','Frstampley@outlook.com','Finance', 'true'),
('6','Akua', 'Jack','stones@gmail.com','IT', 'false'),
('7','Thomas', 'Ray','ray@yahoo.com','Operations', 'false'),
('8','Uziza', 'Fynn','uzizafynn@hotmail.com','Maintenance', 'false'),
('9','Lumen', 'Styles','styles@outlook.com','Management', 'false'),
('10','Jonas', 'Blues','Jbluesyahoo@gmail.com','Finance', 'true')

--Update a record
Update Employee_Records
Set Last_Name ='Ford'
Where Last_Name = 'Jones'

--Delete a record
Delete FROM Employee_Records
WHERE First_Name = 'Lukas'