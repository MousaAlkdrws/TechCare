
-- 01_Update Customer

CREATE OR ALTER PROCEDURE [TechCare].[usp_UpdateCustomer](

                    -- Take the parameters
                    @CustomerID INT, -- TO Find the target person
                    @FirstName NVARCHAR(51),
                    @LastName NVARCHAR(51),
                    @Phone NVARCHAR(31),
                    @Gender CHAR(2),
                    @Email NVARCHAR(151) = NULL,
                    @Address NVARCHAR(501) = NULL)
AS
BEGIN

    SET NOCOUNT ON; -- To prevent sql server messages in the output

    -- Input Normalization

    SET @FirstName = NULLIF(TRIM(@FirstName), N'');
    SET @LastName  = NULLIF(TRIM(@LastName), N'');
    SET @Phone     = NULLIF(TRIM(@Phone), N'');
    SET @Gender    = NULLIF(UPPER(TRIM(@Gender)), N'');
    SET @Email     = NULLIF(TRIM(@Email), N'');
    SET @Address   = NULLIF(TRIM(@Address), N'');

    -- Validate Inputs -- ERROR NUMBER -- 1 - 99

    IF @CustomerID IS NULL OR @CustomerID <= 0
        THROW 50001, 'Customer id must be greater than 0', 1;

    IF @FirstName IS NULL 
        THROW 50002, 'First name is required', 1;

    IF @LastName IS NULL 
        THROW 50003, 'Last name is required', 1;

    IF @Phone IS NULL 
        THROW 50004, 'Phone number is required', 1;

    IF @Gender IS NULL
        THROW 50005, 'Gender is required', 1;

         --Validate Domain 

    IF @Gender NOT IN (N'F', N'M')
        THROW 50201, 'Gender is not valid', 1;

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

        UPDATE p
            SET FirstName = @FirstName,
                LastName  = @LastName,
                Phone     = @Phone,
                Gender    = @Gender,
                Email     = @Email,
                Address  = @Address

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
            FROM TechCare.People p INNER JOIN TechCare.Customers c
            ON c.PersonID = p.PersonID

        WHERE c.CustomerID = @CustomerID;

        IF @@ROWCOUNT < 1
            THROW 50300, 'Customer not found or no person was updated', 1;

    -- Return

    SELECT c.CustomerID,
           c.PersonID,
           c.CreatedAt,
           p.FirstName,
           p.LastName,
           p.Phone,
           p.Gender,
           p.Email,
           p.Address
    FROM TechCare.Customers c INNER JOIN @InsertedPerson p
    ON c.PersonID = p.PersonID;

END