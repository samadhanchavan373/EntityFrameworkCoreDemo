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
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251117210811_MigrationProject'
)
BEGIN
    IF SCHEMA_ID(N'Catalog') IS NULL EXEC(N'CREATE SCHEMA [Catalog];');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251117210811_MigrationProject'
)
BEGIN
    CREATE TABLE [Catalog].[Categories] (
        [Id] int NOT NULL IDENTITY,
        [Name] nvarchar(100) NOT NULL,
        CONSTRAINT [PK_Categories] PRIMARY KEY ([Id])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251117210811_MigrationProject'
)
BEGIN
    CREATE TABLE [Catalog].[Products] (
        [Id] int NOT NULL IDENTITY(1000, 1),
        [Name] nvarchar(200) NOT NULL,
        [Price] decimal(18,2) NOT NULL,
        [CategoryId] int NOT NULL,
        CONSTRAINT [PK_Products] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Products_Categories_CategoryId] FOREIGN KEY ([CategoryId]) REFERENCES [Catalog].[Categories] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251117210811_MigrationProject'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'Name') AND [object_id] = OBJECT_ID(N'[Catalog].[Categories]'))
        SET IDENTITY_INSERT [Catalog].[Categories] ON;
    EXEC(N'INSERT INTO [Catalog].[Categories] ([Id], [Name])
    VALUES (1, N''Electronics''),
    (2, N''Groceries'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'Name') AND [object_id] = OBJECT_ID(N'[Catalog].[Categories]'))
        SET IDENTITY_INSERT [Catalog].[Categories] OFF;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251117210811_MigrationProject'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'CategoryId', N'Name', N'Price') AND [object_id] = OBJECT_ID(N'[Catalog].[Products]'))
        SET IDENTITY_INSERT [Catalog].[Products] ON;
    EXEC(N'INSERT INTO [Catalog].[Products] ([Id], [CategoryId], [Name], [Price])
    VALUES (1, 1, N''Laptop'', 75000.0),
    (2, 1, N''Mobile Phone'', 30000.0),
    (3, 2, N''Rice 5kg'', 450.0)');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'CategoryId', N'Name', N'Price') AND [object_id] = OBJECT_ID(N'[Catalog].[Products]'))
        SET IDENTITY_INSERT [Catalog].[Products] OFF;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251117210811_MigrationProject'
)
BEGIN
    CREATE INDEX [IX_Products_CategoryId] ON [Catalog].[Products] ([CategoryId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251117210811_MigrationProject'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20251117210811_MigrationProject', N'8.0.0');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251117211724_MigrationProjectNoChange'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20251117211724_MigrationProjectNoChange', N'8.0.0');
END;
GO

COMMIT;
GO

