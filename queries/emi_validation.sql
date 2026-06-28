-- Validate EMI schedule matches loan amount + interest
SELECT loan_id, SUM(emi_amount) AS total_emi
FROM emi_schedule
GROUP BY loan_id
HAVING SUM(emi_amount) <> (
  SELECT principal + interest 
  FROM loans 
  WHERE loans.loan_id = emi_schedule.loan_id
);
