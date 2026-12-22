-- =============================================
-- TechCare/Database/01_CreateTables/RepairOrderStatuses.sql
-- =============================================


CREATE TABLE [TechCare].[RepairOrderStatuses] (
    [StatusID] INT IDENTITY(1,1) NOT NULL,
    [StatusTitle] NVARCHAR(100) NOT NULL
);
GO
