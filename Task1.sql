CREATE DATABASE Market

USE Market

--1

CREATE TABLE Products (
	Id INT PRIMARY KEY IDENTITY,
	[Name] NVARCHAR(20) NOT NULL UNIQUE,
	Price DECIMAL(10, 2)
)

ALTER TABLE Products ADD Brand VARCHAR(20)

INSERT INTO Products ([Name],Price,Brand) VALUES
('HeadPhones',50,'Apple'),
('Cup',5,'XanCandy'),
('Lighter',1.50,'Criket'),
('Mouse',50,'Logitech'),
('Keyboard',5,'Xrazer'),
('Phone',1.50,'Xiomi'),
('Mac',50,'Apple'),
('VSCode',5,'Microsoft'),
('VS',1.50,'Microsoft'),
('Tea',50,'Champion'),
('SQL',5,'Micrososft'),
('Ball',1.50,'Adidas'),
('Lamp',50,'MyLight'),
('Candy',5,'XanCandy'),
('Juice',1.50,'XanCandy')


SELECT * FROM Products

DELETE FROM Products WHERE Brand='Xrazer' or (Brand='Micrososft' and [Name]='SQL')

UPDATE Products SET Brand='Salam' WHERE Brand='Microsoft'

SELECT AVG(Price) FROM Products

SELECT * FROM Products WHERE Price < (SELECT AVG(Price) FROM Products)

SELECT * FROM Products WHERE Price > 10

SELECT CONCAT ([Name], ' ', Brand) FROM Products WHERE LEN(Brand)>5

SELECT * FROM Products

--2

DROP TABLE Employee

CREATE TABLE Employees(
Id INT PRIMARY KEY IDENTITY,
Fullname NVARCHAR(255) NOT NULL,
Age INT NOT NULL CHECK (Age > 0),
Email VARCHAR(30) UNIQUE NOT NULL,
Salary DECIMAL(10,2) CHECK(Salary BETWEEN 300 AND 2000)
);

INSERT INTO Employees (Fullname,Age,Email,Salary) VALUES
('Sabir Asgarov',22,'sabirsas@gmail.com',1500),
('Khatira Jabbarova',24,'khatiraj@gmail.com',1500),
('Arzu Asgarov',24,'arzua@gmail.com',1100),
('Farid Javadov',23,'faridc@gmail.com',1400),
('Aqsin Khalilov',22,'aqsinkh@gmail.com',1600),
('Nicat Adigozalov',22,'nicata@gmail.com',900),
('Semed Haqverdiyev',22,'semedh@gmail.com',1000)

DELETE FROM Employees WHERE Salary = 1000

UPDATE Employees SET Salary=1300 WHERE Salary=900

USE Market

SELECT Fullname,Salary, (SELECT AVG(Salary) FROM Employees) FROM Employees


SELECT * FROM Employees
