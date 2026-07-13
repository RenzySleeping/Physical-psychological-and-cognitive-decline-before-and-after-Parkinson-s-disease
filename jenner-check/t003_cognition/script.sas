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

proc print data=cognition;
var mergeid verbalw4 verbalw6 verbalw7;
run;
