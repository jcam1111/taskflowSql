USE [TaskManagerDB]
GO

/****** Objeto: StoredProcedure [dbo].[usp_UpdateTaskStatus] Fecha de script: 24/04/2026 10:21:57 p. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE PROCEDURE [dbo].[usp_UpdateTaskStatus]
    @TaskId INT,
    @NewStatusId INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @CurrentStatusId INT;
    DECLARE @PendingStatusId INT;
    DECLARE @DoneStatusId INT;

    -- Obtener el estado actual de la tarea
    SELECT @CurrentStatusId = StatusId FROM dbo.Tasks WHERE Id = @TaskId;

    -- Si la tarea no existe, lanza un error
    IF @CurrentStatusId IS NULL
    BEGIN
        THROW 50404, 'La tarea con el Id especificado no existe.', 1;
        RETURN;
    END

    -- Obtener los IDs de los estados 'Pending' y 'Done'
    SELECT @PendingStatusId = Id FROM dbo.TaskStatuses WHERE Name = 'Pending';
    SELECT @DoneStatusId = Id FROM dbo.TaskStatuses WHERE Name = 'Done';

    -- Aplicar la regla de negocio
    IF @CurrentStatusId = @PendingStatusId AND @NewStatusId = @DoneStatusId
    BEGIN
        -- Si la regla se rompe, lanza un error con un mensaje claro
        THROW 50400, 'Regla de negocio violada: Una tarea no puede pasar directamente de ''Pending'' a ''Done''.', 1;
        RETURN;
    END

    -- Si la regla no se rompe, actualiza el estado
    UPDATE dbo.Tasks
    SET StatusId = @NewStatusId
    WHERE Id = @TaskId;
END
GO

