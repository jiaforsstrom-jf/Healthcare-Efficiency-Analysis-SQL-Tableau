# Healthcare-Efficiency-Analysis-SQL-Tableau
"Analyzing patient flow and clinical throughput (Kaggle's dataset) to optimize hospital operations using BigQuery and Tableau."

1. Data Processing (SQL)
• Tool: Google BigQuery
• Key Metric Created: Procedure Velocity (Total Procedures / Length of Stay). This measures how "active" a patient's stay is.
• Segmentation: Used CASE statements to bucket patients into "High Wait" (>1hr) and "Low Wait" categories.

 2. Executive Summary of Insights
• Wait Time Paradox: 94% of patients have "Low Wait" times. High-wait patients (6%) do not stay significantly longer (3.62 vs 3.53 days), meaning waiting is an "Intake" issue, not a "Clinical" issue.
• Priority Success: Chronic patients are prioritized correctly, waiting ~1 minute less than standard patients.
• Departmental Bottleneck: The Polyclinic is the least efficient department, with the lowest Procedure Velocity (0.62) and highest LOS (3.67).

 3. Data Visualizations (Tableau)
Include your 4 screenshots here with brief captions.
• The "Success Rate" Donut : Shows the system is 94% efficient at intake.
• The Wait Time Impact: Proves Wait Time has a low ROI for optimization.
• The Efficiency Quadrant: Highlights Polyclinic as the primary target for workflow improvement.
• Triage success: Confirms triage protocols for Chronic patients are working.

 4. Recommendations (The Product Owner Voice)
1.  De-prioritize Wait-Time Software: The system is already 94% efficient; further investment offers diminishing returns.
2.  Polyclinic Audit: Launch a "Lean Six Sigma" review of Polyclinic workflows to match ER's procedure velocity (0.73).
