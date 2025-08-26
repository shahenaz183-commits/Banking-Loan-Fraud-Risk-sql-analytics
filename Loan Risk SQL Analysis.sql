SELECT * FROM transactions.nz_bank_loans_synthetic_with_dates;

# Total Loans by Purpose
SELECT purpose, count(*) AS loan_count,
		ROUND(SUM(loan_amount),2) AS total_disbursed
FROM nz_bank_loans_synthetic_with_dates
GROUP BY purpose
ORDER BY loan_count DESC;

# Average Loan by Home Ownership
SELECT home_ownership, 
       COUNT(*) AS borrowers,
       ROUND(AVG(loan_amount),2) AS avg_loan,
       ROUND(AVG(annual_income),2) AS avg_income
FROM nz_bank_loans_synthetic_with_dates
GROUP BY home_ownership;

# Loan Distribution by Term
SELECT term, count(*) AS total_loan,
		ROUND(AVG(loan_amount),2) AS AVG_loan
FROM nz_bank_loans_synthetic_with_dates
GROUP BY term;

# Borrower Age Distribution
SELECT FLOOR(age/10)*10 AS age_group, 
       COUNT(*) AS borrowers
FROM nz_bank_loans_synthetic_with_dates
GROUP BY FLOOR(age/10)*10
ORDER BY age_group;

#Borrower Demographics
SELECT region, gender, COUNT(*) AS borrower_count
FROM nz_bank_loans_synthetic_with_dates
GROUP BY region, gender
ORDER BY borrower_count DESC;

# Default Rate by Grade
SELECT grade,
		COUNT(*) AS total_loans,
        SUM('default') AS total_default,
        ROUND(SUM('default')*100.0/COUNT(*),2) AS default_rate
 FROM nz_bank_loans_synthetic_with_dates
 GROUP BY grade
 ORDER BY default_rate DESC;
 
#Average Credit Score by Application Type
SELECT application_type, 
       ROUND(AVG(credit_score),2) AS avg_credit_score,
       ROUND(AVG(loan_amount),2) AS avg_loan
FROM nz_bank_loans_synthetic_with_dates
GROUP BY application_type;

        
# Average Credit Score by Region
SELECT region, Round(avg(credit_score),2) AS AVG_credit_score
FROM nz_bank_loans_synthetic_with_dates
GROUP BY region
ORDER BY AVG_credit_score

# Income Mismatch & fraud
SELECT CASE
		WHEN income_mismatch_ratio > 1 then "High mismatch"
        ELSE 'Low/NO Mismatch'
	END as mismatch_group,
    COUNT(*) As loans,
    SUM(fraud) As fraud_cases,
    ROUND(SUM(fraud)*100.0/COUNT(*),2) as fraud_rate
FROM nz_bank_loans_synthetic_with_dates
GROUP BY mismatch_group;

# Risk Segmentation (High vs Low Risk Borrowers)
SELECT CASE
		WHEN credit_score < 600 OR dti > 20 THEN "High RISK"
        WHEN credit_score BETWEEN 600 AND 700 THEN "Medium RISK"
		ELSE "Low RISK"
	END AS risk_category,
    COUNT(*) AS NO_of_borrower,
    ROUND(SUM("default")*100.0/COUNT(*),2) AS default_rate,
	ROUND(AVG("interest_rate"),3) AS avg_interest_rate
FROM nz_bank_loans_synthetic_with_dates
GROUP BY risk_category;

# Device Change & Fraud Risk
SELECT device_change_30d, 
       COUNT(*) AS total_loans,
       SUM(fraud) AS fraud_cases,
       ROUND(SUM(fraud)*100.0/COUNT(*),2) AS fraud_rate
FROM nz_bank_loans_synthetic_with_dates
GROUP BY device_change_30d;

#fungding Efficiency
SELECT purpose, application_type, 		
		ROUND(AVG(days_to_fund),2) AS avg_days_to_fund,
        MAX(days_to_fund) As Max_days_to_fund
FROM nz_bank_loans_synthetic_with_dates
GROUP BY purpose, application_type
ORDER BY avg_days_to_fund;

# Early vs Late Defaults
SELECT term, 
       ROUND(AVG("default"),2) AS default_rate,
       ROUND(AVG(days_to_fund),2) AS avg_days_to_fund
FROM nz_bank_loans_synthetic_with_dates
GROUP BY term;


#Predictive Indicators of Default
SELECT ROUND(AVG(credit_score),2) AS avg_credit_score,
	   ROUND(AVG(dti),2) AS avg_dti,
       ROUND(AVG(util),2) AS avg_util,
       ROUND(AVG(inquiries_6m),2) AS avg_inquiries_6m,
       ROUND(SUM("default")*100.0/COUNT(*),2) AS default_rate
FROM nz_bank_loans_synthetic_with_dates;


		





