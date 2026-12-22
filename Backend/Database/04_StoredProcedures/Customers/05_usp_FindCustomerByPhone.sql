
-- 01_Find Customer By Phone Number

CREATE OR ALTER PROCEDURE [TechCare].[usp_FindCustomerByPhone] 

                    @CustomerPhone NVARCHAR(31)
AS
BEGIN

    SET NOCOUNT ON;

    SET @CustomerPhone = NULLIF(TRIM(@CustomerPhone), N'');

    IF @CustomerPhone IS NULL
        THROW 50001, 'Customer name is required', 1;

    IF LEN(@CustomerPhone) > 30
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
    WHERE [P].[Phone] = @CustomerPhone;


END
