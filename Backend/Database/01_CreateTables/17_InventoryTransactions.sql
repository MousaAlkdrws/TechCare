-- =============================================
-- TechCare/Database/01_CreateTables/13_InventoryTransactions.sql
-- =============================================



CREATE TABLE [Inventory].[InventoryTransactions] (
    [TransactionID] INT IDENTITY(1,1) NOT NULL,
    [PartID] INT NOT NULL,
    [RepairOrderID] INT NULL,
    [TransactionTypeID] INT NOT NULL,
    [Quantity] BIGINT NOT NULL,
    [TransactionDate] DATETIME NOT NULL DEFAULT SYSDATETIME(),
    [Notes] NVARCHAR(500) NULL
);
GO