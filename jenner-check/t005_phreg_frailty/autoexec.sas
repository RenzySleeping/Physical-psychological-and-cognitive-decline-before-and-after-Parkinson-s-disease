/* cap input rows for the captured run */
options obs=100;

/* mock stand-in for SHARE_baseline at the point the Cox models run:
   supplies the survival outcome (time_PD, new_PD), the frailtyw5 exposure,
   age and the &class covariates the phreg model statement references.
   Values are synthetic but shaped like the real analysis dataset. */
data SHARE_baseline;
   length frailtyw5 $20 residence education marital smoke drink $32;
   input time_PD new_PD frailtyw5 $ age sex residence $ education $
         tertile_asset marital $ smoke $ drink $;
   datalines;
6.2 1 Frailty 71 1 Rural Tertiary 2 Married Ever Weekly
9.1 0 Non-frailty 63 0 Urban Secondary 1 Married Never Monthly
3.4 1 Frailty 78 1 Rural Primary 0 Widowed Now Daily
7.8 0 Pre-frailty 66 0 Urban Tertiary 2 Married Never None
5.5 1 Pre-frailty 74 1 Rural Secondary 1 Widowed Ever Weekly
8.9 0 Non-frailty 59 0 Urban Tertiary 2 Married Never Monthly
4.1 1 Frailty 81 1 Rural Primary 0 Widowed Now Daily
9.3 0 Non-frailty 62 0 Urban Secondary 1 Married Never None
6.7 1 Pre-frailty 69 1 Rural Secondary 1 Married Ever Weekly
8.2 0 Non-frailty 58 0 Urban Tertiary 2 Married Never Monthly
3.9 1 Frailty 79 1 Rural Primary 0 Widowed Now Daily
7.1 0 Pre-frailty 67 0 Urban Secondary 1 Married Never None
5.8 1 Frailty 76 1 Rural Secondary 0 Widowed Ever Weekly
9.0 0 Non-frailty 60 0 Urban Tertiary 2 Married Never Monthly
4.6 1 Pre-frailty 73 1 Rural Primary 1 Widowed Now Daily
8.5 0 Non-frailty 61 0 Urban Tertiary 2 Married Never None
;
run;
