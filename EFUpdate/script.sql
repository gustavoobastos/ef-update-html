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
CREATE TABLE [Paginas] (
    [Id] int NOT NULL IDENTITY,
    [ConteudoHtml] nvarchar(max) NOT NULL,
    CONSTRAINT [PK_Paginas] PRIMARY KEY ([Id])
);

INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
VALUES (N'20251113205016_AtualizaHtmlPagina', N'10.0.0');

COMMIT;
GO

BEGIN TRANSACTION;
UPDATE [Paginas] SET [ConteudoHtml] = CONCAT(CAST(N'<!DOCTYPE html>' AS nvarchar(max)), nchar(13), nchar(10), N'<html lang=''pt-BR''>', nchar(13), nchar(10), N'<head>', nchar(13), nchar(10), N'    <meta charset="UTF-8">', nchar(13), nchar(10), N'    <title>Exemplo de Página HTML</title>', nchar(13), nchar(10), N'    <style>', nchar(13), nchar(10), N'        body { font-family: Arial; background-color: #f4f4f4; }', nchar(13), nchar(10), N'        .card { background: #fff; padding: 20px; margin: 20px auto; width: 400px; border-radius: 8px; }', nchar(13), nchar(10), N'    </style>', nchar(13), nchar(10), N'</head>', nchar(13), nchar(10), N'<body>', nchar(13), nchar(10), N'    <div class=''card''>', nchar(13), nchar(10), N'        <h2>Título da Página</h2>', nchar(13), nchar(10), N'        <p>Este é um exemplo de conteúdo HTML armazenado no banco.</p>', nchar(13), nchar(10), N'    </div>', nchar(13), nchar(10), N'</body>', nchar(13), nchar(10), N'</html>')
WHERE [Id] = 1;
SELECT @@ROWCOUNT;


INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
VALUES (N'20251113205036_AtualizaHtmlPagina2', N'10.0.0');

COMMIT;
GO

