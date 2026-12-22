-- =============================================
-- TechCare/Database/01_CreateTables/06_Diagnostics.sql
-- =============================================


CREATE TABLE [TechCare].[Diagnostics] (
    [DiagnosticID] INT IDENTITY(1,1) NOT NULL,
    [DeviceID] INT NOT NULL,
    [EmployeeID] INT NOT NULL,
    [ProblemDescription] NVARCHAR(500) NOT NULL,
    [RecommendedWork] NVARCHAR(500) NULL,
    [TechnicalNotes] NVARCHAR(500) NULL,
    [DiagnosticStatusID] INT NOT NULL,
    [DiagnosticDate] DATETIME NOT NULL DEFAULT CAST(SYSDATETIME() AS DATE)
);
GO