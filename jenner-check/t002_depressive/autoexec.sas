/* cap input rows for the captured run */
options obs=100;

/* mock stand-in for harmonized (normally proc import from a SHARE .sav):
   supplies only the rNeurod EURO-D depression-score columns this DATA step reads */
data harmonized;
   input mergeid $ r4eurod r5eurod r6eurod r7eurod r8eurod r9eurod;
   datalines;
DE-001 0 1 4 6 8 3
DE-002 5 6 7 2 .  0
DE-003 6 5 4 3 2  1
DE-004 . 0 1 4 5  6
DE-005 2 3 4 5 6  7
DE-006 4 4 4 4 4  4
DE-007 8 7 6 5 4  3
DE-008 0 0 0 0 0  0
;
run;
