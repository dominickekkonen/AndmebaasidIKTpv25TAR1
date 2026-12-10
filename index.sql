IF OBJECT_ID('tblEmployee') IS NOT NULL
    DROP TABLE tblEmployee;
GO

CREATE TABLE tblEmployee
(
    Id        int PRIMARY KEY,
    FirstName nvarchar(50),
    LastName  nvarchar(50),
    Salary    int,
    Gender    nvarchar(10),
    City      nvarchar(50)
);
GO

-- Id väärtused on meelega segamini (vaja klastreeritud indeksi teemas)
INSERT INTO tblEmployee VALUES (3, 'John',  'Menco',  4500, 'Male',   'New York');
INSERT INTO tblEmployee VALUES (1, 'Sam',   'Grant',  2500, 'Male',   'London');
INSERT INTO tblEmployee VALUES (4, 'Sara',  'Lacy',   5500, 'Female', 'Tokyo');
INSERT INTO tblEmployee VALUES (5, 'Todd',  'Wilson', 3100, 'Male',   'Toronto');
INSERT INTO tblEmployee VALUES (2, 'Pam',   'Hart',   6500, 'Female', 'Sydney');
INSERT INTO tblEmployee VALUES (6, 'Mary',  'Lambeth', 8000, 'Female', 'Tallinn');
INSERT INTO tblEmployee VALUES (7, 'Ben',   'Hoskins', 7000, 'Male',  'Tartu');
GO

SELECT * FROM tblEmployee;

--päring ilma indeksita
SELECT * FROM tblEmployee
WHERE Salary > 5000 AND Salary < 7000;

--loome index
CREATE INDEX IX_tblEmployee_Salary
ON tblEmployee (Salary ASC);

EXECUTE sp_helpindex tblEmployee;

DROP INDEX tblEmployee.IX_tblEmployee_City_GUI;
-- teine kirjaviis:
-- DROP INDEX IX_tblEmployee_City_GUI ON tblEmployee;
EXECUTE sp_helpindex tblEmployee;

--index suures tabelis
SET NOCOUNT ON;
DECLARE @i int = 100;
WHILE @i < 20100
BEGIN
    INSERT INTO tblEmployee
    VALUES (@i, 'Nimi' + CAST(@i AS nvarchar(10)), 'Perenimi',
            1000 + (@i * 37) % 9000, 'Male', 'Linn');
    SET @i = @i + 1;
END;

SELECT * FROM tblEmployee

--kontrolli primaarvõtme indeksit
EXECUTE sp_helpindex 'dbo.tblEmployee';

SELECT TOP 20 Id, FirstName, LastName
FROM dbo.tblEmployee;

--proovin luua teine klastreeritud indeks
DROP INDEX IX_tblEmployee_Salary ON dbo.tblEmployee;
DROP INDEX IX_tblEmployee_cf46594ae73264e3659b ON dbo.tblEmployee;
CREATE CLUSTERED INDEX IX_tblEmployee_LastName ON dbo.tblEmployee (LastName);

SELECT COUNT(*) AS Ridu FROM dbo.tblEmployee;
SELECT COUNT(*) AS Ridu FROM dbo.ProspectiveBuyer;

SELECT TOP 10 Id, FirstName, LastName, Salary, Gender, City
FROM dbo.DimEmployee;


-- 1) vaata primaarvõtme nime
EXECUTE sp_helpindex 'dbo.ProspectiveBuyer';

-- 2) eemalda primaarvõti (asenda nimi sp_helpindex tulemusega)
ALTER TABLE dbo.ProspectiveBuyer
DROP CONSTRAINT PK_ProspectiveBuyer_ProspectiveBuyerKey;

-- 3) loo klastreeritud ühendindeks
CREATE CLUSTERED INDEX IX_ProspectiveBuyer_Gender_YearlyIncome
ON dbo.ProspectiveBuyer (Gender DESC, YearlyIncome ASC);

SELECT TOP 20 ProspectiveBuyerKey, FirstName, Gender, YearlyIncome
FROM dbo.ProspectiveBuyer;

-- 4) taasta algne olukord
DROP INDEX IX_ProspectiveBuyer_Gender_YearlyIncome ON dbo.ProspectiveBuyer;

ALTER TABLE dbo.ProspectiveBuyer
ADD CONSTRAINT PK_ProspectiveBuyer_ProspectiveBuyerKey
PRIMARY KEY CLUSTERED (ProspectiveBuyerKey);
