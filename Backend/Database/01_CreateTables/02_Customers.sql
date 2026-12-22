
-- =============================================
-- TechCare/Database/01_CreateTables/02_Customer.sql
-- =============================================


CREATE TABLE [TechCare].[Customers] (
    [CustomerID] INT IDENTITY(1,1) NOT NULL,
    [PersonID] INT NOT NULL,
    [CreatedAt] DATETIME NOT NULL DEFAULT GETDATE()
);
GO


