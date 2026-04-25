USE [TaskManagerDB]
GO

/****** Objeto: StoredProcedure [dbo].[usp_CreateUser] Fecha de script: 24/04/2026 10:20:05 p. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[usp_CreateUser]
    @Name NVARCHAR(100),
    @Email NVARCHAR(100),
    @NewUserId INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM dbo.Users WHERE Email = @Email)
    BEGIN
        THROW 50409, 'El correo electrónico ya existe.', 1; -- 409 Conflict
        RETURN;
    END

    INSERT INTO dbo.Users (Name, Email) VALUES (@Name, @Email);
    SET @NewUserId = SCOPE_IDENTITY();
END
GO

