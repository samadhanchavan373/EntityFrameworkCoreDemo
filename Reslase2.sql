BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251117214901_ProductDescription'
)
BEGIN
    ALTER TABLE [Catalog].[Products] ADD [ProductDesc] varchar(200) NULL;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251117214901_ProductDescription'
)
BEGIN
    EXEC(N'UPDATE [Catalog].[Products] SET [ProductDesc] = NULL
    WHERE [Id] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251117214901_ProductDescription'
)
BEGIN
    EXEC(N'UPDATE [Catalog].[Products] SET [ProductDesc] = NULL
    WHERE [Id] = 2;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251117214901_ProductDescription'
)
BEGIN
    EXEC(N'UPDATE [Catalog].[Products] SET [ProductDesc] = NULL
    WHERE [Id] = 3;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251117214901_ProductDescription'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20251117214901_ProductDescription', N'8.0.0');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251117221233_MaxDiscount'
)
BEGIN
    ALTER TABLE [Catalog].[Products] ADD [MaxDiscount] decimal(18,2) NULL;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251117221233_MaxDiscount'
)
BEGIN
    EXEC(N'UPDATE [Catalog].[Products] SET [MaxDiscount] = NULL
    WHERE [Id] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251117221233_MaxDiscount'
)
BEGIN
    EXEC(N'UPDATE [Catalog].[Products] SET [MaxDiscount] = NULL
    WHERE [Id] = 2;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251117221233_MaxDiscount'
)
BEGIN
    EXEC(N'UPDATE [Catalog].[Products] SET [MaxDiscount] = NULL
    WHERE [Id] = 3;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251117221233_MaxDiscount'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20251117221233_MaxDiscount', N'8.0.0');
END;
GO

COMMIT;
GO

