Data admindept;
Input empid name $ salary DOJ date9.;
DATALINES;
1 Rick 623.3 02APR2001
3 Mike 611.5 21OCT2000
6 Tusar 578.6 01MAR2009
;
RUN;
data format_set2;
set admindept;
format name $upcase9. salary dollar10.2 DOJ date9.;
run;
proc print data=format_set2;
title 'Formatted admin department';
run;
