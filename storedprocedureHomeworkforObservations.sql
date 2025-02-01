 --use encounter and observations
 --create a stored procedure using encounter, create a parameter  for encounter class

USE [Emade_Dev]
GO
/****** Object:  StoredProcedure [dbo].[sp_PullObservationsData]    Script Date: 1/31/2025 8:36:53 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Developer:		Ahnji
-- Create date: 1/31/2025
-- Description:	Initial Process to create Observations data
-- 1/31/2025: Adding parameter @CATEGORY to the stored procedure using the @Category field
-- =============================================


CREATE or Alter PROCEDURE sp_PullObservationsData
	-- Add the parameters for the stored procedure here
	 (@DESCRIPTION VARCHAR(100)
	)

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT TOP (1000) [DATE]
      ,[PATIENT]
      ,[ENCOUNTER]
      ,[CATEGORY]
      ,[Code]
      ,[DESCRIPTION]
      ,[Value]
      ,[Units]
      ,[Type]
  FROM [Emade_Dev].[dbo].[Observations]
  WHERE DESCRIPTION = @description
END
GO
