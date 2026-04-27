USE TaskManagerDB;
GO

-- Procedimiento para verificar si un usuario existe por su ID
-- Devuelve 1 (true) o 0 (false)
IF OBJECT_ID('dbo.usp_UserExists', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_UserExists;
GO
CREATE PROCEDURE dbo.usp_UserExists
    @UserId INT
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM dbo.Users WHERE Id = @UserId)
        SELECT CAST(1 AS BIT); -- True
    ELSE
        SELECT CAST(0 AS BIT); -- False
END
GO