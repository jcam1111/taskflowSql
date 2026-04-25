USE [TaskManagerDB]
GO

/****** Objeto: StoredProcedure [dbo].[usp_GetTaskById] Fecha de script: 24/04/2026 10:20:27 p. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[usp_GetTaskById]
    @TaskId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        t.Id,
        t.Title,
        t.UserId,
        u.Name AS AssignedUserName,
        t.StatusId,
        ts.Name AS StatusName,
        t.CreatedAt,
        t.AdditionalInfo
    FROM dbo.Tasks t
    INNER JOIN dbo.Users u ON t.UserId = u.Id
    INNER JOIN dbo.TaskStatuses ts ON t.StatusId = ts.Id
    WHERE t.Id = @TaskId;
END
GO

