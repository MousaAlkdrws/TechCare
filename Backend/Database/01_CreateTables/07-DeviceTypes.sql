-- =============================================
-- TechCare/Database/01_CreateTables/DeviceTypes.sql
-- =============================================


CREATE TABLE [TechCare].[DeviceTypes] (
    [DeviceTypeID] INT IDENTITY(1,1) NOT NULL,
    [TypeTitle] NVARCHAR(100) NOT NULL
);
GO
