-- =============================================
-- TechCare/Database/02_Relationships/Constraints.sql
-- =============================================



USE [TechCare];
GO

ALTER TABLE [TechCare].[People] ADD CONSTRAINT [PK_People] PRIMARY KEY ([PersonID]);

ALTER TABLE [TechCare].[Customers] ADD CONSTRAINT [PK_Customers] PRIMARY KEY ([CustomerID]);

ALTER TABLE [TechCare].[EmployeeRoles] ADD CONSTRAINT [PK_EmployeeRoles] PRIMARY KEY ([RoleID]);

ALTER TABLE [TechCare].[Employees] ADD CONSTRAINT [PK_Employees] PRIMARY KEY ([EmployeeID]);

ALTER TABLE [TechCare].[Users] ADD CONSTRAINT [PK_Users] PRIMARY KEY ([UserID]);

ALTER TABLE [TechCare].[Devices] ADD CONSTRAINT [PK_Devices] PRIMARY KEY ([DeviceID]);

ALTER TABLE [TechCare].[Diagnostics] ADD CONSTRAINT [PK_Diagnostics] PRIMARY KEY ([DiagnosticID]);

ALTER TABLE [TechCare].[Estimates] ADD CONSTRAINT [PK_Estimates] PRIMARY KEY ([EstimateID]);

ALTER TABLE [Inventory].[Parts] ADD CONSTRAINT [PK_Parts] PRIMARY KEY ([PartID]);

ALTER TABLE [TechCare].[EstimateItems] ADD CONSTRAINT [PK_EstimateItems] PRIMARY KEY ([EstimateItemID]);

ALTER TABLE [TechCare].[RepairOrders] ADD CONSTRAINT [PK_RepairOrders] PRIMARY KEY ([RepairOrderID]);

ALTER TABLE [TechCare].[RepairOrderWorkLogs] ADD CONSTRAINT [PK_RepairOrderWorkLogs] PRIMARY KEY ([WorkLogID]);

ALTER TABLE [Inventory].[UsedParts] ADD CONSTRAINT [PK_UsedParts] PRIMARY KEY ([UsedPartID]);

ALTER TABLE [Inventory].[InventoryTransactions] ADD CONSTRAINT [PK_InventoryTransactions] PRIMARY KEY ([TransactionID]);

ALTER TABLE [TechCare].[PaymentStatuses] ADD CONSTRAINT [PK_PaymentStatuses] PRIMARY KEY ([StatusID]);

ALTER TABLE [TechCare].[Payments] ADD CONSTRAINT [PK_Payments] PRIMARY KEY ([PaymentID]);

ALTER TABLE [TechCare].[PaymentRefunds] ADD CONSTRAINT [PK_PaymentRefunds] PRIMARY KEY ([RefundID]);

ALTER TABLE [TechCare].[AuditLogs] ADD CONSTRAINT [PK_AuditLogs] PRIMARY KEY ([AuditLogID]);

ALTER TABLE [TechCare].[DeviceTypes] ADD CONSTRAINT [PK_DeviceTypes] PRIMARY KEY ([DeviceTypeID]);

ALTER TABLE [TechCare].[DiagnosticStatuses] ADD CONSTRAINT [PK_DiagnosticStatuses] PRIMARY KEY ([DiagnosticStatusID]);

ALTER TABLE [TechCare].[RepairOrderStatuses] ADD CONSTRAINT [PK_RepairOrderStatuses] PRIMARY KEY ([RepairOrderStatusID]);

ALTER TABLE [TechCare].[PaymentMethods] ADD CONSTRAINT [PK_PaymentMethods] PRIMARY KEY ([PaymentMethodID]);

ALTER TABLE [Inventory].[InventoryTransactionTypes] ADD CONSTRAINT [PK_InventoryTransactionTypes] PRIMARY KEY ([TransactionTypeID]);

GO