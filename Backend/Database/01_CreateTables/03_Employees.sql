-- =============================================
-- TechCare/Database/01_CreateTables/03_Employees.sql
-- =============================================


CREATE TABLE [TechCare].[Employees] (
    [EmployeeID] INT IDENTITY(1,1) NOT NULL,
    [PersonID] INT NOT NULL,
    [RoleID] INT NOT NULL,
    [HireDate] DATE NOT NULL DEFAULT CAST(SYSDATETIME() As DATE),
    [FireDate] DATE NULL,
    [IsActive] BIT NOT NULL DEFAULT 1
);

GO
