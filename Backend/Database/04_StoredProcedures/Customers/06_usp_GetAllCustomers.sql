CREATE OR ALTER PROCEDURE [TechCare].[usp_GetAllCustomers]
    @PageNumber INT = 1 ,
    @PageSize   INT = 10,
    @TotalCustomers INT = 0 OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    IF @PageNumber < 1
        THROW 50000, 'Page number must be greater than or equal to 1.', 1;

    IF @PageSize < 1 OR @PageSize > 100
        THROW 50001, 'Page size must be between 1 and 100.', 1;

    DECLARE @Offset INT = (@PageNumber - 1) * @PageSize;

    SELECT
        C.CustomerID,
        C.CreatedAt,
        C.IsActive,
        P.FirstName,
        P.LastName,
        P.Phone,
        (SELECT COUNT(D.DeviceID) FROM TechCare.Devices AS D WHERE C.CustomerID = D.CustomerID) AS DevicesCount
    FROM TechCare.Customers AS C
    INNER JOIN TechCare.People AS P
        ON C.PersonID = P.PersonID
    ORDER BY C.CustomerID ASC
    OFFSET @Offset ROWS
    FETCH NEXT @PageSize ROWS ONLY;

    SELECT @TotalCustomers = COUNT(*) FROM TechCare.Customers;

END