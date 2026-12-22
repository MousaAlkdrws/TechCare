
USE [TechCare];
GO

/* =====================================================
   1. Employee Roles
   ===================================================== */

INSERT INTO [TechCare].[EmployeeRoles]
    ([JobTitle])
VALUES
    (N'Manager'),
    (N'Receptionist'),
    (N'Technician'),
    (N'Accountant');
GO



/* =====================================================
   2. Device Types
   ===================================================== */

INSERT INTO [TechCare].[DeviceTypes]
    ([TypeName])
VALUES
    (N'Laptop'),
    (N'Desktop'),
    (N'Monitor'),
    (N'Printer');
GO



/* =====================================================
   3. Diagnostic Statuses
   ===================================================== */

INSERT INTO [TechCare].[DiagnosticStatuses]
    ([StatusName])
VALUES
    (N'Pending'),
    (N'InProgress'),
    (N'Completed'),
    (N'Cancelled');
GO



/* =====================================================
   4. Payment Statuses
   ===================================================== */

INSERT INTO [TechCare].[PaymentStatuses]
    ([StatusName])
VALUES
    (N'Pending'),
    (N'Paid'),
    (N'Failed'),
    (N'Refunded');
GO



/* =====================================================
   5. Payment Methods
   ===================================================== */

INSERT INTO [TechCare].[PaymentMethods]
    ([MethodName])
VALUES
    (N'Cash'),
    (N'Card'),
    (N'Bank Transfer'),
    (N'E-Wallet');
GO



/* =====================================================
   6. Repair Order Statuses
   ===================================================== */

INSERT INTO [TechCare].[RepairOrderStatuses]
    ([StatusName])
VALUES
    (N'Pending'),
    (N'InProgress'),
    (N'Ready'),
    (N'Delivered'),
    (N'Cancelled');
GO



/* =====================================================
   7. Inventory Transaction Types
   ===================================================== */


INSERT INTO [Inventory].[InventoryTransactionTypes]
    ([TypeName])
VALUES
    (N'PurchaseIn'),
    (N'RepairOut'),
    (N'ReturnIn'),
    (N'AdjustmentIn'),
    (N'AdjustmentOut');
GO
