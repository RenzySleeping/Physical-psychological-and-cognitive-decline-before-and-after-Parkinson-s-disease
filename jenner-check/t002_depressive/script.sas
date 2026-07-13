data depressive;
set harmonized;

depressive_scorew4=r4eurod;
if not missing(depressive_scorew4) then do;
   if depressive_scorew4>=6 then depressivew4=2;
   else if depressive_scorew4 in (4,5) then depressivew4=1;
   else if depressive_scorew4>=0 then depressivew4=0;
end;

depressive_scorew5=r5eurod;
if not missing(depressive_scorew5) then do;
   if depressive_scorew5>=6 then depressivew5=2;
   else if depressive_scorew5 in (4,5) then depressivew5=1;
   else if depressive_scorew5>=0 then depressivew5=0;
end;

depressive_scorew6=r6eurod;
if not missing(depressive_scorew6) then do;
   if depressive_scorew6>=6 then depressivew6=2;
   else if depressive_scorew6 in (4,5) then depressivew6=1;
   else if depressive_scorew6>=0 then depressivew6=0;
end;

depressive_scorew7=r7eurod;
if not missing(depressive_scorew7) then do;
   if depressive_scorew7>=6 then depressivew7=2;
   else if depressive_scorew7 in (4,5) then depressivew7=1;
   else if depressive_scorew7>=0 then depressivew7=0;
end;

depressive_scorew8=r8eurod;
if not missing(depressive_scorew8) then do;
   if depressive_scorew8>=6 then depressivew8=2;
   else if depressive_scorew8 in (4,5) then depressivew8=1;
   else if depressive_scorew8>=0 then depressivew8=0;
end;

depressive_scorew9=r9eurod;
if not missing(depressive_scorew9) then do;
   if depressive_scorew9>=6 then depressivew9=2;
   else if depressive_scorew9 in (4,5) then depressivew9=1;
   else if depressive_scorew9>=0 then depressivew9=0;
end;

keep mergeid depressive_scorew: depressivew:;
run;

proc freq data=depressive;
tables depressivew5 depressivew9;
run;
