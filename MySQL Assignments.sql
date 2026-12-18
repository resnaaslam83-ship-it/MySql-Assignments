//DDL COMMANDS

CREATE DATABASE employee;
USE employee;
CREATE TABLE Departments(Department_ID int primary key,Department_name varchar(100));
CREATE TABLE Location(Location_ID int primary key,Location varchar(30));
CREATE TABLE Employees(Employee_ID int primary key,Employee_name varchar(50),Gender ENUM('M','F'),Age int,Hire_date date,Designation varchar(100),Department_ID int,Location_ID int,Salary decimal(10,2),FOREIGN KEY (Department_ID)REFERENCES Departments(Department_ID),FOREIGN KEY(Location_ID)REFERENCES Location(Location_ID));
SELECT * FROM Departments;
SELECT * FROM Location;
SELECT * FROM Employees;
ALTER TABLE Employees ADD email varchar(100);
ALTER TABLE Employees modify Designation varchar(255);
ALTER TABLE Employees DROP column Age;
ALTER TABLE Employees RENAME column Hire_date TO Date_Of_Joining;
RENAME TABLE Departments TO Department_Info;
SELECT * FROM Department_Info;
RENAME TABLE Location TO Locations;
TRUNCATE TABLE Employees;
DROP TABLE Employees;
DROP DATABASE employee;

//CONSTRAINTS

DROP DATABASE IF exists employee;
CREATE DATABASE employee;
USE employee;
CREATE TABLE Departments(department_id int primary key,department_name varchar(100) not null unique);
CREATE TABLE Location(location_id int auto_increment PRIMARY KEY,Location VARCHAR(30) NOT NULL UNIQUE);
CREATE TABLE Employees(employee_ID int primary key,employee_name varchar(50) not null ,gender ENUM('M','F'),age int check(age>=18),hire_date date default (current_date),Designation varchar(100),Department_ID int,Location_ID int,Salary decimal(10,2),FOREIGN KEY (department_id)REFERENCES Departments(department_id),FOREIGN KEY(location_id)REFERENCES Location(location_id));
INSERT INTO Departments VALUES(1,'Finance');
INSERT INTO Departments VALUES(2,'IT');
INSERT INTO Departments VALUES(3,'HR');
INSERT INTO Departments VALUES(4,'Sales');
INSERT INTO Departments VALUES(5,'Marketing');
select * from Departments;
INSERT INTO Location VALUES(1,'Dubai');
INSERT INTO Location VALUES(2,'Kochi');
INSERT INTO Location VALUES(3,'Banglore');
INSERT INTO Location VALUES(4,'Chennai');
INSERT INTO Location VALUES(5,'Delhi');
select * from Location;
INSERT INTO Employees values(1, 'Arun', 'M', 28, '2015-05-10', 'Data Analyst', 1, 1, 60000);
INSERT INTO Employees values(2, 'Priya', 'F', 25, '2018-03-15', 'HR Analyst', 3, 2, 45000);
INSERT INTO Employees values(3, 'Rahul', 'M', 32, '2014-07-20', 'Software Developer', 2, 3, 75000);
INSERT INTO Employees values(4, 'Anjali', 'F', 27, '2019-01-12', 'Business Analyst', 4, 4, 55000);
INSERT INTO Employees values(5, 'Vishnu', 'M', 30, '2016-08-25', 'Financial Analyst', 1, 5, 65000);
INSERT INTO Employees values(6, 'Sneha', 'F', 24, '2018-06-18', 'Data Analyst', 2, 1, 50000);
INSERT INTO Employees values(7, 'Kiran', 'M', 35, '2013-11-05', 'Manager', 3, 2, 85000);
INSERT INTO Employees values(8, 'Meera', 'F', 29, '2017-04-22', 'Sales Executive', 4, 3, 48000);
INSERT INTO Employees values(9, 'Akhil', 'M', 26, '2018-09-10', 'Business Analyst', 5, 4, 52000);
INSERT INTO Employees values(10, 'Divya', 'F', 28, '2015-02-14', 'Accountant', 1, 5, 58000);
select * from Employees;
select distinct Salary from Employees; 
select Age as Employee_Age,Salary as Employee_Salary from Employees;
SELECT * FROM Employees WHERE salary > 50000 AND hire_date < '2016-01-01';
SELECT employee_id, employee_name, designation FROM Employees WHERE designation IS NULL;
SELECT * FROM Employees ORDER BY Department_id ASC, Salary DESC;
SELECT * FROM Employees WHERE YEAR(Hire_Date) = 2018 ORDER BY Hire_Date ASC LIMIT 5;
SELECT SUM(e.Salary) AS Total_Finance_Salary FROM Employees e INNER JOIN Departments d ON e.Department_ID = d.Department_ID WHERE d.Department_name = 'Finance';
SELECT MIN(Age) AS Minimum_Age FROM Employees;
SELECT Location, MAX(Salary) AS Maximum_Salary FROM Employees e JOIN Location l ON e.Location_ID = l.Location_ID GROUP BY Location;
SELECT Designation,AVG(Salary) AS Average_Salary FROM Employees WHERE Designation LIKE '%Analyst%' GROUP BY Designation;
SELECT d.department_name, COUNT(e.employee_id) AS Total_Employees FROM Departments d LEFT JOIN Employees e ON d.department_id = e.department_id GROUP BY d.department_id, d.department_name HAVING COUNT(e.employee_id) < 3;
SELECT l.location,AVG(e.age) AS Average_Age FROM Employees e JOIN Location l ON e.location_id = l.location_id WHERE e.gender = 'F' GROUP BY l.location HAVING AVG(e.age) < 30;
SELECT e.employee_name, e.designation, d.department_name FROM Employees e INNER JOIN Departments d ON e.department_id = d.department_id;
SELECT d.department_name,COUNT(e.employee_id) AS Total_Employees FROM Departments d LEFT JOIN Employees e ON d.department_id = e.department_id GROUP BY d.department_id, d.department_name;
SELECT l.location,e.employee_name FROM Employees e RIGHT JOIN Location l ON e.location_id = l.location_id;











