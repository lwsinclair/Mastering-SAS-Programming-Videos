DATA aging ;
input days name $ ;
datalines;
8 arun
6 sumit
;
run ;
proc ttest data = aging h0 = 6 alpha = 0.05;
var days ;
run;
