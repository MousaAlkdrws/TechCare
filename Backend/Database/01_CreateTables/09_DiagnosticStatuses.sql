-- =============================================
-- TechCare/Database/01_CreateTables/DiagnosticStatuses.sql
-- =============================================


CREATE TABLE [TechCare].[DiagnosticStatuses] (
    [DiagnosticStatusID] INT IDENTITY(1,1) NOT NULL,
    [StatusTitle] NVARCHAR(100) NOT NULL
);
GO
