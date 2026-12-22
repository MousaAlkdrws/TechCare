-- =============================================
-- TechCare/Database/02_Relationships/ForeignKeys.sql
-- =============================================
USE [TechCare];
GO

ALTER TABLE [TechCare].[Customers]
    ADD CONSTRAINT [FK_Customers_People] FOREIGN KEY ([PersonID])
    REFERENCES [TechCare].[People] ([PersonID]);

ALTER TABLE [TechCare].[Employees]
    ADD CONSTRAINT [FK_Employees_People] FOREIGN KEY ([PersonID])
    REFERENCES [TechCare].[People] ([PersonID]);

ALTER TABLE [TechCare].[Employees]
    ADD CONSTRAINT [FK_Employee_EmployeeRoles] FOREIGN KEY ([RoleID])
    REFERENCES [TechCare].[EmployeeRoles] ([RoleID]);

ALTER TABLE [TechCare].[Users]
    ADD CONSTRAINT [FK_User_People] FOREIGN KEY ([PersonID])
    REFERENCES [TechCare].[People] ([PersonID]);

ALTER TABLE [TechCare].[Devices]
    ADD CONSTRAINT [FK_Devices_Customers] FOREIGN KEY ([CustomerID])
    REFERENCES [TechCare].[Customers] ([CustomerID]);

ALTER TABLE [TechCare].[Diagnostics]
    ADD CONSTRAINT [FK_Diagnostics_Devices] FOREIGN KEY ([DeviceID])
    REFERENCES [TechCare].[Devices] ([DeviceID]);

ALTER TABLE [TechCare].[Diagnostics]
    ADD CONSTRAINT [FK_Diagnostics_Employees] FOREIGN KEY ([EmployeeID])
    REFERENCES [TechCare].[Employees] ([EmployeeID]);

ALTER TABLE [TechCare].[Estimates]
    ADD CONSTRAINT [FK_Estimates_Diagnostics] FOREIGN KEY ([DiagnosticID])
    REFERENCES [TechCare].[Diagnostics] ([DiagnosticID]);

ALTER TABLE [TechCare].[EstimateItems]
    ADD CONSTRAINT [FK_EstimateItems_Estimates] FOREIGN KEY ([EstimateID])
    REFERENCES [TechCare].[Estimates] ([EstimateID]);

ALTER TABLE [TechCare].[EstimateItems]
    ADD CONSTRAINT [FK_EstimateItems_Parts] FOREIGN KEY ([PartID])
    REFERENCES [Inventory].[Parts] ([PartID]);

ALTER TABLE [TechCare].[RepairOrders]
    ADD CONSTRAINT [FK_RepairOrders_Estimates] FOREIGN KEY ([EstimateID])
    REFERENCES [TechCare].[Estimates] ([EstimateID]);

ALTER TABLE [TechCare].[RepairOrderWorkLogs]
    ADD CONSTRAINT [FK_RepairOrderWorkLogs_RepairOrders] FOREIGN KEY ([RepairOrderID])
    REFERENCES [TechCare].[RepairOrders] ([RepairOrderID]);

ALTER TABLE [TechCare].[RepairOrderWorkLogs]
    ADD CONSTRAINT [FK_RepairOrderWorkLogs_Employees] FOREIGN KEY ([EmployeeID])
    REFERENCES [TechCare].[Employees] ([EmployeeID]);

ALTER TABLE [Inventory].[UsedParts]
    ADD CONSTRAINT [FK_UsedParts_RepairOrders] FOREIGN KEY ([RepairOrderID])
    REFERENCES [TechCare].[RepairOrders] ([RepairOrderID]);

ALTER TABLE [Inventory].[UsedParts]
    ADD CONSTRAINT [FK_UsedParts_Parts] FOREIGN KEY ([PartID])
    REFERENCES [Inventory].[Parts] ([PartID]);

ALTER TABLE [Inventory].[InventoryTransactions]
    ADD CONSTRAINT [FK_InventoryTransactions_Parts] FOREIGN KEY ([PartID])
    REFERENCES [Inventory].[Parts] ([PartID]);

ALTER TABLE [Inventory].[InventoryTransactions]
    ADD CONSTRAINT [FK_InventoryTransactions_RepairOrders] FOREIGN KEY ([RepairOrderID])
    REFERENCES [TechCare].[RepairOrders] ([RepairOrderID]);

ALTER TABLE [TechCare].[Payments]
    ADD CONSTRAINT [FK_Payments_RepairOrders] FOREIGN KEY ([RepairOrderID])
    REFERENCES [TechCare].[RepairOrders] ([RepairOrderID]);

ALTER TABLE [TechCare].[Payments]
    ADD CONSTRAINT [FK_Payments_PaymentStatuses] FOREIGN KEY ([StatusID])
    REFERENCES [TechCare].[PaymentStatuses] ([StatusID]);

ALTER TABLE [TechCare].[PaymentRefunds]
    ADD CONSTRAINT [FK_PaymentRefunds_Payments] FOREIGN KEY ([PaymentID])
    REFERENCES [TechCare].[Payments] ([PaymentID]);

ALTER TABLE [TechCare].[PaymentRefunds]
    ADD CONSTRAINT [FK_PaymentRefunds_Customers] FOREIGN KEY ([CustomerID])
    REFERENCES [TechCare].[Customers] ([CustomerID]);

ALTER TABLE [TechCare].[AuditLogs]
    ADD CONSTRAINT [FK_AuditLogs_Users] FOREIGN KEY ([UserID])
    REFERENCES [TechCare].[Users] ([UserID]);


ALTER TABLE [TechCare].[Devices]
    ADD CONSTRAINT [FK_Devices_DeviceTypes] FOREIGN KEY ([DeviceTypeID])
        REFERENCES [TechCare].[DeviceTypes] ([DeviceTypeID]);


ALTER TABLE [TechCare].[Diagnostics]
    ADD CONSTRAINT [FK_Diagnostics_DiagnosticStatuses] FOREIGN KEY ([DiagnosticStatusID])
        REFERENCES [TechCare].[DiagnosticStatuses] ([DiagnosticStatusID]);


ALTER TABLE [TechCare].[RepairOrders]
    ADD CONSTRAINT [FK_RepairOrders_RepairOrderStatuses] FOREIGN KEY ([RepairOrderStatusID])
        REFERENCES [TechCare].[RepairOrderStatuses] ([RepairOrderStatusID]);


ALTER TABLE [TechCare].[Payments]
    ADD CONSTRAINT [FK_Payments_PaymentStatuses] FOREIGN KEY ([PaymentStatusID])
        REFERENCES [TechCare].[PaymentStatuses] ([PaymentStatusID]);


ALTER TABLE [TechCare].[Payments]
    ADD CONSTRAINT [FK_Payments_PaymentMethods] FOREIGN KEY ([PaymentMethodID])
        REFERENCES [TechCare].[PaymentMethods] ([PaymentMethodID]);


ALTER TABLE [Inventory].[InventoryTransactions]
    ADD CONSTRAINT [FK_InventoryTransactions_InventoryTransactionTypes] FOREIGN KEY ([TransactionTypeID])
        REFERENCES [Inventory].[InventoryTransactionTypes] ([TransactionTypeID]);

GO