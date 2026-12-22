-- =============================================
-- TechCare/Database/01_CreateTables/04_Users.sql
-- =============================================


CREATE TABLE [TechCare].[Users] (
    [UserID] INT IDENTITY(1,1) NOT NULL,
    [PersonID] INT NOT NULL UNIQUE,
    [Username] NVARCHAR(100) NOT NULL UNIQUE,
    [PasswordHash] NVARCHAR(255) NOT NULL,
    [IsActive] BIT NOT NULL DEFAULT 1
);
GO