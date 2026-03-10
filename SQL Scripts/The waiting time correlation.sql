/* 
PRODUCT OWNER NOTE:
Goal: Determine if "High Wait" (>1h) drives longer hospital stays (LOS).
Result: INSIGNIFICANT IMPACT ON LOS. High-wait stays (3.62d) vs Low-wait (3.53d).
Observation: Only 6% of patients (183/3000) experience a High Wait. 
Business Strategy: 
1. The waiting process is already highly efficient (94% success rate). 
2. Because High Wait does not significantly increase stay duration, 
   spending engineering resources to "fix" the waiting room has LOW ROI.
Pivot: We should ignore "Wait Time" as a cost-driver and instead analyze 
why specific departments (like Neurology or Oncology) have 5+ day stays 
regardless of how fast they were admitted.
*/
SELECT
  CASE 
    WHEN wait_time_min > 60 THEN 'High Wait (>1h)' 
  ELSE 'Low Wait'
  END As wait_category,
  AVG (length_of_stay_days) as avg_los,
  COUNT (*) as patient_volume 
FROM `project-177b6d24-1659-419f-b25.1_1.Healthcare_patient_journey` 
GROUP BY 1