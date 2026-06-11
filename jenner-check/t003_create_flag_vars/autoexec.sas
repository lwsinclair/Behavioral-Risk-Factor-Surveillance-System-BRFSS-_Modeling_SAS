options obs=100;

/* ------------------------------------------------------------------
   108_Create_Flag_Vars.sas reads r.brfss_i, the grouped BRFSS 2014
   table from step 107 (external SAS OnDemand libname over the CDC
   LLCP2014 file). This autoexec stands in a small mock brfss_i with
   the grouping variables 107 produced (MARGRP, EDGROUP, GENHLTH2,
   INCOME3, RACEGRP, EXERANY3, HLTHPLN2, BMICAT, smkgrp, DIABETE4),
   so the dummy / flag-variable creation runs unchanged.
   ------------------------------------------------------------------ */
data brfss_i;
  input VETERAN3 ASTHMA3 DIABETE3 DIABETE4 _AGE_G SEX _HISPANC SMKGRP
        MARGRP EDGROUP GENHLTH2 INCOME3 RACEGRP EXERANY3 HLTHPLN2 BMICAT;
  datalines;
1 1 1 1 5 1 1 1 1 1 2 6 1 1 1 3
1 2 3 2 4 2 2 2 2 4 3 8 2 1 1 2
1 1 2 1 6 1 1 1 1 3 1 7 1 2 1 4
1 2 4 2 3 1 1 2 2 4 4 5 3 1 2 1
1 1 1 1 5 2 1 2 3 4 2 8 1 1 1 3
1 2 3 2 6 2 2 2 2 2 5 2 4 2 1 2
1 1 2 1 4 1 1 1 1 4 1 6 1 1 1 4
1 2 1 1 3 1 1 2 1 4 3 1 2 1 2 1
1 1 4 2 5 1 1 1 1 3 3 8 1 1 1 3
1 2 2 1 6 2 2 2 3 4 4 4 5 2 1 2
1 1 3 2 4 2 1 1 1 4 1 6 1 1 1 4
1 2 1 1 5 1 1 2 2 4 2 8 1 1 1 1
1 1 2 1 6 1 1 1 1 3 5 2 6 2 2 3
1 2 4 2 3 2 2 2 2 4 4 7 2 1 1 2
1 1 1 1 4 1 1 1 1 4 2 8 1 1 1 4
;
run;
