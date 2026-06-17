data indcityinfo;
infile datalines dsd;
input CityName :$20. State :$20. Population CrimeRate;
datalines;
Agra,UttarPradesh,820000,65.4
Ahmedabad,Gujarat,810000,63.1
Allahabad,UttarPradesh,760000,96.9
Amritsar,Punjab,750000,32
Bangalore,Karnataka,1050000,77.5
Chennai,Tamil Nadu,1140000,86.6
Hyderabad,Telangana,1030000,54
Jaipur,Rajasthan,1030000,86.4
Kanpur,UttarPradesh,410000,123.2
Kolkata,West Bengal,1340000,38.3
;
run;
proc sql;
title 'percentage of state population in India';
select state, sum(population) as totalpop format=comma16.
from indcityinfo
where population>50000 group by state order by totalpop desc;
quit;
