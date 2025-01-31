use Emade_Dev

select * 
From 

(
select year, pct_female_students
from university_year
Group by year, pct_female_students
)Source_table

pivot(count([year])
for year in ([2011],[2012],[2013],[2014],[2015],[2016]))
as Target_table


--show records counts by each category in the allegies table
select * from 

(
select CATEGORY, SYSTEM, DESCRIPTION
from Allergies
Group by CATEGORY, SYSTEM, DESCRIPTION
) Source_table

pivot(count([CATEGORY])
for CATEGORY in ([environment],[food],[medication]))
as Dest_table

--pivot(count([SYSTEM])
--for SYSTEM in ([SNOMED-CT],[RxNorm]))
--as Dest_table

--pivot(count([DESCRIPTION])
--for DESCRIPTION in ([Wheal (finding)],[Diarrhea (finding)], [Eruption of skin (disorder)],[Rhinoconjunctivitis (disorder)],[Anaphylaxis (disorder)],
--[Cough (finding)],[Wheezing],[Dyspnea (finding)],[Finding of vomiting (finding)]))
--as Dest_table