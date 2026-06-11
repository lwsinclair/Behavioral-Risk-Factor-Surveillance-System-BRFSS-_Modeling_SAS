options obs=100;

/* ------------------------------------------------------------------
   107_Create_Binary_Smoke_Var.sas reads r.brfss_g, the recoded BRFSS
   2014 table from earlier in the pipeline (external SAS OnDemand
   libname over the CDC LLCP2014 file). This autoexec stands in a
   small mock brfss_g with the same columns and BRFSS codebook
   codings, including the DIABETE4 recode from the prior step, so the
   grouping / smoker-variable logic runs unchanged.
   ------------------------------------------------------------------ */
data brfss_g;
  input VETERAN3 ASTHMA3 DIABETE3 SLEPTIM1 _AGE_G SMOKE100 SMOKDAY2
        SEX _HISPANC _MRACE1 MARITAL GENHLTH HLTHPLN1 EDUCA INCOME2
        _BMI5CAT EXERANY2 DIABETE4;
  datalines;
1 1 1 7 5 1 1 1 1 1 1 2 1 4 6 3 1 1
1 2 3 6 4 2 3 2 2 2 2 3 1 6 8 2 1 2
1 1 2 8 6 1 2 1 1 1 3 1 1 5 7 4 2 1
1 2 4 5 3 2 3 1 1 3 4 4 2 4 5 1 1 2
1 1 1 6 5 1 1 2 1 1 5 2 1 6 8 3 1 1
1 2 3 9 6 2 3 2 2 4 2 5 1 3 2 2 2 2
1 1 2 7 4 1 2 1 1 1 1 2 1 4 6 4 1 1
1 2 1 6 3 2 3 1 1 2 6 3 2 5 7 1 1 1
1 1 4 8 5 1 1 1 1 1 1 3 1 6 8 3 1 2
1 2 2 5 6 2 3 2 2 5 3 4 1 4 4 2 2 1
1 1 3 7 4 1 2 2 1 1 2 1 1 5 6 4 1 2
1 2 1 6 5 2 3 1 1 1 4 2 1 4 8 1 1 1
1 1 2 8 6 1 1 1 1 6 5 5 2 3 2 3 2 1
1 2 4 9 3 2 3 2 2 4 2 4 1 6 7 2 1 2
1 1 1 7 4 1 2 1 1 1 1 2 1 5 8 4 1 1
;
run;
