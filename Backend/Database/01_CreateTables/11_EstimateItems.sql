-- =============================================
-- TechCare/Database/01_CreateTables/09_EstimateItems.sql
-- =============================================


CREATE TABLE [TechCare].[EstimateItems] (
    [EstimateItemID] INT IDENTITY(1,1) NOT NULL,
    [EstimateID] INT NOT NULL,
    [PartID] INT NULL,
    [ItemType] NVARCHAR(30) NOT NULL,
    [Description] NVARCHAR(255) NOT NULL,
    [Quantity] BIGINT NOT NULL,
    [UnitPrice] DECIMAL(18,2) NOT NULL,
    [TotalPrice] DECIMAL(18,2) NOT NULL
);
GO
