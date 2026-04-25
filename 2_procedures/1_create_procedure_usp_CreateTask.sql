USE [TaskManagerDB]
GO

/****** Objeto: StoredProcedure [dbo].[usp_CreateTask] Fecha de script: 24/04/2026 10:19:22 p. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE PROCEDURE [dbo].[usp_CreateTask]
    @Title NVARCHAR(200),
    @UserId INT,
    @AdditionalInfo NVARCHAR(MAX) = NULL, -- Parámetro opcional para el JSON
    @NewTaskId INT OUTPUT -- Parámetro de salida para devolver el ID creado
AS
BEGIN
    -- Previene que se devuelvan los recuentos de filas afectadas
    SET NOCOUNT ON;

    -- Obtiene el ID del estado inicial 'Pending'
    DECLARE @PendingStatusId INT;
    SELECT @PendingStatusId = Id FROM dbo.TaskStatuses WHERE Name = 'Pending';

    -- Si no se encuentra el estado 'Pending', lanza un error.
    IF @PendingStatusId IS NULL
    BEGIN
        THROW 50001, 'El estado inicial ''Pending'' no se encuentra en la tabla TaskStatuses.', 1;
        RETURN;
    END

    -- Inserta la nueva tarea en la tabla.
    -- La restricción CHK_AdditionalInfo_IsJSON se encargará de validar el JSON.
    -- Si @AdditionalInfo no es un JSON válido, la inserción fallará.
    INSERT INTO dbo.Tasks (Title, UserId, StatusId, AdditionalInfo)
    VALUES (@Title, @UserId, @PendingStatusId, @AdditionalInfo);

    -- Asigna el ID de la fila recién creada a la variable de salida.
    SET @NewTaskId = SCOPE_IDENTITY();
END
GO

