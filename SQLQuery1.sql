CREATE DATABASE ExampleDB

USE ExampleDB

DROP TABLE Items

CREATE TABLE Items(
    Id INT PRIMARY KEY IDENTITY,
    [Name] NVARCHAR(100) NOT NULL UNIQUE,
    Price DECIMAL(10,2)
);

SELECT * FROM Items

INSERT INTO Items ([Name],Price)
VALUES ('Book',12.50)

INSERT INTO Items ([Name],Price)
VALUES ('Laptop',5000)

INSERT INTO Items ([Name],Price)
VALUES ('Phone',3500)

INSERT INTO Items ([Name],Price)
VALUES ('Cigaratte',19.50)

INSERT INTO Items ([Name],Price) VALUES
('HeadPhones',50),
('Cup',5),
('Lighter',1.50);

SELECT * FROM Items

SELECT MIN(Price) FROM Items AS [min]
SELECT MAX(Price) FROM Items AS [max]
SELECT AVG(Price) FROM Items AS [avg]

SELECT Name FROM Items 
    WHERE Price>4000