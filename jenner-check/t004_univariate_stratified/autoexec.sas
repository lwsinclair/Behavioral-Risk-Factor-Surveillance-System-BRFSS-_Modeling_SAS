options obs=100;

/* ------------------------------------------------------------------
   302_Continuous_Descriptive_Analysis.sas reads r.analytic, the final
   modeling dataset assembled by steps 101-109 from the CDC LLCP2014
   public-use file over an external SAS OnDemand libname. To make the
   descriptive step runnable on its own, this autoexec re-runs the
   project's OWN recode chain (the 104-108 logic) forward from a small
   mock BRFSS 2014 extract to produce an analytic dataset with the same
   derived variables. The PROC SORT / PROC UNIVARIATE logic that
   follows is unchanged.
   ------------------------------------------------------------------ */
data brfss_b;
  input VETERAN3 ASTHMA3 DIABETE3 SLEPTIM1 _AGE_G SMOKE100 SMOKDAY2
        SEX _HISPANC _MRACE1 MARITAL GENHLTH HLTHPLN1 EDUCA INCOME2
        _BMI5CAT EXERANY2 _AGE80;
  datalines;
1 1 1 7 5 1 1 1 1 1 1 2 1 4 6 3 1 62
1 2 3 6 4 2 3 2 2 2 2 3 1 6 8 2 1 51
1 1 2 8 6 1 2 1 1 1 3 1 1 5 7 4 2 71
1 2 4 5 3 2 3 1 1 3 4 4 2 4 5 1 1 44
1 1 1 6 5 1 1 2 1 1 5 2 1 6 8 3 1 60
1 2 3 9 6 2 3 2 2 4 2 5 1 3 2 2 2 73
1 1 2 7 4 1 2 1 1 1 1 2 1 4 6 4 1 49
1 2 1 6 3 2 3 1 1 2 6 3 2 5 7 1 1 41
1 1 4 8 5 1 1 1 1 1 1 3 1 6 8 3 1 63
1 2 2 5 6 2 3 2 2 5 3 4 1 4 4 2 2 70
1 1 3 7 4 1 2 2 1 1 2 1 1 5 6 4 1 47
1 2 1 6 5 2 3 1 1 1 4 2 1 4 8 1 1 58
1 1 2 8 6 1 1 1 1 6 5 5 2 3 2 3 2 75
1 2 4 9 3 2 3 2 2 4 2 4 1 6 7 2 1 39
1 1 1 7 4 1 2 1 1 1 1 2 1 5 8 4 1 45
1 2 3 5 5 2 3 1 1 2 3 3 1 4 5 1 1 57
1 1 2 6 6 1 1 2 1 1 6 1 1 6 8 3 2 68
1 2 1 8 3 2 3 1 1 3 1 4 2 4 6 2 1 43
1 1 4 7 5 1 2 1 1 1 2 2 1 5 7 4 1 59
1 2 2 6 4 2 3 2 2 5 4 5 1 3 4 1 2 52
1 1 3 9 6 1 1 1 1 1 1 3 1 6 8 3 1 67
1 2 1 7 3 2 3 1 1 1 5 2 1 4 8 2 1 40
1 1 2 5 5 1 2 2 1 6 2 1 1 5 6 4 1 56
1 2 4 8 4 2 3 1 1 4 3 4 2 4 5 1 2 50
1 1 1 6 6 1 1 1 1 1 6 2 1 6 7 3 1 66
;
run;

/* 104 categorical exclusions */
data brfss_e; set brfss_b;
  if veteran3 = 1;
  if diabete3 in (1,2,3,4);
  if asthma3 in (1,2);
run;
/* 105 continuous exclusion */
data brfss_f; set brfss_e; if SLEPTIM1 < 77; run;
/* 106 recode diabetes */
data brfss_g; set brfss_f;
  DIABETE4 = 9;
  if diabete3 in (1,2) then DIABETE4 = 1;
  if diabete3 in (3,4) then DIABETE4 = 2;
run;
/* 107 smoke + grouping vars */
data brfss_h; set brfss_g;
  neversmk = 0; if smoke100 = 2 then neversmk = 1;
  smkgrp = 9;
  if smokday2 in (1,2) then smkgrp = 1;
  if (smokday2 = 3 | neversmk = 1) then smkgrp = 2;
run;
data brfss_i; set brfss_h;
  MARGRP = 9;
  if (MARITAL = 1 | MARITAL = 6) then MARGRP = 1;
  if MARITAL in (2,3,4) then MARGRP = 2;
  if MARITAL = 5 then MARGRP = 3;
  EDGROUP = 9;
  if EDUCA in (1,2,3) then EDGROUP = 1;
  if EDUCA = 4 then EDGROUP = 2;
  if EDUCA = 5 then EDGROUP = 3;
  if EDUCA = 6 then EDGROUP = 4;
  GENHLTH2 = GENHLTH;
  if GENHLTH2 not in (1,2,3,4,5) then GENHLTH2 = 9;
  INCOME3 = INCOME2;
  if INCOME3 not in (1,2,3,4,5,6,7,8) then INCOME3 = 9;
  RACEGRP = _MRACE1;
  if _MRACE1 = 7 then RACEGRP = 6;
  if _MRACE1 not in (1,2,3,4,5,6,7) then RACEGRP = 9;
  EXERANY3 = EXERANY2;
  if EXERANY2 not in (1,2) then EXERANY3 = 9;
  HLTHPLN2 = HLTHPLN1;
  if HLTHPLN1 not in (1,2) then HLTHPLN2 = 9;
  BMICAT = _BMI5CAT;
  if BMICAT not in (1,2,3,4) then BMICAT = 9;
run;
/* 108 flag variables */
data brfss_j; set brfss_i;
  AGE2 = 0; if _AGE_G = 2 then AGE2 = 1;
  AGE3 = 0; if _AGE_G = 3 then AGE3 = 1;
  AGE4 = 0; if _AGE_G = 4 then AGE4 = 1;
  AGE5 = 0; if _AGE_G = 5 then AGE5 = 1;
  AGE6 = 0; if _AGE_G = 6 then AGE6 = 1;
run;
data brfss_k; set brfss_j;
  INC1 = 0; if INCOME3 = 1 then INC1 = 1;
  INC2 = 0; if INCOME3 = 2 then INC2 = 1;
  INC3 = 0; if INCOME3 = 3 then INC3 = 1;
  INC4 = 0; if INCOME3 = 4 then INC4 = 1;
  INC5 = 0; if INCOME3 = 5 then INC5 = 1;
  INC6 = 0; if INCOME3 = 6 then INC6 = 1;
  INC7 = 0; if INCOME3 = 7 then INC7 = 1;
run;
data brfss_l; set brfss_k;
  BLACK = 0; if RACEGRP = 2 then BLACK = 1;
  ASIAN = 0; if RACEGRP = 4 then ASIAN = 1;
  OTHRRACE = 0; if RACEGRP in (3,5,6,7) then OTHRRACE = 1;
run;
data brfss_m; set brfss_l;
  NEVERMAR = 0; if MARGRP = 3 then NEVERMAR = 1;
  FORMERMAR = 0; if MARGRP = 2 then FORMERMAR = 1;
run;
data brfss_n; set brfss_m;
  LOWED = 0; if edgroup in (1,2) then LOWED = 1;
  SOMECOLL = 0; if edgroup = 3 then somecoll = 1;
run;
data brfss_o; set brfss_n;
  UNDWT = 0; if bmicat = 1 then undwt = 1;
  OVWT = 0; if bmicat = 3 then ovwt = 1;
  obese = 0; if bmicat = 4 then obese = 1;
run;
data brfss_p; set brfss_o;
  FAIRHLTH = 0; if genhlth2 = 4 then fairhlth = 1;
  POORHLTH = 0; if genhlth2 = 5 then poorhlth = 1;
run;
data brfss_q; set brfss_p;
  ASTHMAFLAG = 0; if asthma3 = 1 then asthmaflag = 1;
  DIABFLAG = 0; if diabete4 = 1 then diabflag = 1;
  MALE = 0; if SEX = 1 then male = 1;
  HISPANIC = 0; if _HISPANC = 1 then HISPANIC = 1;
  SMOKER = 0; if SMKGRP = 1 then SMOKER = 1;
  NOEXER = 0; if EXERANY3 = 1 then NOEXER = 1;
  NOPLAN = 0; if HLTHPLN2 = 2 then NOPLAN = 1;
run;
/* 109 final analytic */
data analytic; set brfss_q; run;
