USE [TaskManagerDB]
GO

/****** Objeto: StoredProcedure [dbo].[usp_UpdateTaskJsonField] Fecha de script: 24/04/2026 10:21:31 p. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE PROCEDURE [dbo].[usp_UpdateTaskJsonField]
    @TaskId INT,
    @JsonPath NVARCHAR(MAX), -- ej: '$.Priority' o '$.FreeMetadata.ReviewedBy'
    @NewValue NVARCHAR(MAX)  -- ej: 'Critical' o 'true'
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Tasks
    SET AdditionalInfo = JSON_MODIFY(AdditionalInfo, @JsonPath, @NewValue)
    WHERE Id = @TaskId;

    -- Comprobar si la fila existía
    IF @@ROWCOUNT = 0
    BEGIN
        THROW 50404, 'La tarea con el Id especificado no existe.', 1;
        RETURN;
    END
END
GO

