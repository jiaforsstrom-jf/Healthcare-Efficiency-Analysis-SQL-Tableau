--Hypothesis: Chronic patients (high-complexity) would have higher friction/wait times.
--Result: DATA DISPROVED HYPOTHESIS. Chronic patients actually wait slightly less (33.08 min) than standard patients (33.49 min).
--Insight: The current triage system successfully prioritizes chronic patients,minimizing their friction. --Next Step: Investigate if 'Standard' patient volume is causing a bottleneck that slows down throughput for non-emergency cases.
--"I initially targeted a 10% reduction in wait times for chronic patients. However, SQL analysis revealed that chronic patients already experience lower wait times than standard patients (33.08 vs 33.49 min). This indicated that the 'friction' for these patients isn't in the waiting room, but likely in the treatment phase. I shifted my product focus to reducing 'Length of Stay' instead, where the real cost-savings exist."
SELECT
  chronic_condition,
  AVG(wait_time_min) AS avg_wait
FROM`project-177b6d24-1659-419f-b25.1_1.Healthcare_patient_journey` 
GROUP BY 1;