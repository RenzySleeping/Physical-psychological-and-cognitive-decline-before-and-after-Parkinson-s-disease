proc import datafile="D:\Database\SHARE\Harmonized Respondents.sav" out=harmonized dbms=sav replace;run;
proc import datafile="D:\Submitted\Multidomain and PD\Results\Physical frailty\Physical frailty in SHARE.sav" out=raw_physical_frailty dbms=sav replace;run;
proc import datafile="D:\Database\SHARE\All Waves Coverscreen Release\sharewX_rel9-0-0_gv_allwaves_cv_r.sav" out=cross dbms=sav replace;run;
proc sort data=harmonized; by mergeid; run;
proc sort data=raw_physical_frailty; by mergeid; run;
proc sort data=cross; by mergeid; run;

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

data cognition;
set harmonized;
verbalw4=r4verbf; if verbalw4>=40 then verbalw4=40; immediatew4=r4imrc; delayedw4=r4dlrc;
verbalw5=r5verbf; if verbalw5>=40 then verbalw5=40; immediatew5=r5imrc; delayedw5=r5dlrc;
verbalw6=r6verbf; if verbalw6>=40 then verbalw6=40; immediatew6=r6imrc; delayedw6=r6dlrc;
verbalw7=r7verbf; if verbalw7>=40 then verbalw7=40; immediatew7=r7imrc; delayedw7=r7dlrc;
verbalw8=r8verbf; if verbalw8>=40 then verbalw8=40; immediatew8=r8imrc; delayedw8=r8dlrc;
verbalw9=r9verbf; if verbalw9>=40 then verbalw9=40; immediatew9=r9imrc; delayedw9=r9dlrc;
keep mergeid verbalw: immediatew: delayedw:;
run;

data baseline;
merge harmonized physical_frailty depressive cognition cross;
by mergeid;

if inw5=1;

if rabmonth>. and rabyear>.;
format birthdate date9.;
birthdate=mdy(rabmonth,15,rabyear);

format interviewdatew5 date9.;
interviewdatew5=mdy(r5iwm,15,r5iwy);

age=YRDIF(birthdate,interviewdatew5,'ACTUAL');
if age>=50;

sex=ragender;

length residence$32;
if h5rural=1 then residence='Rural';
else if h5rural=0 then residence='Urban';
if residence='' then residence='Missing';

length education$32;
if raeducl=1 then education='Less than upper secondary';
else if raeducl=2 then education='Upper secondary/vocational training';
else if raeducl=3 then education='Tertiary';
if education='' then education='Missing';

if hh5hhres ne . then asset=hh5atotb/hh5hhres;
else asset=.;

length marital$32;
if r5mstat in (1,3) then marital='Married/partnered';
else if r5mstat in (4,5,7) then marital='Separated/divorced/widowed';
else if r5mstat=8 then marital='Never married';
if marital='' then marital='Missing';

length smoke$32;
if r5smoken=1 then smoke='Now';
else if r5smokev=1 then smoke='Ever';
else if r5smokev=0 then smoke='Never';
if smoke='' then smoke='Missing';

length drink$32;
if r5drinkx=0 then drink='None or less than monthly';
else if r5drinkx=1 then drink='Monthly';
else if r5drinkx in (2,3) then drink='Weekly';
else if r5drinkx=4 then drink='Daily';
if drink='' then drink='Missing';

if nmiss(frailty_indexw5,depressive_scorew5,verbalw5,immediatew5,delayedw5)=0;

if r5parkine=1 then PDw5=1; else if r5parkine=0 then PDw5=0;
if r6parkine=1 then PDw6=1; else if r6parkine=0 then PDw6=0;
if r7parkine=1 then PDw7=1; else if r7parkine=0 then PDw7=0;
if r8parkine=1 then PDw8=1; else if r8parkine=0 then PDw8=0;
if r9parkine=1 then PDw9=1; else if r9parkine=0 then PDw9=0;

if not missing(PDw5);

if r5alzdeme=0;

if max(of inw6-inw9)=1;

if PDw5=0;
run;

proc means data=baseline noprint;
var immediatew5;
output out=base_ref(drop=_type_ _freq_) mean=mu_base std=sd_base n=n_base;
run;
data immediate_z;
if _n_=1 then set base_ref;
set baseline;
array mem[*] immediatew4 immediatew5 immediatew6 immediatew7 immediatew8 immediatew9;
do i=1 to dim(mem);
   if not missing(mem[i]) and sd_base>0 then mem[i]=(mem[i]-mu_base)/sd_base;
end;
drop i mu_base sd_base n_base;
run;

proc means data=immediate_z noprint;
var delayedw5;
output out=base_ref(drop=_type_ _freq_) mean=mu_base std=sd_base n=n_base;
run;
data delayed_z;
if _n_=1 then set base_ref;
set immediate_z;
array mem[*] delayedw4 delayedw5 delayedw6 delayedw7 delayedw8 delayedw9;
do i=1 to dim(mem);
   if not missing(mem[i]) and sd_base>0 then mem[i]=(mem[i]-mu_base)/sd_base;
end;
drop i mu_base sd_base n_base;
run;

proc means data=delayed_z noprint;
var verbalw5;
output out=base_ref(drop=_type_ _freq_) mean=mu_base std=sd_base n=n_base;
run;
data verbal_z;
if _n_=1 then set base_ref;
set delayed_z;
array mem[*] verbalw4 verbalw5 verbalw6 verbalw7 verbalw8 verbalw9;
do i=1 to dim(mem);
   if not missing(mem[i]) and sd_base>0 then mem[i]=(mem[i]-mu_base)/sd_base;
end;
drop i mu_base sd_base n_base;
run;

data SHARE_cognition;
set verbal_z;
cognitionw4=(immediatew4+delayedw4+verbalw4)/3;
cognitionw5=(immediatew5+delayedw5+verbalw5)/3;
cognitionw6=(immediatew6+delayedw6+verbalw6)/3;
cognitionw7=(immediatew7+delayedw7+verbalw7)/3;
cognitionw8=(immediatew8+delayedw8+verbalw8)/3;
cognitionw9=(immediatew9+delayedw9+verbalw9)/3;
run;

proc means data=SHARE_cognition noprint;
var cognitionw5;
output out=comp_ref1(drop=_type_ _freq_) mean=comp1_mean std=comp1_std;
run;

data SHARE_cognition2;
if _n_=1 then set comp_ref1;
set SHARE_cognition;

array cognition[*] cognitionw4 cognitionw5 cognitionw6 cognitionw7 cognitionw8 cognitionw9;
do i=1 to dim(cognition);
   if not missing(cognition[i]) and comp1_std>0 then cognition[i]=(cognition[i]-comp1_mean)/comp1_std;
end;
drop i comp1_mean comp1_std;

if not missing(cognitionw5) then do;
   if cognitionw5<=-1.5 then cognition_impairedw5=2;
   else if -1.5<cognitionw5 and cognitionw5<=-1 then cognition_impairedw5=1;
   else if cognitionw5>-1 then cognition_impairedw5=0;
end;
if not missing(immediatew5) then do;
   if immediatew5<=-1.5 then immediate_impairedw5=2;
   else if -1.5<immediatew5 and immediatew5<=-1 then immediate_impairedw5=1;
   else if immediatew5>-1 then immediate_impairedw5=0;
end;
if not missing(delayedw5) then do;
   if delayedw5<=-1.5 then delayed_impairedw5=2;
   else if -1.5<delayedw5 and delayedw5<=-1 then delayed_impairedw5=1;
   else if delayedw5>-1 then delayed_impairedw5=0;
end;
if not missing(verbalw5) then do;
   if verbalw5<=-1.5 then verbal_impairedw5=2;
   else if -1.5<verbalw5 and verbalw5<=-1 then verbal_impairedw5=1;
   else if verbalw5>-1 then verbal_impairedw5=0;
end;
if max(cognition_impairedw5,immediate_impairedw5,delayed_impairedw5,verbal_impairedw5)=2 then CIw5=2;
else if max(cognition_impairedw5,immediate_impairedw5,delayed_impairedw5,verbal_impairedw5)=1 then CIw5=1;
else if cognition_impairedw5=0 and immediate_impairedw5=0 and delayed_impairedw5=0 and verbal_impairedw5=0 then CIw5=0;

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

proc means data=SHARE_cognition2;
var cognitionw: immediatew: delayedw: verbalw:;
run;

proc rank data=SHARE_cognition2 out=SHARE_asset group=3;
var asset;
ranks tertile_asset;
run;

data origin;
set SHARE_asset;
if tertile_asset=. then tertile_asset=99;
run;

proc freq data=origin;
tables combinedw5;
run;

data SHARE_baseline;
set origin;

timew5=0;

if r6iwy>. and r6iwm>. then do;
   format interviewdatew6 date9.;
   interviewdatew6=mdy(r6iwm,15,r6iwy);
   timew6=YRDIF(interviewdatew5,interviewdatew6,'ACTUAL');
end;
else if inw6=1 then timew6=2;
else timew6=.;

if r7iwy>. and r7iwm>. then do;
   format interviewdatew7 date9.;
   interviewdatew7=mdy(r7iwm,15,r7iwy);
   timew7=YRDIF(interviewdatew5,interviewdatew7,'ACTUAL');
end;
else if inw7=1 then timew7=4;
else timew7=.;

if r8iwy>. and r8iwm>. then do;
   format interviewdatew8 date9.;
   interviewdatew8=mdy(r8iwm,15,r8iwy);
   timew8=YRDIF(interviewdatew5,interviewdatew8,'ACTUAL');
end;
else if inw8=1 then timew8=7;
else timew8=.;

if r9iwy>. and r9iwm>. then do;
   format interviewdatew9 date9.;
   interviewdatew9=mdy(r9iwm,15,r9iwy);
   timew9=YRDIF(interviewdatew5,interviewdatew9,'ACTUAL');
end;
else if inw9=1 then timew9=9;
else timew9=.;

new_PD=0;time_PD=.;

if PDw6=1 then do;
   new_PD=1;
   time_PD=timew6/2;
end;
else if PDw7=1 then do;
   new_PD=1;
   if inw6=1 then time_PD=(timew6+timew7)/2;
   else time_PD=timew7/2;
end;
else if PDw8=1 then do;
   new_PD=1;
   if inw7=1 then time_PD=(timew7+timew8)/2;
   else if inw6=1 then time_PD=(timew6+timew8)/2;
   else time_PD=timew8/2;
end;
else if PDw9=1 then do;
   new_PD=1;
   if inw8=1 then time_PD=(timew8+timew9)/2;
   else if inw7=1 then time_PD=(timew7+timew9)/2;
   else if inw6=1 then time_PD=(timew6+timew9)/2;
   else time_PD=timew9/2;
end;

if new_PD=0 then do;
    if inw9=1 then time_PD=timew9+1;
    else if inw8=1 then time_PD=timew8+1;
    else if inw7=1 then time_PD=timew7+1;
    else if inw6=1 then time_PD=timew6+1;
end;
run;

proc freq data=SHARE_baseline;
tables new_PD;
run;
proc means data=SHARE_baseline;
class new_PD;
var time_PD;
run;



%let class=sex residence education tertile_asset marital smoke drink; 
proc phreg data=SHARE_baseline;
class frailtyw5(ref='Non-frailty') &class/param=ref;
model time_PD*new_PD(0)=frailtyw5 age &class/rl ties=efron;
run;
proc phreg data=SHARE_baseline;
class depressivew5(ref='0') &class/param=ref;
model time_PD*new_PD(0)=depressivew5 age &class/rl ties=efron;
run;
proc phreg data=SHARE_baseline;
class CIw5(ref='0') &class/param=ref;
model time_PD*new_PD(0)=CIw5 age &class/rl ties=efron;
run;
proc phreg data=SHARE_baseline;
class combinedw5(ref='Healthy') &class/param=ref;
model time_PD*new_PD(0)=combinedw5 age &class/rl ties=efron;
run;

