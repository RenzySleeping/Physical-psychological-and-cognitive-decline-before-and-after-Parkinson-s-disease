/* cap input rows for the captured run */
options obs=100;

/* mock stand-in for the `baseline` dataset at the point the immediate-recall
   z-score step runs: supplies the immediatew4..w9 recall columns it standardizes.
   Wave 5 is the reference wave whose mean/sd drive the standardization. */
data baseline;
   input mergeid $ immediatew4 immediatew5 immediatew6 immediatew7 immediatew8 immediatew9;
   datalines;
DE-001 6 7 5 6 4 5
DE-002 5 6 6 5 . 4
DE-003 8 7 6 5 4 3
DE-004 . 5 6 7 8 9
DE-005 4 4 4 4 4 4
DE-006 7 8 7 6 5 6
DE-007 3 3 3 3 3 3
DE-008 9 9 8 7 6 5
;
run;
