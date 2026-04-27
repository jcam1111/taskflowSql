USE TaskManagerDB;
GO

IF OBJECT_ID('dbo.usp_GetStatusIdByName', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_GetStatusIdByName;
GO

CREATE PROCEDURE dbo.usp_GetStatusIdByName
    @Name VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    -- Este SP busca un estado por su nombre y devuelve su ID.
    SELECT Id FROM dbo.TaskStatuses WHERE Name = @Name;
END
GO
