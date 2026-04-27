USE TaskManagerDB;
GO

IF OBJECT_ID('dbo.usp_GetTaskStatuses', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_GetTaskStatuses;
GO

CREATE PROCEDURE dbo.usp_GetTaskStatuses
AS
BEGIN
    SET NOCOUNT ON;
    SELECT Id, Name FROM dbo.TaskStatuses ORDER BY Id;
END
GO