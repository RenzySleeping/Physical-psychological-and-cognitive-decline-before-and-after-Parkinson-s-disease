data physical_frailty;
set raw_physical_frailty;

length frailtyw4$20;
if not missing(frailty_indexw4) then do;
   if frailty_indexw4<0.1 then frailtyw4='Non-frailty';
   else if 0.1<=frailty_indexw4 and frailty_indexw4<=0.21 then frailtyw4='Pre-frailty';
   else if frailty_indexw4>0.21 then frailtyw4='Frailty';
end;

length frailtyw5$20;
if not missing(frailty_indexw5) then do;
   if frailty_indexw5<0.1 then frailtyw5='Non-frailty';
   else if 0.1<=frailty_indexw5 and frailty_indexw5<=0.21 then frailtyw5='Pre-frailty';
   else if frailty_indexw5>0.21 then frailtyw5='Frailty';
end;

length frailtyw6$20;
if not missing(frailty_indexw6) then do;
   if frailty_indexw6<0.1 then frailtyw6='Non-frailty';
   else if 0.1<=frailty_indexw6 and frailty_indexw6<=0.21 then frailtyw6='Pre-frailty';
   else if frailty_indexw6>0.21 then frailtyw6='Frailty';
end;

length frailtyw7$20;
if not missing(frailty_indexw7) then do;
   if frailty_indexw7<0.1 then frailtyw7='Non-frailty';
   else if 0.1<=frailty_indexw7 and frailty_indexw7<=0.21 then frailtyw7='Pre-frailty';
   else if frailty_indexw7>0.21 then frailtyw7='Frailty';
end;

length frailtyw8$20;
if not missing(frailty_indexw8) then do;
   if frailty_indexw8<0.1 then frailtyw8='Non-frailty';
   else if 0.1<=frailty_indexw8 and frailty_indexw8<=0.21 then frailtyw8='Pre-frailty';
   else if frailty_indexw8>0.21 then frailtyw8='Frailty';
end;

length frailtyw9$20;
if not missing(frailty_indexw9) then do;
   if frailty_indexw9<0.1 then frailtyw9='Non-frailty';
   else if 0.1<=frailty_indexw9 and frailty_indexw9<=0.21 then frailtyw9='Pre-frailty';
   else if frailty_indexw9>0.21 then frailtyw9='Frailty';
end;
run;

proc freq data=physical_frailty;
tables frailtyw5 frailtyw9;
run;
