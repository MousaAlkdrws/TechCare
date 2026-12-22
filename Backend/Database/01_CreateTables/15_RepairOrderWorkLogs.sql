-- =============================================
-- TechCare/Database/01_CreateTables/11_RepairOrderWorkLogs.sql
-- =============================================



CREATE TABLE [TechCare].[RepairOrderWorkLogs] (
    [WorkLogID] INT IDENTITY(1,1) NOT NULL,
    [RepairOrderID] INT NOT NULL,
    [EmployeeID] INT NOT NULL,
    [WorkDescription] NVARCHAR(500) NOT NULL,
    [CreatedAt] DATETIME NOT NULL DEFAULT SYSDATETIME()
);
GO