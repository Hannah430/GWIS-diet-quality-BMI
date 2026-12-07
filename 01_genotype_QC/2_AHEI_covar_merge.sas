/**********************************************************************
*   PRODUCT:   SAS
*   VERSION:   SAS 9.4
*   CREATOR:   HH
*   DATE:      24JUL24
*   GOAL:      Merge covariate data with data containing AHEI information
***********************************************************************/


/* ------------------------------------------------------------------
   PATHS: set these two before running. No data are included in this
   repository; &root. is the folder holding your UK Biobank-derived files.
   ------------------------------------------------------------------ */
%let root    = /path/to/UKB_project;          /* data folder           */
%let codedir = /path/to/GWIS-diet-quality-BMI; /* this repository       */

libname AHEI "&root./AHEI";
libname COVAR "&root./Covar";

* import data containg variables for AHEI, including food component intake by each instance of 24h recall;
data work.AHEI; set AHEI.ukb_ahei_score; 
AHEI=1; *add a marker;
run;
*210849 observations and 179 variables.;

* import data containing covariate;
data work.Covar; set COVAR.ukb_covar; 
Covar=1; *add a marker;
run;
*146011 observations and 58 variables.;

* merge
proc sort data=AHEI; by eid; run;
proc sort data=Covar; by eid; run;

Data UKB;
Merge Covar AHEI;
by eid;
run;

Data UKB_final (Drop=covar ahei); 
set UKB ;
if Covar = 1 AND AHEI = 1;
run;
*145995 observations and 234 variables;

*export;
Data Covar.UKB_merged; set work.UKB_final;