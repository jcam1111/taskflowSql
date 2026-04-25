USE [TaskManagerDB]
GO

/****** Objeto: StoredProcedure [dbo].[usp_GetTasksFiltered] Fecha de script: 24/04/2026 10:20:59 p. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE PROCEDURE [dbo].[usp_GetTasksFiltered]
    @UserId INT = NULL,
    @StatusId INT = NULL,
    @Priority NVARCHAR(50) = NULL, -- Filtrar por valor escalar del JSON
    @Tag NVARCHAR(50) = NULL      -- Filtrar por valor en un array del JSON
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
        t.AdditionalInfo, -- El JSON completo
        -- Usa JSON_VALUE para extraer campos específicos como columnas
        JSON_VALUE(t.AdditionalInfo, '$.Priority') AS Priority,
        JSON_VALUE(t.AdditionalInfo, '$.EstimatedEndDate') AS EstimatedEndDate,
        -- Usa JSON_QUERY para extraer objetos o arrays
        JSON_QUERY(t.AdditionalInfo, '$.Tags') AS Tags
    FROM
        dbo.Tasks t
    INNER JOIN
        dbo.Users u ON t.UserId = u.Id
    INNER JOIN
        dbo.TaskStatuses ts ON t.StatusId = ts.Id
    WHERE
        -- Filtro opcional por UserId
        (@UserId IS NULL OR t.UserId = @UserId)
        -- Filtro opcional por StatusId
        AND (@StatusId IS NULL OR t.StatusId = @StatusId)
        -- Filtro opcional por Priority (usa JSON_VALUE)
        AND (@Priority IS NULL OR JSON_VALUE(t.AdditionalInfo, '$.Priority') = @Priority)
        -- Filtro opcional por Tag (usa EXISTS con OPENJSON para mejor rendimiento)
        AND (@Tag IS NULL OR EXISTS (
            SELECT 1
            FROM OPENJSON(t.AdditionalInfo, '$.Tags')
            WHERE value = @Tag
        ))
    ORDER BY
        t.CreatedAt DESC;
END
GO

