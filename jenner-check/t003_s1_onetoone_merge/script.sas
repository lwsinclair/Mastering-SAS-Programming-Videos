Data Customer;
INPUT orderid sales product$;
Datalines;
1 5000 Camera
2 6000 TV
3 4000 Fridge
4 8000 Laptop
5 7000 Desktop
;
RUN;
Data Sales;
Input orderid customername$ pincode;
Datalines;
1 Mike 560035
2 Rusell 560045
3 Adam 560078
4 Gary 560075
5 Steve 560076
6 Craig 560035
;
RUN;
Data onetoonemergeset;
merge customer sales;
run;
proc print data=onetoonemergeset;
title 'One-to-one merge of customer and sales';
run;
