CREATE DATABASE TransaktsioonidMihhailenko;
USE TransaktsioonidMihhailenko;

CREATE TABLE tblMailingAddress
(
AddressId int PRIMARY KEY NOT NULL,
EmployeeNumber int,
HouseNumber nvarchar(50),
StreetAddress nvarchar(50),
City nvarchar(10),
PostalCode nvarchar(50)
);

CREATE TABLE tblPhysicalAddress
(
AddressId int PRIMARY KEY NOT NULL,
EmployeeNumber int,
HouseNumber nvarchar(50),
StreetAddress nvarchar(50),
City nvarchar(10),
PostalCode nvarchar(50)
);

INSERT INTO tblMailingAddress
VALUES (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');
INSERT INTO tblPhysicalAddress
VALUES (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');

select * from tblMailingAddress;
select * from tblPhysicalAddress;


CREATE PROCEDURE spUpdateAddress
AS
BEGIN
BEGIN TRY
BEGIN TRANSACTION;

UPDATE tblMailingAddress
SET City = 'LONDON'
WHERE EmployeeNumber = 101;

UPDATE tblPhysicalAddress
SET City = 'LONDON'
WHERE EmployeeNumber = 101;

COMMIT TRANSACTION;
END TRY
BEGIN CATCH
ROLLBACK TRANSACTION;
END CATCH
END;

EXEC spUpdateAddress;

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;


ALTER PROCEDURE spUpdateAddress
AS
BEGIN
BEGIN TRY
BEGIN TRANSACTION;

UPDATE tblMailingAddress
SET City = 'LONDON12'
WHERE EmployeeNumber = 101;

UPDATE tblPhysicalAddress
SET City = 'LONDON LONDON'
WHERE EmployeeNumber = 101;

COMMIT TRANSACTION;
END TRY
BEGIN CATCH
ROLLBACK TRANSACTION;
END CATCH
END;

EXEC spUpdateAddress;

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

UPDATE tblMailingAddress
SET City = 'LONDON12'
WHERE EmployeeNumber = 101;

UPDATE tblPhysicalAddress
SET City = 'LONDON LONDON'
WHERE EmployeeNumber = 101;

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;


--- teine osa
CREATE TABLE tblArveldusarve
(
KontoId int PRIMARY KEY NOT NULL,
KliendiNr int,
Omanik nvarchar(30),
Saldo decimal(10,2) CHECK (Saldo >= 0)
);

CREATE TABLE tblHoiusarve
(
KontoId int PRIMARY KEY NOT NULL,
KliendiNr int,
Omanik nvarchar(30),
Saldo decimal(10,2) CHECK (Saldo >= 0)
);

INSERT INTO tblArveldusarve
VALUES (1, 201, 'Mari Maasikas', 500.00);

INSERT INTO tblHoiusarve
VALUES (1, 201, 'Mari Maasikas', 1000.00);

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

CREATE PROCEDURE spUlekanne
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblHoiusarve
        SET Saldo = Saldo + 200
        WHERE KliendiNr = 201;

        UPDATE tblArveldusarve
        SET Saldo = Saldo - 200
        WHERE KliendiNr = 201;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
    END CATCH
END;

EXEC spUlekanne;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

ALTER PROCEDURE spUlekanne
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblHoiusarve
        SET Saldo = Saldo + 1000
        WHERE KliendiNr = 201;

        UPDATE tblArveldusarve
        SET Saldo = Saldo - 1000
        WHERE KliendiNr = 201;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
    END CATCH
END;

EXEC spUlekanne;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;


UPDATE tblHoiusarve
SET Saldo = Saldo + 1000
WHERE KliendiNr = 201;

UPDATE tblArveldusarve
SET Saldo = Saldo - 1000
WHERE KliendiNr = 201;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;


ALTER PROCEDURE spUlekanne
    @Summa decimal(10,2)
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
        ROLLBACK TRANSACTION;
    END CATCH
END;

EXEC spUlekanne @Summa = 100;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;


-- osa 3
CREATE TABLE tblLadu
(
ToodeId int PRIMARY KEY NOT NULL,
Nimetus nvarchar(50),
Hind decimal(10,2),
Kogus int CHECK (Kogus >= 0)
);

CREATE TABLE tblTellimus
(
TellimusId int PRIMARY KEY NOT NULL,
ToodeId int,
Nimetus nvarchar(50),
Kogus int
);

INSERT INTO tblLadu
VALUES (1, 'Klaviatuur', 49.99, 10),
(2, 'Hiir', 29.99, 15),
(3, 'Monitor', 199.99, 5);

INSERT INTO tblTellimus
VALUES (1, 1, 'Klaviatuur', 0),
(2, 2, 'Hiir', 0),
(3, 3, 'Monitor', 0);

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;


CREATE PROCEDURE spOstaToode
    @ToodeId int,
    @Kogus int
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblTellimus
        SET Kogus = Kogus + @Kogus
        WHERE ToodeId = @ToodeId;

        UPDATE tblLadu
        SET Kogus = Kogus - @Kogus
        WHERE ToodeId = @ToodeId;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;

        SELECT ERROR_MESSAGE();
    END CATCH
END;

EXEC spOstaToode @ToodeId = 1, @Kogus = 3;

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;



EXEC spOstaToode @ToodeId = 1, @Kogus = 20;

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;
