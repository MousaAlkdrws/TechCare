-- =============================================
-- TechCare/Database/01_CreateTables/08_Parts.sql
-- =============================================



CREATE TABLE [Inventory].[Parts] (
    [PartID] INT IDENTITY(1,1) NOT NULL,
    [PartName] NVARCHAR(150) NOT NULL,
    [PartCode] NVARCHAR(100) NOT NULL,
    [QuantityInStock] INT NOT NULL DEFAULT 0,
    [Cost] DECIMAL(18,2) NOT NULL,
    [SellingPrice] DECIMAL(18,2) NOT NULL,
    [IsActive] BIT NOT NULL DEFAULT 1
);
GO