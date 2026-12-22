-- =============================================
-- TechCare/Database/01_CreateTables/PaymentMethods.sql
-- =============================================


CREATE TABLE [TechCare].[PaymentMethods] (
    [PaymentMethodID] INT IDENTITY(1,1) NOT NULL,
    [MethodName] NVARCHAR(50) NOT NULL,
    [IsActive] BIT NOT NULL DEFAULT 1
);
GO
