create database transaktsioonidOsa123
use transaktsioonidOsa123

--OSA1
--esimene tabel
CREATE TABLE tblMailingAddress (
    aaddressID INT PRIMARY KEY not null,
    tootajaNumber int,
    majaNumber nvarchar(50),
    aadress nvarchar(50),
    linn nvarchar(10),
    postiIndeks nvarchar(50)
);
select * from tblMailingAddress

insert into tblMailingAddress(aaddressID,tootajaNumber,majaNumber,aadress,linn,postiIndeks) 
values(1,101,24,'Pärnu mnt 56','Tallinn',10259)

--teine tabel
CREATE TABLE tblPhysicalAddress (
    aaddressID INT PRIMARY KEY not null,
    tootajaNumber int,
    majaNumber nvarchar(50),
    aadress nvarchar(50),
    linn nvarchar(10),
    postiIndeks nvarchar(50)
);
select * from tblPhysicalAddress

insert into tblPhysicalAddress(aaddressID,tootajaNumber,majaNumber,aadress,linn,postiIndeks) 
values(1,101,24,'Pärnu mnt 56','Tallinn',10259)

--protseduur

CREATE PROCEDURE spUpdateAddress
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
        UPDATE tblMailingAddress
        SET linn = N'LONDON'
        WHERE tootajaNumber = 101;

        UPDATE tblPhysicalAddress
        SET linn = N'LONDON'
        WHERE tootajaNumber = 101;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH;
END;

--käivita protseduur
EXEC spUpdateAddress;
select * from tblMailingAddress
select * from tblPhysicalAddress

--protseduuri muudamine
ALTER PROCEDURE spUpdateAddress
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblMailingAddress
        SET linn = N'LONDON12'
        WHERE tootajaNumber = 101;

        UPDATE tblPhysicalAddress
        SET linn = N'LONDON LONDON'
        WHERE tootajaNumber = 101;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH;
END;

--käivita protseduur
EXEC spUpdateAddress;
select * from tblMailingAddress
select * from tblPhysicalAddress

--ilma transaktsioonita
UPDATE tblMailingAddress
SET linn = N'LONDON12'
WHERE tootajaNumber = 101;

UPDATE tblPhysicalAddress
SET linn = N'LONDON LONDON'
WHERE tootajaNumber = 101;

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

--OSA2
--esimene tabel
CREATE TABLE tblArveldusarve (
    KontoID INT PRIMARY KEY not null,
    KliendiNr int,
    Omanik nvarchar(30),
    Saldo decimal(10,2) not null
);
select * from tblArveldusarve

insert into tblArveldusarve(KontoID,KliendiNr,Omanik) 
values(1,101,24,'Pärnu mnt 56','Tallinn',10259)

--teine tabel
CREATE TABLE tblHoiusarve (
    KontoId INT PRIMARY KEY not null,
    KliendiNr int,
    Omanik nvarchar(30),
    Saldo decimal(10,2) not null
);
select * from tblHoiusarve

insert into tblPhysicalAddress(KontoID,KliendiNr,Omanik)
values(1,101,24,'Pärnu mnt 56','Tallinn',10259)
