-- Procedimiento para obtener un usuario por su ID
IF OBJECT_ID('dbo.usp_GetUserById', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_GetUserById;
GO
CREATE PROCEDURE dbo.usp_GetUserById
    @UserId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT Id, Name, Email FROM dbo.Users WHERE Id = @UserId;
END
GO