-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Loomise aeg: Dets 03, 2026 kell 10:41 EL
-- Serveri versioon: 10.4.32-MariaDB
-- PHP versioon: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Andmebaas: `transaktsioonidmihhailenko_xampp`
--

DELIMITER $$
--
-- Toimingud
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `spOstaToode` (IN `p_toode_id` INT, IN `p_kogus` INT)   BEGIN
    DECLARE v_viga TEXT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_viga = MESSAGE_TEXT;
        ROLLBACK;
        SELECT v_viga AS Veateade;
    END;

    START TRANSACTION;

    UPDATE tbltellimus
    SET Kogus = Kogus + p_kogus
    WHERE ToodeId = p_toode_id;

    UPDATE tblladu
    SET Kogus = Kogus - p_kogus
    WHERE ToodeId = p_toode_id;

    COMMIT;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `spUlekanne` (IN `p_summa` DECIMAL(10,2))   BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;

    START TRANSACTION;

    UPDATE tblhoiusarve
    SET Saldo = Saldo + p_summa
    WHERE KliendiNr = 201;

    UPDATE tblarveldusarve
    SET Saldo = Saldo - p_summa
    WHERE KliendiNr = 201;

    COMMIT;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `spUpdateAddress` ()  MODIFIES SQL DATA BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION, SQLWARNING
    BEGIN
        ROLLBACK;
    END;

    START TRANSACTION;

    UPDATE tblmailingaddress
    SET City = 'LONDON12'
    WHERE EmployeeNumber = 101;

    UPDATE tblphysicaladdress
    SET City = 'LONDON LONDON'
    WHERE EmployeeNumber = 101;

    COMMIT;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblarveldusarve`
--

CREATE TABLE `tblarveldusarve` (
  `KontoId` int(11) NOT NULL,
  `KliendiNr` int(11) DEFAULT NULL,
  `Omanik` varchar(30) DEFAULT NULL,
  `Saldo` decimal(10,2) DEFAULT NULL CHECK (`Saldo` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `tblarveldusarve`
--

INSERT INTO `tblarveldusarve` (`KontoId`, `KliendiNr`, `Omanik`, `Saldo`) VALUES
(1, 201, 'Mari Maasikas', 200.00);

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblhoiusarve`
--

CREATE TABLE `tblhoiusarve` (
  `KontoId` int(11) NOT NULL,
  `KliendiNr` int(11) DEFAULT NULL,
  `Omanik` varchar(30) DEFAULT NULL,
  `Saldo` decimal(10,2) DEFAULT NULL CHECK (`Saldo` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `tblhoiusarve`
--

INSERT INTO `tblhoiusarve` (`KontoId`, `KliendiNr`, `Omanik`, `Saldo`) VALUES
(1, 201, 'Mari Maasikas', 2300.00);

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblladu`
--

CREATE TABLE `tblladu` (
  `ToodeId` int(11) NOT NULL,
  `Nimetus` varchar(50) DEFAULT NULL,
  `Hind` decimal(10,2) DEFAULT NULL,
  `Kogus` int(11) DEFAULT NULL CHECK (`Kogus` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `tblladu`
--

INSERT INTO `tblladu` (`ToodeId`, `Nimetus`, `Hind`, `Kogus`) VALUES
(1, 'Klaviatuur', 49.99, 7),
(2, 'Hiir', 29.99, 15),
(3, 'Monitor', 199.99, 5);

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblmailingaddress`
--

CREATE TABLE `tblmailingaddress` (
  `AddressId` int(11) NOT NULL,
  `EmployeeNumber` int(11) DEFAULT NULL,
  `HouseNumber` varchar(50) DEFAULT NULL,
  `StreetAddress` varchar(50) DEFAULT NULL,
  `City` varchar(10) DEFAULT NULL,
  `PostalCode` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `tblmailingaddress`
--

INSERT INTO `tblmailingaddress` (`AddressId`, `EmployeeNumber`, `HouseNumber`, `StreetAddress`, `City`, `PostalCode`) VALUES
(1, 101, '#10', 'King Street', 'LONDON12', 'CR27DW');

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblphysicaladdress`
--

CREATE TABLE `tblphysicaladdress` (
  `AddressId` int(11) NOT NULL,
  `EmployeeNumber` int(11) DEFAULT NULL,
  `HouseNumber` varchar(50) DEFAULT NULL,
  `StreetAddress` varchar(50) DEFAULT NULL,
  `City` varchar(10) DEFAULT NULL,
  `PostalCode` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `tblphysicaladdress`
--

INSERT INTO `tblphysicaladdress` (`AddressId`, `EmployeeNumber`, `HouseNumber`, `StreetAddress`, `City`, `PostalCode`) VALUES
(1, 101, '#10', 'King Street', 'LONDON', 'CR27DW');

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tbltellimus`
--

CREATE TABLE `tbltellimus` (
  `TellimusId` int(11) NOT NULL,
  `ToodeId` int(11) DEFAULT NULL,
  `Nimetus` varchar(50) DEFAULT NULL,
  `Kogus` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `tbltellimus`
--

INSERT INTO `tbltellimus` (`TellimusId`, `ToodeId`, `Nimetus`, `Kogus`) VALUES
(1, 1, 'Klaviatuur', 3),
(2, 2, 'Hiir', 0),
(3, 3, 'Monitor', 0);

--
-- Indeksid tõmmistatud tabelitele
--

--
-- Indeksid tabelile `tblarveldusarve`
--
ALTER TABLE `tblarveldusarve`
  ADD PRIMARY KEY (`KontoId`);

--
-- Indeksid tabelile `tblhoiusarve`
--
ALTER TABLE `tblhoiusarve`
  ADD PRIMARY KEY (`KontoId`);

--
-- Indeksid tabelile `tblladu`
--
ALTER TABLE `tblladu`
  ADD PRIMARY KEY (`ToodeId`);

--
-- Indeksid tabelile `tblmailingaddress`
--
ALTER TABLE `tblmailingaddress`
  ADD PRIMARY KEY (`AddressId`);

--
-- Indeksid tabelile `tblphysicaladdress`
--
ALTER TABLE `tblphysicaladdress`
  ADD PRIMARY KEY (`AddressId`);

--
-- Indeksid tabelile `tbltellimus`
--
ALTER TABLE `tbltellimus`
  ADD PRIMARY KEY (`TellimusId`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
