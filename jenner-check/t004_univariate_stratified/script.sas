/*SLEPTIM1 moments for entire sample*/

proc univariate data = analytic;
	var SLEPTIM1;
run;
/*sort, then stratify by diabetes status*/

proc sort data = analytic;
	by DIABETE4;
proc univariate data = analytic;
	var SLEPTIM1;
	by DIABETE4;
run;

/*analyze other stratifications*/

proc sort data = analytic;
	by _AGE_G;
proc univariate data = analytic;
	var SLEPTIM1;
	by _AGE_G;
run;

proc sort data = analytic;
	by SEX;
proc univariate data = analytic;
	var SLEPTIM1;
	by SEX;
run;

proc sort data = analytic;
	by ASTHMA3;
proc univariate data = analytic;
	var SLEPTIM1;
	by ASTHMA3;
run;

proc sort data = analytic;
	by BMICAT;
proc univariate data = analytic;
	var SLEPTIM1;
	by BMICAT;
run;
