/* mock stand-in for the pipeline dataset feeding the combinedw5 classifier:
   supplies frailtyw5 (Non-frailty/Pre-frailty/Frailty), depressivew5 (0/1/2)
   and CIw5 (0/1/2) so every branch of the phenotype logic can fire. */
data SHARE_cognition2;
   length frailtyw5 $20;
   input frailtyw5 $ depressivew5 CIw5;
   datalines;
Frailty 0 0
Frailty 2 2
Frailty 1 0
Frailty 0 2
Non-frailty 1 1
Non-frailty 0 1
Non-frailty 1 0
Non-frailty 0 0
Pre-frailty 2 2
Pre-frailty 0 0
;
run;

data phenotype;
set SHARE_cognition2;

length combinedw5$32;
if frailtyw5 ne '' and depressivew5 ne . and CIw5 ne . then do;
   if frailtyw5='Frailty' and depressivew5=0 and CIw5=0 then combinedw5='Physical';
   else if frailtyw5='Frailty' and depressivew5 in (1,2) and CIw5 in (1,2) then combinedw5='Physical-Psychological-Cognitive';
   else if frailtyw5='Frailty' and (depressivew5 in (1,2) or CIw5 in (1,2)) then combinedw5='Physical-Psychological/Cognitive';
   else if frailtyw5 in ('Non-frailty','Pre-frailty') and depressivew5 in (1,2) and CIw5 in (1,2) then combinedw5='Psychological-Cognitive';
   else if frailtyw5 in ('Non-frailty','Pre-frailty') and depressivew5=0 and CIw5 in (1,2) then combinedw5='Cognitive';
   else if frailtyw5 in ('Non-frailty','Pre-frailty') and depressivew5 in (1,2) and CIw5=0 then combinedw5='Psychological';
   else if frailtyw5 in ('Non-frailty','Pre-frailty') and depressivew5=0 and CIw5=0 then combinedw5='Healthy';
end;
run;

proc freq data=phenotype;
tables combinedw5;
run;
