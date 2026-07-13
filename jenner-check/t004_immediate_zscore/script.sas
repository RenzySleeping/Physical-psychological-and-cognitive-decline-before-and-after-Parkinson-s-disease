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

proc means data=immediate_z;
var immediatew4 immediatew5 immediatew6 immediatew7 immediatew8 immediatew9;
run;
