/*One-way ANOVA tests of sleep time across grouping factors*/

ods graphics on;

proc anova data=analytic plots(maxpoints=none);
	class _AGE_G;
	model SLEPTIM1 = _AGE_G;
run;

proc anova data=analytic plots(maxpoints=none);
	class RACEGRP;
	model SLEPTIM1 = RACEGRP;
run;

proc anova data=analytic plots(maxpoints=none);
	class MARGRP;
	model SLEPTIM1 = MARGRP;
run;

proc anova data=analytic plots(maxpoints=none);
	class BMICAT;
	model SLEPTIM1 = BMICAT;
run;

proc anova data=analytic plots(maxpoints=none);
	class GENHLTH2;
	model SLEPTIM1 = GENHLTH2;
run;

ods graphics off;
quit;
