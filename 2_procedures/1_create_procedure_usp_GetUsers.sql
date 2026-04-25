USE [TaskManagerDB]
GO

/****** Objeto: StoredProcedure [dbo].[usp_GetUsers] Fecha de script: 24/04/2026 10:21:13 p. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[usp_GetUsers]
AS
BEGIN
    SET NOCOUNT ON;
    SELECT Id, Name, Email FROM dbo.Users ORDER BY Name;
END
GO

