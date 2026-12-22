
-- 01_Add Customer

CREATE OR ALTER PROCEDURE [TechCare].[usp_AddCustomer](

                    -- Take the parameters
                    @FirstName NVARCHAR(51),
                    @LastName NVARCHAR(51),
                    @Phone NVARCHAR(31),
                    @Gender CHAR(2),
                    @Email NVARCHAR(151) = NULL,
                    @Address NVARCHAR(501) = NULL)
AS
BEGIN

    SET NOCOUNT ON; -- Donot show the effected rows messages
    SET XACT_ABORT ON; -- If runTime error happen rollback 

    -- INPUT NORMALIZATION --

    SET @FirstName = NULLIF(Trim(@FirstName), N'');
    SET @LastName  = NULLIF(TRIM(@LastName), N'');
    SET @Gender    = NULLIF(UPPER(TRIM(@Gender)) ,N'');
    SET @Phone     = NULLIF(TRIM(@Phone), N'');
    SET @Email     = NULLIF(TRIM(@Email), N'');
    SET @Address   = NULLIF(TRIM(@Address), N'');

    -- Validate Inputs -- ERROR NUMBER -- 1 - 99

    IF @FirstName IS NULL 
        THROW 50001, 'First name is required', 1;

    IF @LastName IS NULL 
        THROW 50002, 'Last name is required', 1;

    IF @Phone IS NULL 
        THROW 50003, 'Phone number is required', 1;

    IF @Gender IS NULL
        THROW 50004, 'Gender is required', 1;

    -- Validate Length -- ERROR NUMBER -- 100 - 199

    IF LEN(@FirstName) > 50 -- LEN gives you the text len only if you want to ge the
        THROW 50101, 'First name cannot exceed 50 char', 1;

    IF LEN(@LastName) > 50
        THROW 50102, 'Last name cannot exceed 50 char', 1;

    IF LEN(@Phone) > 30
        THROW 50103, 'Phone cannot exceed 30 char', 1;

    IF LEN(@Email) > 150
        THROW 50104, 'Email cannot exceed 150 char', 1;

    IF LEN(@Address) > 500
        THROW 50105, 'Address cannot exceed 500 char', 1;


        -- Domain Validation ERROR NUMBER -- 200 - 299

    IF @Gender NOT IN (N'F', N'M')
            THROW 50201, 'Gender value is not valid', 1; 


    DECLARE @InsertedPerson TABLE
    (
        PersonID INT,
        FirstName NVARCHAR(50),
        LastName NVARCHAR(50),
        Phone NVARCHAR(30),
        Gender CHAR(1),
        Email NVARCHAR(150),
        Address NVARCHAR(500)
    )

    BEGIN TRY

    BEGIN TRANSACTION

    INSERT INTO [TechCare].[People] ([FirstName], [LastName], [Gender], [Phone], [Email], [Address])

    OUTPUT  INSERTED.PersonID,
            INSERTED.FirstName,
            INSERTED.LastName, 
            INSERTED.Phone, 
            INSERTED.Gender,
            INSERTED.Email, 
            INSERTED.Address
            

    INTO    @InsertedPerson
        (
            [PersonID],
            [FirstName],
            [LastName],
            [Phone],
            [Gender],
            [Email],
            [Address]
        )

    VALUES(@FirstName, @LastName, @Gender, @Phone, @Email, @Address);

--    DECLARE @PersonID INT = CONVERT(INT, SCOPE_IDENTITY()); -- Numeric
    DECLARE @PersonID INT = (SELECT PersonID FROM @InsertedPerson); -- Numeric

    IF @PersonID IS NULL
        THROW 50005, 'Failed to retrieve person ID', 1; --- Check on this is null

    INSERT INTO [TechCare].[Customers] ([PersonID])
    VALUES(@PersonID);

    COMMIT TRANSACTION;
        
    END TRY

    BEGIN CATCH

        IF XACT_STATE() <> 0 -- -1 1
            ROLLBACK TRANSACTION;

        THROW;

    END CATCH

     SELECT                --- Put the select statement the last thing
    C.CustomerID,
    C.PersonID,
    C.CreatedAt,
    C.IsActive,
    P.FirstName,
    P.LastName,
    P.Phone,
    P.Gender,
    P.Email,
    P.Address

    From [TechCare].[Customers] C INNER JOIN @InsertedPerson P
    ON C.PersonID = P.PersonID
    WHERE C.PersonID = @PersonID;
    
END