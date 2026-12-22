-- =============================================
-- TechCare/Database/01_CreateTables/07_Estimates.sql
-- =============================================


CREATE TABLE [TechCare].[Estimates] (
    [EstimateID] INT IDENTITY(1,1) NOT NULL,
    [DiagnosticID] INT NOT NULL,
    [TotalAmount] DECIMAL(18,2) NOT NULL,
    [EstimateDate] DATETIME NOT NULL DEFAULT SYSDATETIME(),
    [Status] NVARCHAR(30) NOT NULL,
    [CustomerResponseDate] DATETIME NULL,
    [Notes] NVARCHAR(500) NULL
);
GO