-- Procedimiento para verificar si un usuario existe por su Email
-- Devuelve 1 (true) o 0 (false)
IF OBJECT_ID('dbo.usp_UserExistsByEmail', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_UserExistsByEmail;
GO
CREATE PROCEDURE dbo.usp_UserExistsByEmail
    @Email NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM dbo.Users WHERE Email = @Email)
        SELECT CAST(1 AS BIT); -- True
    ELSE
        SELECT CAST(0 AS BIT); -- False
END
GO