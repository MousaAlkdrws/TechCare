
-- 01_Find Customer By Name

CREATE OR ALTER PROCEDURE [TechCare].[usp_FindCustomerByID] 

                    @CustomerID INT
AS
BEGIN

    SET NOCOUNT ON;

    IF @CustomerID IS NULL OR @CustomerID <= 0
        THROW 50001, 'CustomerID is not valid', 1;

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
    ON c.PersonID = P.PersonID
    WHERE C.CustomerID = @CustomerID;


END