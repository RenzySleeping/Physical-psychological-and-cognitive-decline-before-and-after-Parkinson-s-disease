proc import datafile="D:\Database\SHARE\Harmonized Respondents.sav" out=harmonized replace;run;
proc import datafile="D:\Multidomain and PD\Results\Physical frailty\Physical frailty in SHARE.sav" out=raw_physical_frailty replace;run;
proc import datafile="D:\Database\SHARE\All Waves Coverscreen Release\sharewX_rel9-0-0_gv_allwaves_cv_r.sav" out=cross replace;run;
proc sort data=harmonized;by mergeid;run;
proc sort data=raw_physical_frailty;by mergeid;run;
proc sort data=cross;by mergeid;run;

data physical_frailty;
set raw_physical_frailty;
length frailtyw4$20;if .<frailty_indexw4<0.1 then frailtyw4='Non-frailty';else if 0.1=<frailty_indexw4<=0.21 then frailtyw4='Pre-frailty';else if frailty_indexw4>0.21 then frailtyw4='Frailty';
length frailtyw5$20;if .<frailty_indexw5<0.1 then frailtyw5='Non-frailty';else if 0.1=<frailty_indexw5<=0.21 then frailtyw5='Pre-frailty';else if frailty_indexw5>0.21 then frailtyw5='Frailty';
length frailtyw6$20;if .<frailty_indexw6<0.1 then frailtyw6='Non-frailty';else if 0.1=<frailty_indexw6<=0.21 then frailtyw6='Pre-frailty';else if frailty_indexw6>0.21 then frailtyw6='Frailty';
length frailtyw7$20;if .<frailty_indexw7<0.1 then frailtyw7='Non-frailty';else if 0.1=<frailty_indexw7<=0.21 then frailtyw7='Pre-frailty';else if frailty_indexw7>0.21 then frailtyw7='Frailty';
length frailtyw8$20;if .<frailty_indexw8<0.1 then frailtyw8='Non-frailty';else if 0.1=<frailty_indexw8<=0.21 then frailtyw8='Pre-frailty';else if frailty_indexw8>0.21 then frailtyw8='Frailty';
length frailtyw9$20;if .<frailty_indexw9<0.1 then frailtyw9='Non-frailty';else if 0.1=<frailty_indexw9<=0.21 then frailtyw9='Pre-frailty';else if frailty_indexw9>0.21 then frailtyw9='Frailty';
length frailtyw5_sen$20;if .<frailty_indexw5_sen<0.1 then frailtyw5_sen='Non-frailty';else if 0.1=<frailty_indexw5_sen<=0.21 then frailtyw5_sen='Pre-frailty';else if frailty_indexw5_sen>0.21 then frailtyw5_sen='Frailty';
keep mergeid frailtyw: frailty_indexw:;
run;

data depressive;
set harmonized;
depressive_scorew1=r1eurod;
depressive_scorew2=r2eurod;
depressive_scorew4=r4eurod;if depressive_scorew4>=6 then depressivew4=2;else if depressive_scorew4 in (4,5) then depressivew4=1;else if depressive_scorew4>=0 then depressivew4=0;
depressive_scorew5=r5eurod;if depressive_scorew5>=6 then depressivew5=2;else if depressive_scorew5 in (4,5) then depressivew5=1;else if depressive_scorew5>=0 then depressivew5=0;
depressive_scorew6=r6eurod;if depressive_scorew6>=6 then depressivew6=2;else if depressive_scorew6 in (4,5) then depressivew6=1;else if depressive_scorew6>=0 then depressivew6=0;
depressive_scorew7=r7eurod;if depressive_scorew7>=6 then depressivew7=2;else if depressive_scorew7 in (4,5) then depressivew7=1;else if depressive_scorew7>=0 then depressivew7=0;
depressive_scorew8=r8eurod;if depressive_scorew8>=6 then depressivew8=2;else if depressive_scorew8 in (4,5) then depressivew8=1;else if depressive_scorew8>=0 then depressivew8=0;
depressive_scorew9=r9eurod;if depressive_scorew9>=6 then depressivew9=2;else if depressive_scorew9 in (4,5) then depressivew9=1;else if depressive_scorew9>=0 then depressivew9=0;
keep mergeid depressive_scorew: depressivew:;
run;

data cognition;
set harmonized;
if r1verbf>=40 then r1verbf=40;verbalw1=r1verbf;immediatew1=r1imrc;delayedw1=r1dlrc;
if r2verbf>=40 then r2verbf=40;verbalw2=r2verbf;immediatew2=r2imrc;delayedw2=r2dlrc;
if r4verbf>=40 then r4verbf=40;verbalw4=r4verbf;immediatew4=r4imrc;delayedw4=r4dlrc;
if r5verbf>=40 then r5verbf=40;verbalw5=r5verbf;immediatew5=r5imrc;delayedw5=r5dlrc;
if r6verbf>=40 then r6verbf=40;verbalw6=r6verbf;immediatew6=r6imrc;delayedw6=r6dlrc;
if r7verbf>=40 then r7verbf=40;verbalw7=r7verbf;immediatew7=r7imrc;delayedw7=r7dlrc;
if r8verbf>=40 then r8verbf=40;verbalw8=r8verbf;immediatew8=r8imrc;delayedw8=r8dlrc;
if r9verbf>=40 then r9verbf=40;verbalw9=r9verbf;immediatew9=r9imrc;delayedw9=r9dlrc;
keep mergeid verbalw: immediatew: delayedw:;
run;

data baseline;
merge harmonized physical_frailty depressive cognition cross;
by mergeid;

if inw5=1;
if rabmonth>. and rabyear>.;
format birthdate date9.;birthdate=mdy(rabmonth,15,rabyear);
format interviewdatew5 date9.;interviewdatew5=mdy(r5iwm,15,r5iwy);
age=YRDIF(birthdate,interviewdatew5,'ACTUAL');
if age>=50;
age_group=1+floor((age-50)/5);
if age_group<1 then age_group=1;
else if age_group>7 then age_group=7;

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

asset=hh5atotb/hh5hhres;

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

length socialactivity$10;
if r5socyr=1 then socialactivity='Yearly';
else if r5socyr=0 then socialactivity='No';
if socialactivity='' then socialactivity='Missing';

length livealone$32;
if hh5hhres=1 then livealone='Yes';
else if hh5hhres>1 then livealone='No';
if livealone='' then livealone='Missing';

if frailty_indexw5>.;
if depressive_scorew5>.;
if verbalw5+immediatew5+delayedw5>.;

if r5parkine=1 then PDw5=1;else if r5parkine=0 then PDw5=0;
if r6parkine=1 then PDw6=1;else if r6parkine=0 then PDw6=0;
if r7parkine=1 then PDw7=1;else if r7parkine=0 then PDw7=0;
if r8parkine=1 then PDw8=1;else if r8parkine=0 then PDw8=0;
if r9parkine=1 then PDw9=1;else if r9parkine=0 then PDw9=0;

if nmiss(PDw5)=0;
if PDw5=0;if r5alzdeme=0;

array arr_PD[*] PDw5-PDw9;
do i=1 to dim(arr_PD);
   if arr_PD[i]=1 then do;
      do j=i to dim(arr_PD);
	     arr_PD[j]=1;
	  end;
   end;
end;drop i j;
run;

proc sort data=baseline;by age_group ;run;
proc means data=baseline noprint;
var immediatew5;
class age_group;
output out=immediate_stats(where=(age_group ne .)) mean=immediate_mean std=immediate_std;
run;
data SHARE_immediate;
merge baseline(keep=mergeid age_group immediatew:) immediate_stats;
by age_group;
array immediate_array[*] immediatew:;
do i=1 to dim(immediate_array);
   immediate_array[i]=(immediate_array[i]-immediate_mean)/immediate_std;
end;
run;
proc means data=baseline noprint;
var delayedw5;
class age_group;
output out=delayed_stats(where=(age_group ne .)) mean=delayed_mean std=delayed_std;
run;
data SHARE_delayed;
merge baseline(keep=mergeid age_group delayedw:) delayed_stats;
by age_group;
array delayed_array[*] delayedw:;
do i=1 to dim(delayed_array);
   delayed_array[i]=(delayed_array[i]-delayed_mean)/delayed_std;
end;
run;
proc means data=baseline noprint;
var verbalw5;
class age_group;
output out=verbal_stats(where=(age_group ne .)) mean=verbal_mean std=verbal_std;
run;
data SHARE_verbal;
merge baseline(keep=mergeid age_group verbalw:) verbal_stats;
by age_group;
array verbal_array[*] verbalw:;
do i=1 to dim(verbal_array);
   verbal_array[i]=(verbal_array[i]-verbal_mean)/verbal_std;
end;
run;
proc sort data=baseline;by mergeid;run;
proc sort data=SHARE_immediate;by mergeid;run;
proc sort data=SHARE_delayed;by mergeid;run;
proc sort data=SHARE_verbal;by mergeid;run;
data SHARE_cognition;
merge baseline(drop=immediatew: delayedw: verbalw:) SHARE_immediate(keep=mergeid immediatew:) SHARE_delayed(keep=mergeid delayedw:) SHARE_verbal(keep=mergeid verbalw:);
by mergeid;
cognitionw1=(immediatew1+delayedw1+verbalw1)/3;
cognitionw2=(immediatew2+delayedw2+verbalw2)/3;
cognitionw4=(immediatew4+delayedw4+verbalw4)/3;
cognitionw5=(immediatew5+delayedw5+verbalw5)/3;
cognitionw6=(immediatew6+delayedw6+verbalw6)/3;
cognitionw7=(immediatew7+delayedw7+verbalw7)/3;
cognitionw8=(immediatew8+delayedw8+verbalw8)/3;
cognitionw9=(immediatew9+delayedw9+verbalw9)/3;
run;
proc means data=SHARE_cognition noprint;
var cognitionw5;
output out=comp_ref1 mean=comp1_mean std=comp1_std;
run;
data SHARE_cognition2;
if _n_=1 then set comp_ref1;
set SHARE_cognition;
array cognition[*] cognitionw:;
do i=1 to dim(cognition);
   cognition[i]=(cognition[i] - comp1_mean)/comp1_std;
end;

if .<cognitionw4<=-1.5 then cognition_impairedw4=2;else if -1.5<cognitionw4<=-1 then cognition_impairedw4=1;else if cognitionw4>-1 then cognition_impairedw4=0;
if .<immediatew4<=-1.5 then immediate_impairedw4=2;else if -1.5<immediatew4<=-1 then immediate_impairedw4=1;else if immediatew4>-1 then immediate_impairedw4=0;
if .<delayedw4<=-1.5 then delayed_impairedw4=2;else if -1.5<delayedw4<=-1 then delayed_impairedw4=1;else if delayedw4>-1 then delayed_impairedw4=0;
if .<verbalw4<=-1.5 then verbal_impairedw4=2;else if -1.5<verbalw4<=-1 then verbal_impairedw4=1;else if verbalw4>-1 then verbal_impairedw4=0;
if max(cognition_impairedw4,immediate_impairedw4,delayed_impairedw4,verbal_impairedw4)=2 then CIw4=2;
else if max(cognition_impairedw4,immediate_impairedw4,delayed_impairedw4,verbal_impairedw4)=1 then CIw4=1;
else if cognition_impairedw4=0 and immediate_impairedw4=0 and delayed_impairedw4=0 and verbal_impairedw4=0 then CIw4=0;

if .<cognitionw5<=-1.5 then cognition_impairedw5=2;else if -1.5<cognitionw5<=-1 then cognition_impairedw5=1;else if cognitionw5>-1 then cognition_impairedw5=0;
if .<immediatew5<=-1.5 then immediate_impairedw5=2;else if -1.5<immediatew5<=-1 then immediate_impairedw5=1;else if immediatew5>-1 then immediate_impairedw5=0;
if .<delayedw5<=-1.5 then delayed_impairedw5=2;else if -1.5<delayedw5<=-1 then delayed_impairedw5=1;else if delayedw5>-1 then delayed_impairedw5=0;
if .<verbalw5<=-1.5 then verbal_impairedw5=2;else if -1.5<verbalw5<=-1 then verbal_impairedw5=1;else if verbalw5>-1 then verbal_impairedw5=0;
if max(cognition_impairedw5,immediate_impairedw5,delayed_impairedw5,verbal_impairedw5)=2 then CIw5=2;
else if max(cognition_impairedw5,immediate_impairedw5,delayed_impairedw5,verbal_impairedw5)=1 then CIw5=1;
else if cognition_impairedw5=0 and immediate_impairedw5=0 and delayed_impairedw5=0 and verbal_impairedw5=0 then CIw5=0;

if .<cognitionw6<=-1.5 then cognition_impairedw6=2;else if -1.5<cognitionw6<=-1 then cognition_impairedw6=1;else if cognitionw6>-1 then cognition_impairedw6=0;
if .<immediatew6<=-1.5 then immediate_impairedw6=2;else if -1.5<immediatew6<=-1 then immediate_impairedw6=1;else if immediatew6>-1 then immediate_impairedw6=0;
if .<delayedw6<=-1.5 then delayed_impairedw6=2;else if -1.5<delayedw6<=-1 then delayed_impairedw6=1;else if delayedw6>-1 then delayed_impairedw6=0;
if .<verbalw6<=-1.5 then verbal_impairedw6=2;else if -1.5<verbalw6<=-1 then verbal_impairedw6=1;else if verbalw6>-1 then verbal_impairedw6=0;
if max(cognition_impairedw6,immediate_impairedw6,delayed_impairedw6,verbal_impairedw6)=2 then CIw6=2;
else if max(cognition_impairedw6,immediate_impairedw6,delayed_impairedw6,verbal_impairedw6)=1 then CIw6=1;
else if cognition_impairedw6=0 and immediate_impairedw6=0 and delayed_impairedw6=0 and verbal_impairedw6=0 then CIw6=0;

if .<cognitionw7<=-1.5 then cognition_impairedw7=2;else if -1.5<cognitionw7<=-1 then cognition_impairedw7=1;else if cognitionw7>-1 then cognition_impairedw7=0;
if .<immediatew7<=-1.5 then immediate_impairedw7=2;else if -1.5<immediatew7<=-1 then immediate_impairedw7=1;else if immediatew7>-1 then immediate_impairedw7=0;
if .<delayedw7<=-1.5 then delayed_impairedw7=2;else if -1.5<delayedw7<=-1 then delayed_impairedw7=1;else if delayedw7>-1 then delayed_impairedw7=0;
if .<verbalw7<=-1.5 then verbal_impairedw7=2;else if -1.5<verbalw7<=-1 then verbal_impairedw7=1;else if verbalw7>-1 then verbal_impairedw7=0;
if max(cognition_impairedw7,immediate_impairedw7,delayed_impairedw7,verbal_impairedw7)=2 then CIw7=2;
else if max(cognition_impairedw7,immediate_impairedw7,delayed_impairedw7,verbal_impairedw7)=1 then CIw7=1;
else if cognition_impairedw7=0 and immediate_impairedw7=0 and delayed_impairedw7=0 and verbal_impairedw7=0 then CIw7=0;

if .<cognitionw8<=-1.5 then cognition_impairedw8=2;else if -1.5<cognitionw8<=-1 then cognition_impairedw8=1;else if cognitionw8>-1 then cognition_impairedw8=0;
if .<immediatew8<=-1.5 then immediate_impairedw8=2;else if -1.5<immediatew8<=-1 then immediate_impairedw8=1;else if immediatew8>-1 then immediate_impairedw8=0;
if .<delayedw8<=-1.5 then delayed_impairedw8=2;else if -1.5<delayedw8<=-1 then delayed_impairedw8=1;else if delayedw8>-1 then delayed_impairedw8=0;
if .<verbalw8<=-1.5 then verbal_impairedw8=2;else if -1.5<verbalw8<=-1 then verbal_impairedw8=1;else if verbalw8>-1 then verbal_impairedw8=0;
if max(cognition_impairedw8,immediate_impairedw8,delayed_impairedw8,verbal_impairedw8)=2 then CIw8=2;
else if max(cognition_impairedw8,immediate_impairedw8,delayed_impairedw8,verbal_impairedw8)=1 then CIw8=1;
else if cognition_impairedw8=0 and immediate_impairedw8=0 and delayed_impairedw8=0 and verbal_impairedw8=0 then CIw8=0;

if .<cognitionw9<=-1.5 then cognition_impairedw9=2;else if -1.5<cognitionw9<=-1 then cognition_impairedw9=1;else if cognitionw9>-1 then cognition_impairedw9=0;
if .<immediatew9<=-1.5 then immediate_impairedw9=2;else if -1.5<immediatew9<=-1 then immediate_impairedw9=1;else if immediatew9>-1 then immediate_impairedw9=0;
if .<delayedw9<=-1.5 then delayed_impairedw9=2;else if -1.5<delayedw9<=-1 then delayed_impairedw9=1;else if delayedw9>-1 then delayed_impairedw9=0;
if .<verbalw9<=-1.5 then verbal_impairedw9=2;else if -1.5<verbalw9<=-1 then verbal_impairedw9=1;else if verbalw9>-1 then verbal_impairedw9=0;
if max(cognition_impairedw9,immediate_impairedw9,delayed_impairedw9,verbal_impairedw9)=2 then CIw9=2;
else if max(cognition_impairedw9,immediate_impairedw9,delayed_impairedw9,verbal_impairedw9)=1 then CIw9=1;
else if cognition_impairedw9=0 and immediate_impairedw9=0 and delayed_impairedw9=0 and verbal_impairedw9=0 then CIw9=0;

length combinedw4$32;
if frailtyw4 ne '' and depressivew4 ne . and CIw4 ne . then do;
   if frailtyw4='Frailty' and depressivew4=0 and CIw4=0 then combinedw4='Physical';
   else if frailtyw4='Frailty' and depressivew4 in (1,2) and CIw4 in (1,2) then combinedw4='Physical-Psychological-Cognitive';
   else if frailtyw4='Frailty' and (depressivew4 in (1,2) OR CIw4 in (1,2)) then combinedw4='Physical-Psychological/Cognitive';
   else if frailtyw4 in ('Non-frailty','Pre-frailty') and depressivew4 in (1,2) and CIw4 in (1,2) then combinedw4='Psychological-Cognitive';
   else if frailtyw4 in ('Non-frailty','Pre-frailty') and depressivew4=0 and CIw4 in (1,2) then combinedw4='Cognitive';
   else if frailtyw4 in ('Non-frailty','Pre-frailty') and depressivew4 in (1,2) and CIw4=0 then combinedw4='Psychological';
   else if frailtyw4 in ('Non-frailty','Pre-frailty') and depressivew4=0 and CIw4=0 then combinedw4='Healthy';
end;

length combinedw5$32;
if frailtyw5 ne '' and depressivew5 ne . and CIw5 ne . then do;
   if frailtyw5='Frailty' and depressivew5=0 and CIw5=0 then combinedw5='Physical';
   else if frailtyw5='Frailty' and depressivew5 in (1,2) and CIw5 in (1,2) then combinedw5='Physical-Psychological-Cognitive';
   else if frailtyw5='Frailty' and (depressivew5 in (1,2) OR CIw5 in (1,2)) then combinedw5='Physical-Psychological/Cognitive';
   else if frailtyw5 in ('Non-frailty','Pre-frailty') and depressivew5 in (1,2) and CIw5 in (1,2) then combinedw5='Psychological-Cognitive';
   else if frailtyw5 in ('Non-frailty','Pre-frailty') and depressivew5=0 and CIw5 in (1,2) then combinedw5='Cognitive';
   else if frailtyw5 in ('Non-frailty','Pre-frailty') and depressivew5 in (1,2) and CIw5=0 then combinedw5='Psychological';
   else if frailtyw5 in ('Non-frailty','Pre-frailty') and depressivew5=0 and CIw5=0 then combinedw5='Healthy';
end;

length combinedw6$32;
if frailtyw6 ne '' and depressivew6 ne . and CIw6 ne . then do;
   if frailtyw6='Frailty' and depressivew6=0 and CIw6=0 then combinedw6='Physical';
   else if frailtyw6='Frailty' and depressivew6 in (1,2) and CIw6 in (1,2) then combinedw6='Physical-Psychological-Cognitive';
   else if frailtyw6='Frailty' and (depressivew6 in (1,2) OR CIw6 in (1,2)) then combinedw6='Physical-Psychological/Cognitive';
   else if frailtyw6 in ('Non-frailty','Pre-frailty') and depressivew6 in (1,2) and CIw6 in (1,2) then combinedw6='Psychological-Cognitive';
   else if frailtyw6 in ('Non-frailty','Pre-frailty') and depressivew6=0 and CIw6 in (1,2) then combinedw6='Cognitive';
   else if frailtyw6 in ('Non-frailty','Pre-frailty') and depressivew6 in (1,2) and CIw6=0 then combinedw6='Psychological';
   else if frailtyw6 in ('Non-frailty','Pre-frailty') and depressivew6=0 and CIw6=0 then combinedw6='Healthy';
end;

length combinedw7$32;
if frailtyw7 ne '' and depressivew7 ne . and CIw7 ne . then do;
   if frailtyw7='Frailty' and depressivew7=0 and CIw7=0 then combinedw7='Physical';
   else if frailtyw7='Frailty' and depressivew7 in (1,2) and CIw7 in (1,2) then combinedw7='Physical-Psychological-Cognitive';
   else if frailtyw7='Frailty' and (depressivew7 in (1,2) OR CIw7 in (1,2)) then combinedw7='Physical-Psychological/Cognitive';
   else if frailtyw7 in ('Non-frailty','Pre-frailty') and depressivew7 in (1,2) and CIw7 in (1,2) then combinedw7='Psychological-Cognitive';
   else if frailtyw7 in ('Non-frailty','Pre-frailty') and depressivew7=0 and CIw7 in (1,2) then combinedw7='Cognitive';
   else if frailtyw7 in ('Non-frailty','Pre-frailty') and depressivew7 in (1,2) and CIw7=0 then combinedw7='Psychological';
   else if frailtyw7 in ('Non-frailty','Pre-frailty') and depressivew7=0 and CIw7=0 then combinedw7='Healthy';
end;

length combinedw8$32;
if frailtyw8 ne '' and depressivew8 ne . and CIw8 ne . then do;
   if frailtyw8='Frailty' and depressivew8=0 and CIw8=0 then combinedw8='Physical';
   else if frailtyw8='Frailty' and depressivew8 in (1,2) and CIw8 in (1,2) then combinedw8='Physical-Psychological-Cognitive';
   else if frailtyw8='Frailty' and (depressivew8 in (1,2) OR CIw8 in (1,2)) then combinedw8='Physical-Psychological/Cognitive';
   else if frailtyw8 in ('Non-frailty','Pre-frailty') and depressivew8 in (1,2) and CIw8 in (1,2) then combinedw8='Psychological-Cognitive';
   else if frailtyw8 in ('Non-frailty','Pre-frailty') and depressivew8=0 and CIw8 in (1,2) then combinedw8='Cognitive';
   else if frailtyw8 in ('Non-frailty','Pre-frailty') and depressivew8 in (1,2) and CIw8=0 then combinedw8='Psychological';
   else if frailtyw8 in ('Non-frailty','Pre-frailty') and depressivew8=0 and CIw8=0 then combinedw8='Healthy';
end;

length combinedw9$32;
if frailtyw9 ne '' and depressivew9 ne . and CIw9 ne . then do;
   if frailtyw9='Frailty' and depressivew9=0 and CIw9=0 then combinedw9='Physical';
   else if frailtyw9='Frailty' and depressivew9 in (1,2) and CIw9 in (1,2) then combinedw9='Physical-Psychological-Cognitive';
   else if frailtyw9='Frailty' and (depressivew9 in (1,2) OR CIw9 in (1,2)) then combinedw9='Physical-Psychological/Cognitive';
   else if frailtyw9 in ('Non-frailty','Pre-frailty') and depressivew9 in (1,2) and CIw9 in (1,2) then combinedw9='Psychological-Cognitive';
   else if frailtyw9 in ('Non-frailty','Pre-frailty') and depressivew9=0 and CIw9 in (1,2) then combinedw9='Cognitive';
   else if frailtyw9 in ('Non-frailty','Pre-frailty') and depressivew9 in (1,2) and CIw9=0 then combinedw9='Psychological';
   else if frailtyw9 in ('Non-frailty','Pre-frailty') and depressivew9=0 and CIw9=0 then combinedw9='Healthy';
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
table combinedw5;
run;



*Baseline;
data SHARE_baseline;
set origin;

timew5=0;
if r6iwy>. then do;format interviewdatew6 date9.;interviewdatew6=mdy(r6iwm,15,r6iwy);timew6=YRDIF(interviewdatew5,interviewdatew6,'ACTUAL');end;else timew6=2;
if r7iwy>. then do;format interviewdatew7 date9.;interviewdatew7=mdy(r7iwm,15,r7iwy);timew7=YRDIF(interviewdatew5,interviewdatew7,'ACTUAL');end;else timew7=4;
if r8iwy>. then do;format interviewdatew8 date9.;interviewdatew8=mdy(r8iwm,15,r8iwy);timew8=YRDIF(interviewdatew5,interviewdatew8,'ACTUAL');end;else timew8=7;
if r9iwy>. then do;format interviewdatew9 date9.;interviewdatew9=mdy(r9iwm,15,r9iwy);timew9=YRDIF(interviewdatew5,interviewdatew9,'ACTUAL');end;else timew9=9;

if max(of PDw6-PDw9)=1 then new_PD=1;else new_PD=0;
if new_PD=1 then do;
   if PDw6=1 then time_PD=timew6;
   else if PDw7=1 then time_PD=timew7;
   else if PDw8=1 then time_PD=timew8;
   else if PDw9=1 then time_PD=timew9;
end;
else if new_PD=0 then do;
   if inw9=1 then time_PD=timew9;
   else if inw8=1 then time_PD=(timew8+timew9)/2;
   else if inw7=1 then time_PD=(timew7+timew8)/2;
   else if inw6=1 then time_PD=(timew6+timew7)/2;
   else time_PD=timew6/2;
end;
run;
proc freq data=baseline;
table sex;
run;

%macro Cox(data=,explist=,ref=,by=,outcomelist=);
%do i=1 %to %sysfunc(countw(&explist));
%do j=1 %to %sysfunc(countw(&outcomelist));
   %let exp=%scan(&explist, &i);
   %let outcome=%scan(&outcomelist, &j);
   %if "&by" ne "" %then %do;
      proc sort data=&data;
      by &by;
      run;
      proc phreg data=&data;
      by &by;
   %end;
   %else %do;
      proc phreg data=&data;
   %end;
      %if "&ref" ne "" %then %do;
         class &exp(ref="&ref") &class/param=ref;
      %end;
      %else %do;
         class &class/param=ref;
      %end;
   model time_&outcome*new_&outcome(0)=&exp &covariate/rl eventcode=1;
   ods output ParameterEstimates=myresults;
   run;

   %if "&by" ne "" %then %do;
      proc phreg data=&data;
         %if "&ref" ne "" %then %do;
            class &exp(ref="&ref") &by &class/param=ref;
         %end;
         %else %do;
            class &by &class/param=ref;
         %end;
      model time_&outcome*new_&outcome(0)=&exp|&by &covariate/rl eventcode=1;
	  ods output ModelANOVA=myresults_p;
      run;

      data p;
      set myresults_p;
      length param$20;
      param=lowcase(Effect);
      if index(param,"*")>0;
      keep param ProbChiSq;
      run;
      proc append base=p2 data=p;
      run;
   %end;

   data new_myresults;
   set myresults;
   length param$20;
   param=Parameter;
   length=length("&exp");
   if length>=20 then length=20;
   if substr(lowcase(param),1,length)=substr(lowcase("&exp"),1,length);
   HR=cat(put(round(HazardRatio,0.01),8.2), ' (', cats(put(round(HRLowerCL,0.01), 8.2), '-', put(round(HRUpperCL,0.01), 8.2),')'));
   keep param ClassVal0 Estimate StdErr HR ProbChiSq;
   run;

   proc append base=new_myresults2 data=new_myresults;
   run;
%end;%end;

%if "&by" ne "" %then %do;
   proc print data=p2;
   var param ProbChiSq;
   run;
   proc delete data=p2;
   run;
%end;

proc print data=new_myresults2;
var param ClassVal0 Estimate StdErr HR ProbChiSq;
run;
proc delete data=new_myresults2;
run
%mend;
%let class=age_group sex residence education tertile_asset marital smoke drink;
%let covariate=age_group sex residence education tertile_asset marital smoke drink;
%Cox(data=SHARE_baseline,explist=frailtyw5,ref=Non-frailty,outcomelist=PD);
%Cox(data=SHARE_baseline,explist=depressivew5,ref=0,outcomelist=PD);
%Cox(data=SHARE_baseline,explist=CIw5,ref=0,outcomelist=PD);
%Cox(data=SHARE_baseline,explist=combinedw5,ref=Healthy,outcomelist=PD);
%Cox(data=SHARE_baseline,explist=combinedw5,ref=Physical,outcomelist=PD);

%Cox(data=SHARE_baseline,explist=frailtyw5,ref=Non-frailty,outcomelist=PD,by=sex);
%Cox(data=SHARE_baseline,explist=depressivew5,ref=0,outcomelist=PD,by=sex);
%Cox(data=SHARE_baseline,explist=CIw5,ref=0,outcomelist=PD,by=sex);
%Cox(data=SHARE_baseline,explist=combinedw5,ref=Healthy,outcomelist=PD,by=sex);
%Cox(data=SHARE_baseline,explist=combinedw5,ref=Physical,outcomelist=PD,by=sex);

%Cox(data=SHARE_baseline,explist=frailtyw5_sen,ref=Non-frailty,outcomelist=PD);


*Change;
data SHARE_change;
set SHARE_baseline;

if frailtyw4='Frailty' then combinedw4_1=1;else if frailtyw4 ne '' then combinedw4_1=0;
if depressivew4>=1 then combinedw4_2=1;else if depressivew4=0 then combinedw4_2=0;
if CIw4>=1 then combinedw4_3=1;else if CIw4=0 then combinedw4_3=0;
combinedw4_sum=combinedw4_1+combinedw4_2+combinedw4_3;if combinedw4_sum>=2 then combinedw4_sum=2;

if frailtyw5='Frailty' then combinedw5_1=1;else if frailtyw5 ne '' then combinedw5_1=0;
if depressivew5>=1 then combinedw5_2=1;else if depressivew5=0 then combinedw5_2=0;
if CIw5>=1 then combinedw5_3=1;else if CIw5=0 then combinedw5_3=0;
combinedw5_sum=combinedw5_1+combinedw5_2+combinedw5_3;if combinedw5_sum>=2 then combinedw5_sum=2;

length change_combined$50;
if combinedw4_sum=0 and combinedw5_sum=0 then change_combined='Persistent Healthy';
else if combinedw4_sum=0 and combinedw5_sum=1 then change_combined='Healthy to Single';
else if combinedw4_sum=0 and combinedw5_sum=2 then change_combined='Healthy to Combined';
else if combinedw4_sum=1 and combinedw5_sum=0 then change_combined='Single to Healthy';
else if combinedw4_sum=1 and combinedw5_sum=1 then change_combined='Persistent Single';
else if combinedw4_sum=1 and combinedw5_sum=2 then change_combined='Single to Combined';
else if combinedw4_sum=2 and combinedw5_sum=0 then change_combined='Combined to Healthy';
else if combinedw4_sum=2 and combinedw5_sum=1 then change_combined='Combined to Single';
else if combinedw4_sum=2 and combinedw5_sum=2 then change_combined='Persistent Combined';

if not missing(change_combined);

length change_frailty$50;
if frailtyw4='Non-frailty' and frailtyw5='Non-frailty' then change_frailty='Persistent Non-frailty';
else if frailtyw4='Non-frailty' and frailtyw5='Pre-frailty' then change_frailty='Non-frailty to Pre-frailty';
else if frailtyw4='Non-frailty' and frailtyw5='Frailty' then change_frailty='Non-frailty to Frailty';
else if frailtyw4='Pre-frailty' and frailtyw5='Non-frailty' then change_frailty='Pre-frailty to Non-frailty';
else if frailtyw4='Pre-frailty' and frailtyw5='Pre-frailty' then change_frailty='Persistent Pre-frailty';
else if frailtyw4='Pre-frailty' and frailtyw5='Frailty' then change_frailty='Pre-frailty to Frailty';
else if frailtyw4='Frailty' and frailtyw5='Non-frailty' then change_frailty='Frailty to Non-frailty';
else if frailtyw4='Frailty' and frailtyw5='Pre-frailty' then change_frailty='Frailty to Pre-frailty';
else if frailtyw4='Frailty' and frailtyw5='Frailty' then change_frailty='Persistent Frailty';
change_frailty_score=frailty_indexw5-frailty_indexw4;

length change_depressive$50;
if depressivew4=0 and depressivew5=0 then change_depressive='Persistent No';
else if depressivew4=0 and depressivew5=1 then change_depressive='No to Mild';
else if depressivew4=0 and depressivew5=2 then change_depressive='No to Severe';
else if depressivew4=1 and depressivew5=0 then change_depressive='Mild to No';
else if depressivew4=1 and depressivew5=1 then change_depressive='Persistent Mild';
else if depressivew4=1 and depressivew5=2 then change_depressive='Mild to Severe';
else if depressivew4=2 and depressivew5=0 then change_depressive='Severe to No';
else if depressivew4=2 and depressivew5=1 then change_depressive='Severe to Mild';
else if depressivew4=2 and depressivew5=2 then change_depressive='Persistent Severe';
change_depressive_score=depressive_scorew5-depressive_scorew4;

length change_CI$50;
if CIw4=0 and CIw5=0 then change_CI='Persistent No';
else if CIw4=0 and CIw5=1 then change_CI='No to Mild';
else if CIw4=0 and CIw5=2 then change_CI='No to Severe';
else if CIw4=1 and CIw5=0 then change_CI='Mild to No';
else if CIw4=1 and CIw5=1 then change_CI='Persistent Mild';
else if CIw4=1 and CIw5=2 then change_CI='Mild to Severe';
else if CIw4=2 and CIw5=0 then change_CI='Severe to No';
else if CIw4=2 and CIw5=1 then change_CI='Severe to Mild';
else if CIw4=2 and CIw5=2 then change_CI='Persistent Severe';
change_cognition_score=cognitionw5-cognitionw4;
run;
proc freq data=SHARE_change;
table change_combined change_frailty change_depressive change_CI;
run;

%macro Cox(data=,explist=,ref=,by=,outcomelist=);
%do i=1 %to %sysfunc(countw(&explist));
%do j=1 %to %sysfunc(countw(&outcomelist));
   %let exp=%scan(&explist, &i);
   %let outcome=%scan(&outcomelist, &j);
   %if "&by" ne "" %then %do;
      proc sort data=&data;
      by &by;
      run;
      proc phreg data=&data;
      by &by;
   %end;
   %else %do;
      proc phreg data=&data;
   %end;
      %if "&ref" ne "" %then %do;
         class &exp(ref="&ref") &class/param=ref;
      %end;
      %else %do;
         class &class/param=ref;
      %end;
   model time_&outcome*new_&outcome(0)=&exp &covariate/rl eventcode=1;
   ods output ParameterEstimates=myresults;
   run;

   %if "&by" ne "" %then %do;
      proc phreg data=&data;
         %if "&ref" ne "" %then %do;
            class &exp(ref="&ref") &by &class/param=ref;
         %end;
         %else %do;
            class &by &class/param=ref;
         %end;
      model time_&outcome*new_&outcome(0)=&exp|&by &covariate/rl eventcode=1;
	  ods output ModelANOVA=myresults_p;
      run;

      data p;
      set myresults_p;
      length param$20;
      param=lowcase(Effect);
      if index(param,"*")>0;
      keep param ProbChiSq;
      run;
      proc append base=p2 data=p;
      run;
   %end;

   data new_myresults;
   set myresults;
   length param$20;
   param=Parameter;
   length=length("&exp");
   if length>=20 then length=20;
   if substr(lowcase(param),1,length)=substr(lowcase("&exp"),1,length);
   HR=cat(put(round(HazardRatio,0.01),8.2), ' (', cats(put(round(HRLowerCL,0.01), 8.2), '-', put(round(HRUpperCL,0.01), 8.2),')'));
   keep param ClassVal0 Estimate StdErr HR ProbChiSq;
   run;

   proc append base=new_myresults2 data=new_myresults;
   run;
%end;%end;

%if "&by" ne "" %then %do;
   proc print data=p2;
   var param ProbChiSq;
   run;
   proc delete data=p2;
   run;
%end;

proc print data=new_myresults2;
var param ClassVal0 Estimate StdErr HR ProbChiSq;
run;
proc delete data=new_myresults2;
run
%mend;
%let class=age_group sex residence education tertile_asset marital smoke drink socialactivity livealone;
%let covariate=age_group sex residence education tertile_asset marital smoke drink;
%Cox(data=SHARE_change,explist=change_combined,ref=Persistent Healthy,outcomelist=PD);
%Cox(data=SHARE_change,explist=change_combined,ref=Persistent Single,outcomelist=PD);
%Cox(data=SHARE_change,explist=change_combined,ref=Persistent Combined,outcomelist=PD);

%Cox(data=SHARE_change,explist=change_frailty,ref=Persistent Non-frailty,outcomelist=PD);
%Cox(data=SHARE_change,explist=change_frailty,ref=Persistent Pre-frailty,outcomelist=PD);
%Cox(data=SHARE_change,explist=change_frailty,ref=Persistent Frailty,outcomelist=PD);

%Cox(data=SHARE_change,explist=change_depressive,ref=Persistent No,outcomelist=PD);
%Cox(data=SHARE_change,explist=change_depressive,ref=Persistent Mild,outcomelist=PD);
%Cox(data=SHARE_change,explist=change_depressive,ref=Persistent Severe,outcomelist=PD);

%Cox(data=SHARE_change,explist=change_CI,ref=Persistent No,outcomelist=PD);
%Cox(data=SHARE_change,explist=change_CI,ref=Persistent Mild,outcomelist=PD);
%Cox(data=SHARE_change,explist=change_CI,ref=Persistent Severe,outcomelist=PD);

