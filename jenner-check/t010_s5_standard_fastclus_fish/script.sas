data fishdata;
input Obs Species Weight Length1 Height Width Sex $;
datalines;
1 1 242 23.2 38.4 13.4 NA
2 1 290 24 40 13.8 NA
3 1 340 23.9 39.8 15.1 NA
4 1 363 26.3 38.5 13.9 NA
5 1 430 26.5 36.6 15.1 NA
6 1 450 26.8 40.5 13.3 NA
7 1 500 26.8 40.6 15.1 NA
8 1 390 27.6 38.5 14.2 NA
9 1 450 27.6 39.4 14.5 NA
10 2 69 16.5 38.9 14.0 NA
11 2 78 17.5 38.7 13.8 NA
12 2 87 18.2 38.9 13.6 NA
;
run;
proc standard data=fishdata out=Stand mean=0 std=1;
var Height Length1 Width Weight ;
run;
proc fastclus data=Stand out=clust maxclusters=3 maxiter=100;
var Height Length1 Width Weight ;
run;
