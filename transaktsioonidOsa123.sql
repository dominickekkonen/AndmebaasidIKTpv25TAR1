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

insert into tblArveldusarve(KontoID,KliendiNr,Omanik,Saldo) 
values(1,201,'Mari Maasikas',500.00)

--teine tabel
CREATE TABLE tblHoiusarve (
    KontoId INT PRIMARY KEY not null,
    KliendiNr int,
    Omanik nvarchar(30),
    Saldo decimal(10,2) not null
);

insert into tblHoiusarve(KontoID,KliendiNr,Omanik,Saldo) 
values(1,201,'Mari Maasikas',1000.00)

select * from tblArveldusarve
select * from tblHoiusarve

--protseduur

CREATE PROCEDURE spUlekanne
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
        UPDATE tblHoiusarve
        SET Saldo = Saldo - 200.00
        WHERE KliendiNr = 201;

        UPDATE tblArveldusarve
        SET Saldo = Saldo + 200.00
        WHERE KliendiNr = 201;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH;
END;

--käivita protseduur
EXEC spUlekanne
select * from tblArveldusarve
select * from tblHoiusarve

--check pirangud
ALTER TABLE dbo.tblArveldusarve
ADD CONSTRAINT CK_Arveldusarve_Saldo
CHECK (Saldo >= 0);

ALTER TABLE dbo.tblHoiusarve
ADD CONSTRAINT CK_Hoiusarve_Saldo
CHECK (Saldo >= 0);

--protseduuri muudamine
ALTER PROCEDURE spUlekanne
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblHoiusarve
        SET Saldo = Saldo + 1000.00
        WHERE KliendiNr = 201;

        UPDATE tblArveldusarve
        SET Saldo = Saldo - 1000.00
        WHERE KliendiNr = 201;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH;
END;

--käivita protseduur
EXEC spUlekanne
select * from tblHoiusarve
select * from tblArveldusarve

--ilma protseduuri
UPDATE tblArveldusarve
SET Saldo = Saldo - 1000.00
WHERE KliendiNr = 201;

UPDATE tblHoiusarve
SET Saldo = Saldo - 1000.00
WHERE KliendiNr = 201;

select * from tblHoiusarve
select * from tblArveldusarve

--summa paraameter
ALTER PROCEDURE spUlekanne
    @Summa DECIMAL(10,2)
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblHoiusarve
        SET Saldo = Saldo + @Summa
        WHERE KliendiNr = 201;

        UPDATE tblArveldusarve
        SET Saldo = Saldo - @Summa
        WHERE KliendiNr = 201;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH;
END;

--käivita protseduur
EXEC dbo.spUlekanne @Summa = 50;
SELECT * FROM dbo.tblHoiusarve;
SELECT * FROM dbo.tblArveldusarve;
