SELECT * FROM customerdb.customertransaction;

-- 1 Fill missing email addresses with a placeholder

set sql_safe_updates=0;

update customertransaction
set email = 'unknown@example.com'
where email = ' '
;

-- will set null spaces to value = "unknown@example.com"

-- 2 Identify and remove duplicate records based on phone number

delete from customertransaction
where TransactionID not in 
(select * from (
select min(transactionID)
from customertransaction
group by phonenumber
) as temp_table
);


-- 3 Fix Email Format Issues

Update customertransaction
set email = concat(email,'.com')
where email not like '%com'


-- 4 Standardize Payment Method Names

Update customertransaction
set Paymentmethod = 'Credit Card'
where paymentmethod like '%card%';


-- 5 Remove Failed transactions from the datatset

delete from customertransaction
where status = 'failed';

-- 6 Replace Negative purchaseamount with null alter 

update customertransaction
set purchaseamount = null
where purchaseamount < 0;

-- 7 Capitalize the first letter in customername

update customertransaction
set customername = concat(
upper(left(customername,1)),lower(substr(customername,2))
)
where customername is not null;