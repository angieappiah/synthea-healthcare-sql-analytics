 --use encounter and observations
 --create a stored procedure using encounter, create a parameter  for encounter class

USE [Emade_Dev]
GO
/****** Object:  StoredProcedure [dbo].[sp_PullEncounterData]    Script Date: 1/31/2025 8:36:53 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Developer:		Ahnji
-- Create date: 1/31/2025
-- Description:	Initial Process to create encounter data
-- 1/31/2025: Adding parameter @ENCOUNTERCLASS to the stored procedure using the ENCOUNTERCLASS field
-- =============================================


CREATE or Alter PROCEDURE sp_PullENCOUNTERData
	-- Add the parameters for the stored procedure here
	 (@ENCOUNTERCLASS VARCHAR(50)
	)


AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
SELECT TOP (1000) [Id]
      ,[START]
      ,[STOP]
      ,[PATIENT]
      ,[ORGANIZATION]
      ,[PROVIDER]
      ,[PAYER]
      ,[ENCOUNTERCLASS]
      ,[CODE]
      ,[DESCRIPTION]
      ,[BASE_ENCOUNTER_COST]
      ,[TOTAL_CLAIM_COST]
      ,[PAYER_COVERAGE]
      ,[REASONCODE]
      ,[REASONDESCRIPTION]
  FROM [Emade_Dev].[dbo].[Encounters]
  WHERE ENCOUNTERCLASS = @encounterclass
END
GO


select * 
from Encounters

select * 
from Observations