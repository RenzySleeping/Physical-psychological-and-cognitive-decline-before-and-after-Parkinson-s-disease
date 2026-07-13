/* cap input rows for the captured run */
options obs=100;

/* mock stand-in for harmonized (normally proc import from a SHARE .sav):
   supplies the verbal-fluency / immediate- / delayed-recall columns this step reads.
   One verbal score is deliberately >40 to exercise the cap at 40. */
data harmonized;
   input mergeid $ r4verbf r5verbf r6verbf r7verbf r8verbf r9verbf
                   r4imrc r5imrc r6imrc r7imrc r8imrc r9imrc
                   r4dlrc r5dlrc r6dlrc r7dlrc r8dlrc r9dlrc;
   datalines;
DE-001 22 25 44 30 28 26  6 7 5 6 4 5  4 5 3 4 2 3
DE-002 18 20 21 19 .  17  5 6 6 5 . 4  3 4 4 3 . 2
DE-003 30 28 24 19 14 10  8 7 6 5 4 3  6 5 4 3 2 1
DE-004 . 15 16 41 20 21  . 5 6 7 8 9  . 3 4 5 6 7
;
run;
