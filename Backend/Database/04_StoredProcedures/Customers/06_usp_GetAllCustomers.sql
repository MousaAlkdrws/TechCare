
-- 01_Get All Customers

CREATE OR ALTER PROCEDURE [TechCare].[usp_GetAllCustomers] 

                    @PageNumber INT = 1,
                    @PageSize INT = 10

AS
BEGIN
    SET NOCOUNT ON;

    IF @PageNumber <= 0 
        THROW 50000, 'Page number must be greater than 0', 1;

    IF @PageSize < 1 AND @PageSize > 100
        THROW 50001, 'Page size must be between  <1> and <100>', 1;
    
    DECLARE @OFFSET INT = ((@PageNumber - 1) * @PageSize);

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
    ON C.PersonID = P.PersonID
    ORDER BY C.CustomerID ASC
    OFFSET @OFFSET ROWS
    FETCH NEXT @PageSize ROWS ONLY;
    

END