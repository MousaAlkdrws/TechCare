-- =============================================
-- TechCare/Database/01_CreateTables/03_EmployeeRoles.sql
-- =============================================


CREATE TABLE [TechCare].[EmployeeRoles] (
    [RoleID] INT IDENTITY(1,1) NOT NULL,
    [JobTitle] NVARCHAR(100) NOT NULL
);
GO
