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


  use encounter and observation
    create a stored procedure using encounter, create a parameter  for encounter class
