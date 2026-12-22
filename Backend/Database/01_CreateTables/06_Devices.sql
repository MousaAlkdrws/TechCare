-- =============================================
-- TechCare/Database/01_CreateTables/05_Devices.sql
-- =============================================


CREATE TABLE [TechCare].[Devices] (
    [DeviceID] INT IDENTITY(1,1) NOT NULL,
    [CustomerID] INT NOT NULL,
    [DeviceTypeID] INT NOT NULL,
    [Brand] NVARCHAR(100) NULL,
    [Model] NVARCHAR(100) NULL,
    [SerialNumber] NVARCHAR(100) NULL,
    [Description] NVARCHAR(255) NULL,
    [CraetedAt] DATE NOT NULL DEFAULT CAST(SYSDATETIME() As DATE)
);
GO