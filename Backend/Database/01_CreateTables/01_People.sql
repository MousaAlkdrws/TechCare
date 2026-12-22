

-- =============================================
-- TechCare/Database/01_CreateTables/01_Person.sql
-- =============================================


CREATE TABLE [TechCare].[People] (
    [PersonID] INT IDENTITY(1,1) NOT NULL,
    [FirstName] NVARCHAR(100) NOT NULL,
    [LastName] NVARCHAR(100) NOT NULL,
    [Gender] char(1),
    [Phone] NVARCHAR(20) NULL,
    [Email] NVARCHAR(150) NULL,
    [Address] NVARCHAR(255) NULL
);

GO

