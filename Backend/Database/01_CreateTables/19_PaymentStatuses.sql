-- =============================================
-- TechCare/Database/01_CreateTables/PaymentStatuses.sql
-- =============================================


CREATE TABLE [TechCare].[PaymentStatuses] (
    [StatusID] INT IDENTITY(1,1) NOT NULL,
    [StatusTitle] NVARCHAR(50) NOT NULL
);
GO
