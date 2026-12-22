-- =============================================
-- TechCare/Database/01_CreateTables/10_RepairOrders.sql
-- =============================================



CREATE TABLE [TechCare].[RepairOrders] (
    [RepairOrderID] INT IDENTITY(1,1) NOT NULL,
    [EstimateID] INT NULL,
    [StatusID] INT NOT NULL,
    [CreatedAt] DATETIME NOT NULL DEFAULT CAST(SYSDATETIME() As DATE),
    [StartedAt] DATETIME NULL,
    [CompletedAt] DATETIME NULL,
    [DeliveredAt] DATETIME NULL,
    [Notes] NVARCHAR(500) NULL
);
GO

