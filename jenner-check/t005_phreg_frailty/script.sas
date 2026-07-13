%let class=sex residence education tertile_asset marital smoke drink;
proc phreg data=SHARE_baseline;
class frailtyw5(ref='Non-frailty') &class/param=ref;
model time_PD*new_PD(0)=frailtyw5 age &class/rl ties=efron;
run;
