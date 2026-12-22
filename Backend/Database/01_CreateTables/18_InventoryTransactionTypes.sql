-- =============================================
-- TechCare/Database/01_CreateTables/18_InventoryTransactionTypes.sql
-- =============================================


CREATE TABLE [Inventory].[InventoryTransactionTypes] (
    [TransactionTypeID] INT IDENTITY(1,1) NOT NULL,
    [TypeName] NVARCHAR(100) NOT NULL
);
GO
