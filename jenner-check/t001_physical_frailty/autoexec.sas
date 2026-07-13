/* cap input rows for the captured run */
options obs=100;

/* mock stand-in for raw_physical_frailty (normally proc import from a SHARE .sav):
   supplies only the frailty_indexw4..w9 columns this DATA step reads */
data raw_physical_frailty;
   input mergeid $ frailty_indexw4 frailty_indexw5 frailty_indexw6
                   frailty_indexw7 frailty_indexw8 frailty_indexw9;
   datalines;
DE-001 0.05 0.08 0.15 0.22 0.30 0.35
DE-002 0.12 0.18 0.20 0.25 .    .
DE-003 0.30 0.28 0.24 0.19 0.14 0.09
DE-004 .    0.05 0.06 0.11 0.16 0.21
DE-005 0.21 0.22 0.23 .    0.40 0.45
DE-006 0.09 0.10 0.11 0.12 0.13 0.14
DE-007 0.45 0.40 0.35 0.30 0.25 0.20
DE-008 0.02 0.04 0.06 0.08 0.10 0.12
;
run;
