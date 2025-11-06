select* from loan;
--KPIS--
--1.Total Loan Applications--
SELECT
count(id) as total_applications
FROM loan;
--MTD Loan Applications--
SELECT
count(id) as total_applications_for_MTD
FROM loan
where month(issue_date) = 12;
--PREVIOUS MTD Loan Applications--
SELECT
count(id) as total_applications_for_PMTD
FROM loan
where month(issue_date) = 11;
--2.Total Funded Amount--
select 
sum(loan_amount) as Total_Funded_Amount
from loan;
--MTD Total Funded Amount--
select 
sum(loan_amount) as Total_Funded_Amount_MTD
from loan
WHERE month(issue_date) = 12;
--PREVIOUS MTD Total Funded Amount--
select 
sum(loan_amount) as Total_Funded_Amount_PMTD
from loan
WHERE month(issue_date) = 11;

--3.Total Amount Received--
select 
sum(total_payment) as Total_Amount_Received
from loan;
--MTD Total Amount Received--
select 
sum(total_payment) as Total_Received_Amount_MTD
from loan
WHERE month(issue_date) = 12;
--PREVIOUS MTD Total Amount Received--
select 
sum(loan_amount) as Total_Received_Amount_PMTD
from loan
WHERE month(issue_date) = 11;
--4.Average Interest Rate--
select 
avg(int_rate)*100 as Avg_Int_Rate
from loan;
--MTD AVG_INT_RATE--
select 
avg(int_rate)*100 as Avg_Int_Rate_MTD
from loan
where month(issue_date) = 12;
-- PREVIOUS MTD AVG_INT_RATE--
select 
avg(int_rate)*100 as Avg_Int_Rate_PMTD
from loan
where month(issue_date) = 11;
--5.Average Debt-to-Income Ratio (DTI)--
select 
avg(dti)*100 As Avg_DTI
from loan;
-- MTD AVG_DTI--
select 
avg(dti)*100 As Avg_DTI_MTD
from loan
WHERE MONTH(issue_date) = 12;
-- PREVIOUS MTD AVG_DTI--
select 
avg(dti)*100 As Avg_DTI_PMTD
from loan
WHERE MONTH(issue_date) = 11;
-- GOOD LOAN ISSUED --
--1.Good Loan Application Percentage--
SELECT 
(count(case when loan_status = 'Fully Paid' or loan_status = 'Current'  then  id end)*100)
         /count(id) as GOOD_LOAN_APP_PERC
FROM loan;
--2.Good Loan Applications--
SELECT COUNT(CASE when loan_status = 'Fully Paid' or loan_status ='Current' THEN id END) as TOTAL_GOOD_LOAN_APP
FROM loan;
--3.Good Loan Funded Amount--
select 
sum(CASE when loan_status = 'Fully Paid' or loan_status ='Current' THEN loan_amount END) as TOTAL_GOOD_LOAN_AMOUNT
FROM loan;
--4.Good Loan Total Received Amount--
select 
sum(CASE when loan_status = 'Fully Paid' or loan_status ='Current' THEN total_payment END) AS TOTAL_GOOD_LOAN_RECEIVED_AMOUNT
FROM loan;

--Bad Loan KPIs--
--1.Bad Loan Application Percentage--
select count(CASE when loan_status = 'Charged off' THEN id END)*100/count(id) AS BAD_LOAN_APP_PERC
FROM loan;
--2.Bad Loan Applications--
select 
count(CASE when loan_status = 'Charged off' THEN id END) AS BAD_LOAN_APP
FROM loan;
--3.Bad Loan Funded Amount--
select 
sum(CASE when loan_status = 'Charged off' THEN loan_amount END) AS TOTAL_BAD_LOAN_FUNDED_AMOUNT
FROM loan;
--4.Bad Loan Total Received Amount-
select 
sum(CASE when loan_status = 'Charged off' THEN total_payment END) AS TOTAL_BADLOAN_RECEIVED_AMOUNT
FROM loan;
--LOAN STATUS--
SELECT
loan_status,
SUM(loan_amount) as loan_funded_amount,
sum(total_payment) as loan_received_amount,
avg(int_rate)*100 as total_avg_interest_rate,
avg(dti)*100 as total_avg_dti
from loan
group by loan_status;
-- QUERIES FOR DASHBOARD 2--
--1.MONTHLY TRENDS--
SELECT 
MONTh(issue_date) as MONTH_NUMBER,
DATENAME(MONTH,issue_date) as MONTH_NAME,
SUM(loan_amount) as loan_funded_amount,
sum(total_payment) as loan_received_amount,
avg(int_rate)*100 as total_avg_interest_rate,
avg(dti)*100 as total_avg_dti
from loan
group by DATENAME(MONTH, issue_date),MONTh(issue_date) 
order by MONTh(issue_date) ;
--2.Regional Analysis by State--
SELECT 
address_state as STATES,
SUM(loan_amount) as Loan_funded_amount,
sum(total_payment) as Loan_received_amount,
avg(int_rate)*100 as Total_avg_interest_rate,
avg(dti)*100 as Total_avg_dti
from loan
group by address_state
order by address_state;
--3.Loan Term Analysis--
SELECT 
term as Term,
COUNT(id) as Total_applications,
SUM(loan_amount) as Loan_funded_amount,
sum(total_payment) as Loan_received_amount
from loan
group by term
order by term;
--4.Employee Length Analysis--
SELECT 
emp_length as Employee_length,
COUNT(id) as Total_applications,
SUM(loan_amount) as Loan_funded_amount,
sum(total_payment) as Loan_received_amount
from loan
group by emp_length
order by emp_length;
--5.Loan Purpose Breakdown-- 
select
purpose as Loan_purpose,
COUNT(id) as Total_applications,
SUM(loan_amount) as Loan_funded_amount,
sum(total_payment) as Loan_received_amount
from loan
group by purpose
order by purpose;
-- 6.Home Ownership Analysis -- 
select 
home_ownership as Home_status,
COUNT(id) as Total_applications,
SUM(loan_amount) as Loan_funded_amount,
sum(total_payment) as Loan_received_amount
from loan
group by home_ownership 
order by home_ownership;




