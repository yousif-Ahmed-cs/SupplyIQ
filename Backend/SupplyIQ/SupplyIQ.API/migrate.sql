IF OBJECT_ID(N'[__EFMigrationsHistory]') IS NULL
BEGIN
    CREATE TABLE [__EFMigrationsHistory] (
        [MigrationId] nvarchar(150) NOT NULL,
        [ProductVersion] nvarchar(32) NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
    );
END;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetRoles] (
        [Id] int NOT NULL IDENTITY,
        [Name] nvarchar(256) NULL,
        [NormalizedName] nvarchar(256) NULL,
        [ConcurrencyStamp] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetRoles] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE TABLE [Companies] (
        [CompanyId] int NOT NULL IDENTITY,
        [Name] nvarchar(100) NOT NULL,
        [Email] nvarchar(150) NOT NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Active',
        [CreatedAt] datetime2 NOT NULL DEFAULT (GETUTCDATE()),
        CONSTRAINT [PK_Companies] PRIMARY KEY ([CompanyId]),
        CONSTRAINT [CK_Companies_Status_Valid] CHECK ([Status] IN ('Active', 'Suspended'))
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetRoleClaims] (
        [Id] int NOT NULL IDENTITY,
        [RoleId] int NOT NULL,
        [ClaimType] nvarchar(max) NULL,
        [ClaimValue] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetRoleClaims] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_AspNetRoleClaims_AspNetRoles_RoleId] FOREIGN KEY ([RoleId]) REFERENCES [AspNetRoles] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUsers] (
        [Id] int NOT NULL IDENTITY,
        [CompanyId] int NOT NULL,
        [FullName] nvarchar(100) NOT NULL,
        [IsActive] bit NOT NULL DEFAULT CAST(1 AS bit),
        [CreatedAt] datetime2 NOT NULL DEFAULT (GETUTCDATE()),
        [UserName] nvarchar(256) NULL,
        [NormalizedUserName] nvarchar(256) NULL,
        [Email] nvarchar(256) NOT NULL,
        [NormalizedEmail] nvarchar(256) NULL,
        [EmailConfirmed] bit NOT NULL,
        [PasswordHash] nvarchar(max) NULL,
        [SecurityStamp] nvarchar(max) NULL,
        [ConcurrencyStamp] nvarchar(max) NULL,
        [PhoneNumber] nvarchar(max) NULL,
        [PhoneNumberConfirmed] bit NOT NULL,
        [TwoFactorEnabled] bit NOT NULL,
        [LockoutEnd] datetimeoffset NULL,
        [LockoutEnabled] bit NOT NULL,
        [AccessFailedCount] int NOT NULL,
        CONSTRAINT [PK_AspNetUsers] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_AspNetUsers_Companies_CompanyId] FOREIGN KEY ([CompanyId]) REFERENCES [Companies] ([CompanyId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE TABLE [Categories] (
        [CategoryId] int NOT NULL IDENTITY,
        [CompanyId] int NOT NULL,
        [Name] nvarchar(100) NOT NULL,
        [Description] nvarchar(500) NULL,
        [IsActive] bit NOT NULL DEFAULT CAST(1 AS bit),
        [CreatedAt] datetime2 NOT NULL DEFAULT (GETUTCDATE()),
        CONSTRAINT [PK_Categories] PRIMARY KEY ([CategoryId]),
        CONSTRAINT [FK_Categories_Companies_CompanyId] FOREIGN KEY ([CompanyId]) REFERENCES [Companies] ([CompanyId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE TABLE [Warehouses] (
        [WarehouseId] int NOT NULL IDENTITY,
        [CompanyId] int NOT NULL,
        [Name] nvarchar(100) NOT NULL,
        [Location] nvarchar(150) NULL,
        [IsActive] bit NOT NULL DEFAULT CAST(1 AS bit),
        [CreatedAt] datetime2 NOT NULL DEFAULT (GETUTCDATE()),
        CONSTRAINT [PK_Warehouses] PRIMARY KEY ([WarehouseId]),
        CONSTRAINT [FK_Warehouses_Companies_CompanyId] FOREIGN KEY ([CompanyId]) REFERENCES [Companies] ([CompanyId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUserClaims] (
        [Id] int NOT NULL IDENTITY,
        [UserId] int NOT NULL,
        [ClaimType] nvarchar(max) NULL,
        [ClaimValue] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetUserClaims] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_AspNetUserClaims_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUserLogins] (
        [LoginProvider] nvarchar(450) NOT NULL,
        [ProviderKey] nvarchar(450) NOT NULL,
        [ProviderDisplayName] nvarchar(max) NULL,
        [UserId] int NOT NULL,
        CONSTRAINT [PK_AspNetUserLogins] PRIMARY KEY ([LoginProvider], [ProviderKey]),
        CONSTRAINT [FK_AspNetUserLogins_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUserRoles] (
        [UserId] int NOT NULL,
        [RoleId] int NOT NULL,
        CONSTRAINT [PK_AspNetUserRoles] PRIMARY KEY ([UserId], [RoleId]),
        CONSTRAINT [FK_AspNetUserRoles_AspNetRoles_RoleId] FOREIGN KEY ([RoleId]) REFERENCES [AspNetRoles] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_AspNetUserRoles_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUserTokens] (
        [UserId] int NOT NULL,
        [LoginProvider] nvarchar(450) NOT NULL,
        [Name] nvarchar(450) NOT NULL,
        [Value] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetUserTokens] PRIMARY KEY ([UserId], [LoginProvider], [Name]),
        CONSTRAINT [FK_AspNetUserTokens_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE TABLE [Products] (
        [ProductId] int NOT NULL IDENTITY,
        [CompanyId] int NOT NULL,
        [CategoryId] int NOT NULL,
        [Code] nvarchar(50) NOT NULL,
        [Barcode] nvarchar(50) NULL,
        [Name] nvarchar(150) NOT NULL,
        [Description] nvarchar(1000) NULL,
        [Unit] nvarchar(20) NOT NULL DEFAULT N'Piece',
        [Price] decimal(18,2) NOT NULL,
        [MinStockLevel] int NOT NULL DEFAULT 0,
        [IsActive] bit NOT NULL DEFAULT CAST(1 AS bit),
        [CreatedAt] datetime2 NOT NULL DEFAULT (GETUTCDATE()),
        CONSTRAINT [PK_Products] PRIMARY KEY ([ProductId]),
        CONSTRAINT [CK_Products_MinStockLevel_NonNegative] CHECK ([MinStockLevel] >= 0),
        CONSTRAINT [CK_Products_Price_NonNegative] CHECK ([Price] >= 0),
        CONSTRAINT [FK_Products_Categories_CategoryId] FOREIGN KEY ([CategoryId]) REFERENCES [Categories] ([CategoryId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Products_Companies_CompanyId] FOREIGN KEY ([CompanyId]) REFERENCES [Companies] ([CompanyId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE TABLE [StockBalances] (
        [StockBalanceId] int NOT NULL IDENTITY,
        [CompanyId] int NOT NULL,
        [ProductId] int NOT NULL,
        [WarehouseId] int NOT NULL,
        [QuantityOnHand] int NOT NULL DEFAULT 0,
        [LastUpdated] datetime2 NOT NULL DEFAULT (GETUTCDATE()),
        [RowVersion] rowversion NOT NULL,
        CONSTRAINT [PK_StockBalances] PRIMARY KEY ([StockBalanceId]),
        CONSTRAINT [CK_StockBalances_QuantityOnHand_NonNegative] CHECK ([QuantityOnHand] >= 0),
        CONSTRAINT [FK_StockBalances_Companies_CompanyId] FOREIGN KEY ([CompanyId]) REFERENCES [Companies] ([CompanyId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_StockBalances_Products_ProductId] FOREIGN KEY ([ProductId]) REFERENCES [Products] ([ProductId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_StockBalances_Warehouses_WarehouseId] FOREIGN KEY ([WarehouseId]) REFERENCES [Warehouses] ([WarehouseId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE TABLE [StockMovements] (
        [MovementId] int NOT NULL IDENTITY,
        [CompanyId] int NOT NULL,
        [ProductId] int NOT NULL,
        [MovementType] nvarchar(20) NOT NULL,
        [Quantity] int NOT NULL,
        [FromWarehouseId] int NULL,
        [ToWarehouseId] int NULL,
        [Reason] nvarchar(200) NULL,
        [CreatedByUserId] int NOT NULL,
        [MovementDate] datetime2 NOT NULL DEFAULT (GETUTCDATE()),
        CONSTRAINT [PK_StockMovements] PRIMARY KEY ([MovementId]),
        CONSTRAINT [CK_StockMovements_MovementType_Valid] CHECK ([MovementType] IN ('IN', 'OUT', 'TRANSFER')),
        CONSTRAINT [CK_StockMovements_Quantity_Positive] CHECK ([Quantity] > 0),
        CONSTRAINT [CK_StockMovements_Warehouses_ByType] CHECK (([MovementType] = 'IN' AND [FromWarehouseId] IS NULL AND [ToWarehouseId] IS NOT NULL) OR ([MovementType] = 'OUT' AND [FromWarehouseId] IS NOT NULL AND [ToWarehouseId] IS NULL) OR ([MovementType] = 'TRANSFER' AND [FromWarehouseId] IS NOT NULL AND [ToWarehouseId] IS NOT NULL AND [FromWarehouseId] <> [ToWarehouseId])),
        CONSTRAINT [FK_StockMovements_AspNetUsers_CreatedByUserId] FOREIGN KEY ([CreatedByUserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_StockMovements_Companies_CompanyId] FOREIGN KEY ([CompanyId]) REFERENCES [Companies] ([CompanyId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_StockMovements_Products_ProductId] FOREIGN KEY ([ProductId]) REFERENCES [Products] ([ProductId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_StockMovements_Warehouses_FromWarehouseId] FOREIGN KEY ([FromWarehouseId]) REFERENCES [Warehouses] ([WarehouseId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_StockMovements_Warehouses_ToWarehouseId] FOREIGN KEY ([ToWarehouseId]) REFERENCES [Warehouses] ([WarehouseId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AspNetRoleClaims_RoleId] ON [AspNetRoleClaims] ([RoleId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [RoleNameIndex] ON [AspNetRoles] ([NormalizedName]) WHERE [NormalizedName] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AspNetUserClaims_UserId] ON [AspNetUserClaims] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AspNetUserLogins_UserId] ON [AspNetUserLogins] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AspNetUserRoles_RoleId] ON [AspNetUserRoles] ([RoleId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE INDEX [EmailIndex] ON [AspNetUsers] ([NormalizedEmail]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_AspNetUsers_CompanyId_Email] ON [AspNetUsers] ([CompanyId], [Email]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [UserNameIndex] ON [AspNetUsers] ([NormalizedUserName]) WHERE [NormalizedUserName] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Categories_CompanyId_Name] ON [Categories] ([CompanyId], [Name]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Companies_Email] ON [Companies] ([Email]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Products_CategoryId] ON [Products] ([CategoryId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_Products_CompanyId_Barcode] ON [Products] ([CompanyId], [Barcode]) WHERE [Barcode] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Products_CompanyId_Code] ON [Products] ([CompanyId], [Code]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_StockBalances_CompanyId_ProductId_WarehouseId] ON [StockBalances] ([CompanyId], [ProductId], [WarehouseId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_StockBalances_ProductId] ON [StockBalances] ([ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_StockBalances_WarehouseId] ON [StockBalances] ([WarehouseId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_StockMovements_CompanyId_MovementDate] ON [StockMovements] ([CompanyId], [MovementDate]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_StockMovements_CompanyId_ProductId_MovementType_MovementDate] ON [StockMovements] ([CompanyId], [ProductId], [MovementType], [MovementDate]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_StockMovements_CreatedByUserId] ON [StockMovements] ([CreatedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_StockMovements_FromWarehouseId] ON [StockMovements] ([FromWarehouseId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_StockMovements_ProductId] ON [StockMovements] ([ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_StockMovements_ToWarehouseId] ON [StockMovements] ([ToWarehouseId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Warehouses_CompanyId_Name] ON [Warehouses] ([CompanyId], [Name]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261205140229_InitialCreate'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261205140229_InitialCreate', N'10.0.15');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE TABLE [Suppliers] (
        [SupplierId] int NOT NULL IDENTITY,
        [CompanyId] int NOT NULL,
        [Name] nvarchar(150) NOT NULL,
        [Phone] nvarchar(30) NULL,
        [Email] nvarchar(150) NULL,
        [IsActive] bit NOT NULL DEFAULT CAST(1 AS bit),
        CONSTRAINT [PK_Suppliers] PRIMARY KEY ([SupplierId]),
        CONSTRAINT [FK_Suppliers_Companies_CompanyId] FOREIGN KEY ([CompanyId]) REFERENCES [Companies] ([CompanyId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE TABLE [Recommendations] (
        [RecommendationId] int NOT NULL IDENTITY,
        [CompanyId] int NOT NULL,
        [ProductId] int NOT NULL,
        [SuggestedQuantity] int NOT NULL,
        [SuggestedSupplierId] int NULL,
        [AvgDailyUsage] decimal(18,2) NOT NULL,
        [DaysUntilStockout] decimal(9,1) NOT NULL,
        [SupplierScore] decimal(5,2) NULL,
        [Reason] nvarchar(300) NOT NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Open',
        [CreatedAt] datetime2 NOT NULL DEFAULT (GETUTCDATE()),
        CONSTRAINT [PK_Recommendations] PRIMARY KEY ([RecommendationId]),
        CONSTRAINT [CK_Recommendations_AvgDailyUsage_NonNegative] CHECK ([AvgDailyUsage] >= 0),
        CONSTRAINT [CK_Recommendations_DaysUntilStockout_NonNegative] CHECK ([DaysUntilStockout] >= 0),
        CONSTRAINT [CK_Recommendations_Status_Valid] CHECK ([Status] IN ('Open', 'Approved', 'Dismissed')),
        CONSTRAINT [CK_Recommendations_SuggestedQuantity_Positive] CHECK ([SuggestedQuantity] > 0),
        CONSTRAINT [CK_Recommendations_SupplierScore_Range] CHECK ([SupplierScore] >= 0 AND [SupplierScore] <= 100),
        CONSTRAINT [FK_Recommendations_Companies_CompanyId] FOREIGN KEY ([CompanyId]) REFERENCES [Companies] ([CompanyId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Recommendations_Products_ProductId] FOREIGN KEY ([ProductId]) REFERENCES [Products] ([ProductId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Recommendations_Suppliers_SuggestedSupplierId] FOREIGN KEY ([SuggestedSupplierId]) REFERENCES [Suppliers] ([SupplierId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE TABLE [SupplierProducts] (
        [SupplierProductId] int NOT NULL IDENTITY,
        [CompanyId] int NOT NULL,
        [SupplierId] int NOT NULL,
        [ProductId] int NOT NULL,
        [UnitCost] decimal(18,2) NOT NULL,
        [LeadTimeDays] int NOT NULL,
        CONSTRAINT [PK_SupplierProducts] PRIMARY KEY ([SupplierProductId]),
        CONSTRAINT [CK_SupplierProducts_LeadTimeDays_NonNegative] CHECK ([LeadTimeDays] >= 0),
        CONSTRAINT [CK_SupplierProducts_UnitCost_Positive] CHECK ([UnitCost] > 0),
        CONSTRAINT [FK_SupplierProducts_Companies_CompanyId] FOREIGN KEY ([CompanyId]) REFERENCES [Companies] ([CompanyId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_SupplierProducts_Products_ProductId] FOREIGN KEY ([ProductId]) REFERENCES [Products] ([ProductId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_SupplierProducts_Suppliers_SupplierId] FOREIGN KEY ([SupplierId]) REFERENCES [Suppliers] ([SupplierId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE TABLE [PurchaseRequests] (
        [PurchaseRequestId] int NOT NULL IDENTITY,
        [CompanyId] int NOT NULL,
        [SupplierId] int NOT NULL,
        [RecommendationId] int NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Draft',
        [Notes] nvarchar(300) NULL,
        [RejectionReason] nvarchar(300) NULL,
        [CreatedByUserId] int NOT NULL,
        [DecidedByUserId] int NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT (GETUTCDATE()),
        [DecidedAt] datetime2 NULL,
        CONSTRAINT [PK_PurchaseRequests] PRIMARY KEY ([PurchaseRequestId]),
        CONSTRAINT [CK_PurchaseRequests_Status_Valid] CHECK ([Status] IN ('Draft', 'PendingApproval', 'Approved', 'Rejected')),
        CONSTRAINT [FK_PurchaseRequests_AspNetUsers_CreatedByUserId] FOREIGN KEY ([CreatedByUserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_PurchaseRequests_AspNetUsers_DecidedByUserId] FOREIGN KEY ([DecidedByUserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_PurchaseRequests_Companies_CompanyId] FOREIGN KEY ([CompanyId]) REFERENCES [Companies] ([CompanyId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_PurchaseRequests_Recommendations_RecommendationId] FOREIGN KEY ([RecommendationId]) REFERENCES [Recommendations] ([RecommendationId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_PurchaseRequests_Suppliers_SupplierId] FOREIGN KEY ([SupplierId]) REFERENCES [Suppliers] ([SupplierId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE TABLE [PurchaseOrders] (
        [PurchaseOrderId] int NOT NULL IDENTITY,
        [CompanyId] int NOT NULL,
        [PurchaseRequestId] int NOT NULL,
        [SupplierId] int NOT NULL,
        [WarehouseId] int NOT NULL,
        [OrderDate] datetime2 NOT NULL DEFAULT (GETUTCDATE()),
        [ExpectedDeliveryDate] date NOT NULL,
        [ActualDeliveryDate] date NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Sent',
        [CreatedByUserId] int NOT NULL,
        [RowVersion] rowversion NOT NULL,
        CONSTRAINT [PK_PurchaseOrders] PRIMARY KEY ([PurchaseOrderId]),
        CONSTRAINT [CK_PurchaseOrders_Status_Valid] CHECK ([Status] IN ('Sent', 'PartiallyReceived', 'FullyReceived', 'Cancelled')),
        CONSTRAINT [FK_PurchaseOrders_AspNetUsers_CreatedByUserId] FOREIGN KEY ([CreatedByUserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_PurchaseOrders_Companies_CompanyId] FOREIGN KEY ([CompanyId]) REFERENCES [Companies] ([CompanyId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_PurchaseOrders_PurchaseRequests_PurchaseRequestId] FOREIGN KEY ([PurchaseRequestId]) REFERENCES [PurchaseRequests] ([PurchaseRequestId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_PurchaseOrders_Suppliers_SupplierId] FOREIGN KEY ([SupplierId]) REFERENCES [Suppliers] ([SupplierId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_PurchaseOrders_Warehouses_WarehouseId] FOREIGN KEY ([WarehouseId]) REFERENCES [Warehouses] ([WarehouseId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE TABLE [PurchaseRequestItems] (
        [PurchaseRequestItemId] int NOT NULL IDENTITY,
        [CompanyId] int NOT NULL,
        [PurchaseRequestId] int NOT NULL,
        [ProductId] int NOT NULL,
        [Quantity] int NOT NULL,
        CONSTRAINT [PK_PurchaseRequestItems] PRIMARY KEY ([PurchaseRequestItemId]),
        CONSTRAINT [CK_PurchaseRequestItems_Quantity_Positive] CHECK ([Quantity] > 0),
        CONSTRAINT [FK_PurchaseRequestItems_Companies_CompanyId] FOREIGN KEY ([CompanyId]) REFERENCES [Companies] ([CompanyId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_PurchaseRequestItems_Products_ProductId] FOREIGN KEY ([ProductId]) REFERENCES [Products] ([ProductId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_PurchaseRequestItems_PurchaseRequests_PurchaseRequestId] FOREIGN KEY ([PurchaseRequestId]) REFERENCES [PurchaseRequests] ([PurchaseRequestId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE TABLE [GoodsReceipts] (
        [GoodsReceiptId] int NOT NULL IDENTITY,
        [CompanyId] int NOT NULL,
        [PurchaseOrderId] int NOT NULL,
        [ReceivedByUserId] int NOT NULL,
        [ReceivedAt] datetime2 NOT NULL DEFAULT (GETUTCDATE()),
        [Notes] nvarchar(300) NULL,
        CONSTRAINT [PK_GoodsReceipts] PRIMARY KEY ([GoodsReceiptId]),
        CONSTRAINT [FK_GoodsReceipts_AspNetUsers_ReceivedByUserId] FOREIGN KEY ([ReceivedByUserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_GoodsReceipts_Companies_CompanyId] FOREIGN KEY ([CompanyId]) REFERENCES [Companies] ([CompanyId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_GoodsReceipts_PurchaseOrders_PurchaseOrderId] FOREIGN KEY ([PurchaseOrderId]) REFERENCES [PurchaseOrders] ([PurchaseOrderId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE TABLE [PurchaseOrderItems] (
        [PurchaseOrderItemId] int NOT NULL IDENTITY,
        [CompanyId] int NOT NULL,
        [PurchaseOrderId] int NOT NULL,
        [ProductId] int NOT NULL,
        [OrderedQty] int NOT NULL,
        [ReceivedQty] int NOT NULL DEFAULT 0,
        [DamagedQty] int NOT NULL DEFAULT 0,
        [UnitCost] decimal(18,2) NOT NULL,
        CONSTRAINT [PK_PurchaseOrderItems] PRIMARY KEY ([PurchaseOrderItemId]),
        CONSTRAINT [CK_PurchaseOrderItems_DamagedQty_LteReceived] CHECK ([DamagedQty] <= [ReceivedQty]),
        CONSTRAINT [CK_PurchaseOrderItems_DamagedQty_NonNegative] CHECK ([DamagedQty] >= 0),
        CONSTRAINT [CK_PurchaseOrderItems_OrderedQty_Positive] CHECK ([OrderedQty] > 0),
        CONSTRAINT [CK_PurchaseOrderItems_ReceivedQty_LteOrdered] CHECK ([ReceivedQty] <= [OrderedQty]),
        CONSTRAINT [CK_PurchaseOrderItems_ReceivedQty_NonNegative] CHECK ([ReceivedQty] >= 0),
        CONSTRAINT [CK_PurchaseOrderItems_UnitCost_Positive] CHECK ([UnitCost] > 0),
        CONSTRAINT [FK_PurchaseOrderItems_Companies_CompanyId] FOREIGN KEY ([CompanyId]) REFERENCES [Companies] ([CompanyId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_PurchaseOrderItems_Products_ProductId] FOREIGN KEY ([ProductId]) REFERENCES [Products] ([ProductId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_PurchaseOrderItems_PurchaseOrders_PurchaseOrderId] FOREIGN KEY ([PurchaseOrderId]) REFERENCES [PurchaseOrders] ([PurchaseOrderId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE TABLE [GoodsReceiptItems] (
        [GoodsReceiptItemId] int NOT NULL IDENTITY,
        [CompanyId] int NOT NULL,
        [GoodsReceiptId] int NOT NULL,
        [PurchaseOrderItemId] int NOT NULL,
        [ReceivedQty] int NOT NULL,
        [DamagedQty] int NOT NULL DEFAULT 0,
        [StockMovementId] int NULL,
        CONSTRAINT [PK_GoodsReceiptItems] PRIMARY KEY ([GoodsReceiptItemId]),
        CONSTRAINT [CK_GoodsReceiptItems_DamagedQty_LteReceived] CHECK ([DamagedQty] <= [ReceivedQty]),
        CONSTRAINT [CK_GoodsReceiptItems_DamagedQty_NonNegative] CHECK ([DamagedQty] >= 0),
        CONSTRAINT [CK_GoodsReceiptItems_ReceivedQty_Positive] CHECK ([ReceivedQty] > 0),
        CONSTRAINT [FK_GoodsReceiptItems_Companies_CompanyId] FOREIGN KEY ([CompanyId]) REFERENCES [Companies] ([CompanyId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_GoodsReceiptItems_GoodsReceipts_GoodsReceiptId] FOREIGN KEY ([GoodsReceiptId]) REFERENCES [GoodsReceipts] ([GoodsReceiptId]) ON DELETE CASCADE,
        CONSTRAINT [FK_GoodsReceiptItems_PurchaseOrderItems_PurchaseOrderItemId] FOREIGN KEY ([PurchaseOrderItemId]) REFERENCES [PurchaseOrderItems] ([PurchaseOrderItemId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_GoodsReceiptItems_StockMovements_StockMovementId] FOREIGN KEY ([StockMovementId]) REFERENCES [StockMovements] ([MovementId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_GoodsReceiptItems_CompanyId] ON [GoodsReceiptItems] ([CompanyId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_GoodsReceiptItems_GoodsReceiptId] ON [GoodsReceiptItems] ([GoodsReceiptId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_GoodsReceiptItems_PurchaseOrderItemId] ON [GoodsReceiptItems] ([PurchaseOrderItemId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_GoodsReceiptItems_StockMovementId] ON [GoodsReceiptItems] ([StockMovementId]) WHERE [StockMovementId] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_GoodsReceipts_CompanyId] ON [GoodsReceipts] ([CompanyId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_GoodsReceipts_PurchaseOrderId] ON [GoodsReceipts] ([PurchaseOrderId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_GoodsReceipts_ReceivedByUserId] ON [GoodsReceipts] ([ReceivedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_PurchaseOrderItems_CompanyId] ON [PurchaseOrderItems] ([CompanyId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_PurchaseOrderItems_ProductId] ON [PurchaseOrderItems] ([ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE UNIQUE INDEX [IX_PurchaseOrderItems_PurchaseOrderId_ProductId] ON [PurchaseOrderItems] ([PurchaseOrderId], [ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_PurchaseOrders_CompanyId_Status] ON [PurchaseOrders] ([CompanyId], [Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_PurchaseOrders_CreatedByUserId] ON [PurchaseOrders] ([CreatedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE UNIQUE INDEX [IX_PurchaseOrders_PurchaseRequestId] ON [PurchaseOrders] ([PurchaseRequestId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_PurchaseOrders_SupplierId_Status] ON [PurchaseOrders] ([SupplierId], [Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_PurchaseOrders_WarehouseId] ON [PurchaseOrders] ([WarehouseId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_PurchaseRequestItems_CompanyId] ON [PurchaseRequestItems] ([CompanyId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_PurchaseRequestItems_ProductId] ON [PurchaseRequestItems] ([ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE UNIQUE INDEX [IX_PurchaseRequestItems_PurchaseRequestId_ProductId] ON [PurchaseRequestItems] ([PurchaseRequestId], [ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_PurchaseRequests_CompanyId_Status] ON [PurchaseRequests] ([CompanyId], [Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_PurchaseRequests_CreatedByUserId] ON [PurchaseRequests] ([CreatedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_PurchaseRequests_DecidedByUserId] ON [PurchaseRequests] ([DecidedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_PurchaseRequests_RecommendationId] ON [PurchaseRequests] ([RecommendationId]) WHERE [RecommendationId] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_PurchaseRequests_SupplierId] ON [PurchaseRequests] ([SupplierId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_Recommendations_CompanyId_ProductId] ON [Recommendations] ([CompanyId], [ProductId]) WHERE [Status] = ''Open''');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_Recommendations_CompanyId_Status] ON [Recommendations] ([CompanyId], [Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_Recommendations_ProductId] ON [Recommendations] ([ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_Recommendations_SuggestedSupplierId] ON [Recommendations] ([SuggestedSupplierId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_SupplierProducts_CompanyId_ProductId] ON [SupplierProducts] ([CompanyId], [ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE INDEX [IX_SupplierProducts_ProductId] ON [SupplierProducts] ([ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE UNIQUE INDEX [IX_SupplierProducts_SupplierId_ProductId] ON [SupplierProducts] ([SupplierId], [ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Suppliers_CompanyId_Name] ON [Suppliers] ([CompanyId], [Name]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261206123653_AddPurchasingTables'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261206123653_AddPurchasingTables', N'10.0.15');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261209214934_AddBilingualNames'
)
BEGIN
    ALTER TABLE [Warehouses] ADD [LocationEn] nvarchar(150) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261209214934_AddBilingualNames'
)
BEGIN
    ALTER TABLE [Warehouses] ADD [NameEn] nvarchar(100) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261209214934_AddBilingualNames'
)
BEGIN
    ALTER TABLE [Suppliers] ADD [NameEn] nvarchar(150) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261209214934_AddBilingualNames'
)
BEGIN
    ALTER TABLE [Products] ADD [NameEn] nvarchar(150) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261209214934_AddBilingualNames'
)
BEGIN
    ALTER TABLE [Products] ADD [UnitEn] nvarchar(20) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261209214934_AddBilingualNames'
)
BEGIN
    ALTER TABLE [Categories] ADD [DescriptionEn] nvarchar(500) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261209214934_AddBilingualNames'
)
BEGIN
    ALTER TABLE [Categories] ADD [NameEn] nvarchar(100) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261209214934_AddBilingualNames'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261209214934_AddBilingualNames', N'10.0.15');
END;

COMMIT;
GO

