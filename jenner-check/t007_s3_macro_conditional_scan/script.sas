data electronic_order;
input order_id sales quantity;
datalines;
1 150 2
2 250 3
3 150 1
;
run;
%Macro Output(Sales_Amount=);
  %If &Sales_Amount >=200 %then %do;
    Proc Print data=electronic_order;
    where Sales = &Sales_Amount;
    Run;
  %End;
  %Else %do;
    proc Print Data=electronic_order;
    Where Sales = &Sales_Amount;
    Run;
  %End;
%Mend;
%Output(Sales_amount=150);

%let DSN=electronic_order;
%let var=Sales quantity;
proc means data=&DSN;
title1 "%UPCASE(%SCAN(&VAR,1)) and %UPCASE(%SCAN(&VAR,2))";
var &var;
run;
