-- =============================================
-- TechCare/Database/01_CreateTables/12_UsedParts.sql
-- =============================================



CREATE TABLE [Inventory].[UsedParts] (
    [UsedPartID] INT IDENTITY(1,1) NOT NULL,
    [RepairOrderID] INT NOT NULL,
    [PartID] INT NOT NULL,
    [Quantity] DECIMAL(18,2) NOT NULL,
    [UsedPrice] DECIMAL(18,2) NOT NULL,
    [UsedAt] DATETIME NOT NULL DEFAULT SYSDATETIME()
);
GO