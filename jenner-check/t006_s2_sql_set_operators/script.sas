proc sql;
CREATE TABLE one AS
SELECT name, age, height FROM sashelp.class
WHERE age<14 and LENGTH(name)<6;
quit;
proc sql;
CREATE TABLE two AS
SELECT name, weight, age FROM sashelp.class
WHERE age<14 and LENGTH(name)>5;
quit;
proc sql;
title 'UNION CORRESPONDING';
CREATE TABLE concat AS
SELECT * FROM one
OUTER UNION CORRESPONDING
SELECT * FROM two;
quit;
proc sql;
title 'union of names';
SELECT name, age FROM one
UNION
SELECT name, age FROM two;
quit;
