/* 
PRODUCT OWNER NOTE:
Goal: Compare operational efficiency across Departments (ER, Oncology, etc.).
Result: HIGH SYSTEM STANDARDIZATION. All departments are performing within 
        a 5% variance of each other across Wait Time, LOS, and Velocity.
Key Observation: 
Polyclinic is the 'Lower Bound' of efficiency. Despite having the longest 
average stay (3.67d), it performs the fewest procedures per day (0.62). 
Conversely, the ER is the 'Upper Bound' for throughput (0.73 velocity).
Strategic Recommendation: 
Since no department is 'failing,' we should focus on 'Polyclinic Workflow 
Optimization' to bring its velocity (0.62) up to the hospital average (0.68). 
Even a 0.05 increase in velocity here could free up significant bed capacity 
given the high volume of Polyclinic patients.
*/

SELECT 
  department,
  AVG(Length_of_stay_days) as avg_los,
  AVg(procedures_count) as avg_procedures,
  AVG (wait_time_min) as avg_wait_time,
  SUM(procedures_count) / SUM (length_of_stay_days) as procedure_velocity
FROM `project-177b6d24-1659-419f-b25.1_1.Healthcare_patient_journey` 
Group By department
ORDER BY avg_los DESC