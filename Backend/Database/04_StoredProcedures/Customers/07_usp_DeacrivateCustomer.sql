-- Deactivate Customer By ID

CREATE OR ALTER PROCEDURE TechCare.usp_DeactivateCustomer

                    @CustomerID INT
AS
BEGIN

    SET NOCOUNT ON;
    
    IF @CustomerID IS NULL OR @CustomerID <= 0
        THROW 50001, 'Customer id should be greater than 0', 1;

    IF NOT EXISTS(SELECT 1 From TechCare.Customers WHERE CustomerID = @CustomerID AND IsActive = 1)
        THROW 50002, 'Customer not found ', 1;

    UPDATE TechCare.Customers
    SET [IsActive] = 0
    WHERE CustomerID = @CustomerID
    And [IsActive] = 1;

END




-- Deactivate Customer By ID

-- CREATE OR ALTER PROCEDURE usp_DeactivateCustomer

--                     @CustomerID INT
-- AS
-- BEGIN

--     SET NOCOUNT ON;
    
--     IF @CustomerID IS NULL OR @CustomerID <= 0
--         THROW 50001, 'Customer id should be greater than 0', 1;

--     BEGIN TRY 

--         BEGIN TRANSACTION

--             UPDATE TechCare.Customers
--             SET [IsActive] = 0
--             WHERE CustomerID = @CustomerID
--             And [IsActive] = 1;

--             IF @@ROWCOUNT = 0
--             BEGIN

--                 IF NOT EXISTS(SELECT 1 
--                                   From TechCare.Customers 
--                                   WHERE CustomerID = @CustomerID)
--                         THROW 50102, 'Customer not found', 1;

--                 ELSE 
--                     THROW 50101, 'Customer already deactivated', 1;
--             END
                
--         COMMIT TRANSACTION

--     END TRY

--     BEGIN CATCH
        
--         IF XACT_STATE() <> 0
--             ROLLBACK;
        
--         THROW;
--     END CATCH

-- END