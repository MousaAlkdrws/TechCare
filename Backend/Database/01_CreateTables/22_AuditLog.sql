-- =============================================
-- TechCare/Database/01_CreateTables/17_AuditLogs.sql
-- =============================================



CREATE TABLE [TechCare].[AuditLogs] (
    [AuditLogID] INT IDENTITY(1,1) NOT NULL,
    [UserID] INT NOT NULL,
    [Action] NVARCHAR(100) NOT NULL,
    [EntityName] NVARCHAR(100) NOT NULL,
    [RecordID] INT NOT NULL,
    [FieldName] NVARCHAR(100) NULL,
    [OldValue] NVARCHAR(MAX) NULL,
    [NewValue] NVARCHAR(MAX) NULL,
    [Timestamp] DATETIME NOT NULL DEFAULT SYSDATETIME()
);
GO