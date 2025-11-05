--create a join table
select * from [Absenteeism_at_work-1] a
left join [compensation] b
on a.ID = b.ID
left join Reasons r on
a.Reason_for_absence = r.Number

--find the healthiest employee for bonus
select * from [Absenteeism_at_work-1]
where Social_drinker = 0 and Social_smoker = 0
and Body_mass_index < 25 and
Absenteeism_time_in_hours < (select AVG(Absenteeism_time_in_hours) from [Absenteeism_at_work-1])

-- Compensation rate increase for non-smokers / (Budget $983,221)/(40 hrs a week)/ ( $0.68/hr increase)/(Leads to $1,414.40 increase per year)
select count(*) as nonsmokers from [Absenteeism_at_work-1]
where Social_smoker = 0

--optimize this query
select
a.ID,
r.Reason,
Month_of_absence,
Body_mass_index,
CASE WHEN Body_mass_index < 18.5 then 'Underweight'
	 WHEN Body_mass_index BETWEEN 18.5 and 25 then 'Healthy Weight'
	 WHEN Body_mass_index BETWEEN 25 and 30 then 'Overweight'
	 WHEN Body_mass_index > 30 then 'Obese'
	 ELSE 'Unknown' end as BMI_Category,
CASE WHEN Month_of_absence IN (12,1,2) THEN 'Winter'
	 WHEN Month_of_absence IN (3,4,5) THEN 'Spring'
	 WHEN Month_of_absence IN (6,7,8) THEN 'Summer'
	 WHEN Month_of_absence IN (9,10,11) THEN 'Fall'
	 ELSE 'Unknow' END as Season_Names,
Month_of_absence,
Day_of_the_week,
Transportation_expense,
Education,
Son,
Social_drinker,
Social_smoker,
Pet,
Disciplinary_failure,
Age,
Work_load_Average_day,
Absenteeism_time_in_hours
from [Absenteeism_at_work-1] a
left join [compensation] b
on a.ID = b.ID
left join Reasons r on
a.Reason_for_absence = r.Number