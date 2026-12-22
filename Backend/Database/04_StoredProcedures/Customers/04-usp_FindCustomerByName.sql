
-- 01_Find Customer By Name

CREATE OR ALTER PROCEDURE [TechCare].[usp_FindCustomerByName] 

                    @CustomerName NVARCHAR(101)
AS
BEGIN

    SET NOCOUNT ON;

    SET @CustomerName = NULLIF(TRIM(@CustomerName), N'');

    IF @CustomerName IS NULL
        THROW 50001, 'Customer name is required', 1;

    IF LEN(@CustomerName) > 100
        THROW 50002, 'Customer name cannot exceed 100 char', 1;

    SELECT  C.CustomerID,
            C.PersonID,
            C.CreatedAt,
            C.IsActive,
            P.FirstName,
            P.LastName,
            P.Phone,
            P.Gender,
            P.Email,
            P.Address
    FROM TechCare.Customers AS C INNER JOIN TechCare.People AS P
    ON c.PersonID = p.PersonID
    WHERE CONCAT(p.[FirstName], ' ' ,p.[LastName]) = @CustomerName;


END
