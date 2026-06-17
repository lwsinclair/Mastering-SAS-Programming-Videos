Data orddetails;
input order_id cust_name$ total_val;
datalines;
123 ALLEN 5000
456 SMITH 4000
789 JOHN 3000
;
RUN;
Data custdetails;
Input order_id cust_name$;
DATALINES;
234 Andy
345 Rusell
567 John
;
RUN;
Data combineset;
SET orddetails custdetails;
run;
proc print data=combineset;
title 'Concatenated order and customer details';
run;
