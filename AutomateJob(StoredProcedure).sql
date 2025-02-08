USE [Emade_Dev]
GO

DECLARE	@return_value int

EXEC	@return_value = [dbo].[sp_PullObservationsData]"laboratory"

SELECT	'Return Value' = @return_value

GO

--migrate all tables from Emade_Dev to Emade_Prod and Emade_Test
