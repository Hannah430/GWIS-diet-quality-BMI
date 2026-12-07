/**********************************************************************
*   PRODUCT:   SAS
*   VERSION:   SAS 9.4
*   CREATOR:   HH
*   DATE:      11JUL24
*   GOAL:      To get summary statistics and graphical illutration 
*			   of AHEI-2010
***********************************************************************/


/* ------------------------------------------------------------------
   PATHS: set these two before running. No data are included in this
   repository; &root. is the folder holding your UK Biobank-derived files.
   ------------------------------------------------------------------ */
%let root    = /path/to/UKB_project;          /* data folder           */
%let codedir = /path/to/GWIS-diet-quality-BMI; /* this repository       */

************************************************
* 1. import prepossed Foodgroup_UKB_full dataset 
************************************************;
Libname DB "&root.";

Data UKB; set DB.ukb_ahei_score;
run;
*210849 observations and 179 variables;

data AHEI (rename=("31-0.0"n=sex 
				   "22001-0.0"n=genetic_sex)); 
set UKB (keep=eid 
			  "31-0.0"n
			  "22001-0.0"n
			  adj_nb_recall
			  avg_AHEI:
			  HEIX:
			  AHEI2010_TOTAL_SCORE);
run;

*************************************************
* 2. output some summary statistics and distribution
*************************************************;
* summary stat and distribution of AHEI;
TITLE "summary statistic and distribution of AHEI2010";
Proc univariate data=AHEI;
var AHEI2010_TOTAL_SCORE;
histogram /normal;
run;

proc sort data=AHEI; by sex; run;
TITLE "summary statistics of AHEI2010 by sex: 0 = female; 1 = male";
Proc univariate data=AHEI;
var AHEI2010_TOTAL_SCORE;
by sex;
run;

title "AHEI2010 distribution by sex: 0 = female; 1 = male";
proc sgplot data=AHEI;
  histogram AHEI2010_TOTAL_SCORE / group=sex transparency=0.5;       /* SAS 9.4m2 */
  density AHEI2010_TOTAL_SCORE / type=normal group=sex; /* overlay density estimates */
run;

* Radar plot according to quartile of AHEI;
Proc rank data=AHEI groups=4 out=AHEI;
var AHEI2010_TOTAL_SCORE;
ranks AHEI2010_QUARTILE;
RUN;
/* PROC FREQ DATA=ahei; */
/* TABLE AHEI2010_QUARTILE; */
/* RUN; */
proc sort data=AHEI; by AHEI2010_TOTAL_SCORE; run;
run;
proc means data=AHEI;
var HEIX:;
by AHEI2010_QUARTILE;
run;
proc means data=AHEI;
var AHEI2010_TOTAL_SCORE avg_AHEI:;
by AHEI2010_QUARTILE;
run;
proc means data=AHEI;
var AHEI2010_TOTAL_SCORE avg_AHEI:;
run;
proc means data=AHEI;
var AHEI2010_TOTAL_SCORE ;
by AHEI2010_QUARTILE;
run;
proc means data=AHEI;
var AHEI2010_TOTAL_SCORE ;
run;

