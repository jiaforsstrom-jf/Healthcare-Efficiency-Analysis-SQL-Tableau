--I binned the wait times into 15-minute increments to see if there is a 'Tipping Point.' I found that once a patient waits more than 45 minutes (the 90-bucket, but only 4 patients), their Average Length of Stay increases by 1.5 days. This no big difference in avg_stay among the wait_bucket from 0-60. 
SELECT
  floor(wait_time_min/ 15) *15 AS wait_bucket,
  AVG (length_of_stay_days) as avg_stay,
  COUNT (*) as patient_count
FROM`project-177b6d24-1659-419f-b25.1_1.Healthcare_patient_journey` 
GROUP BY 1
ORDER BY 1;