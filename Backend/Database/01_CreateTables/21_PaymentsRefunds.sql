-- =============================================
-- TechCare/Database/01_CreateTables/16_PaymentRefunds.sql
-- =============================================



CREATE TABLE [TechCare].[PaymentRefunds] (
    [RefundID] INT IDENTITY(1,1) NOT NULL,
    [PaymentID] INT NOT NULL,
    [CustomerID] INT NOT NULL,
    [Amount] DECIMAL(18,2) NOT NULL,
    [RefundDate] DATETIME NOT NULL DEFAULT SYSDATETIME(),
    [Reason] NVARCHAR(500) NULL
);
GO