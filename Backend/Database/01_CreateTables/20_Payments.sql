-- =============================================
-- TechCare/Database/01_CreateTables/15_Payments.sql
-- =============================================



CREATE TABLE [TechCare].[Payments] (
    [PaymentID] INT IDENTITY(1,1) NOT NULL,
    [RepairOrderID] INT NOT NULL,
    [Amount] DECIMAL(18,2) NOT NULL,
    [PaymentMethodID] INT NOT NULL,
    [PaymentDate] DATETIME NOT NULL DEFAULT SYSDATETIME(),
    [StatusID] INT NOT NULL,
    [ReferenceNumber] NVARCHAR(100) NULL
);
GO