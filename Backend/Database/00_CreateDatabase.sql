-- =============================================
-- TechCare/Database/00_CreateDatabase.sql
-- =============================================



IF DB_ID(N'TechCare') IS NULL
BEGIN
    CREATE DATABASE [TechCare];
END
GO

USE [TechCare];
GO

IF SCHEMA_ID(N'TechCare') IS NULL
BEGIN
    EXEC(N'CREATE SCHEMA [TechCare];');
END
GO

IF SCHEMA_ID(N'Inventory') IS NULL
BEGIN
    EXEC(N'CREATE SCHEMA [Inventory];');
END
GO
