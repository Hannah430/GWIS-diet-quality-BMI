/**********************************************************************
*   PRODUCT:   SAS
*   VERSION:   SAS 9.4
*   CREATOR:   HH
*   DATE:      16JUL24
*   GOAL:      Sample QC Process using variables related to 
*				Genotype results, process and QC
*				A smaller database containing necessary variables 
*				was used to optimize run time. 
***********************************************************************/


/* ------------------------------------------------------------------
   PATHS: set these two before running. No data are included in this
   repository; &root. is the folder holding your UK Biobank-derived files.
   ------------------------------------------------------------------ */
%let root    = /path/to/UKB_project;          /* data folder           */
%let codedir = /path/to/GWIS-diet-quality-BMI; /* this repository       */

/* 1. load data */
*options symbolgen;  
OPTION mprint;
%include "&codedir./01_genotype_QC/0_Covar_db_import.sas";
* 210886 observations and 370 variables;

/* 2. data verification */
/* verify if the merging on xsv is proper by checking both eid are the same*/
/* note: the data was merged three time: pre-selected covariate + townsend depreviation idnex + UID 22020, 22021. There would be three variables refering to the eids */
data a; set UKB_Covar (keep=eid VAR363 VAR365 VAR369);
difference = eid-VAR363;
difference2 = eid-VAR365;
difference3 = eid-VAR369;
run;
proc means data=a;
var difference difference2 difference3;
run; 
* both eid and var363, VAR365 are the same -> proper merging;
* drop extra eid;
data UKB_Covar; set UKB_Covar (drop=VAR363 VAR365 VAR369);
run; 
*210886 observations and 366 variables;

/* 3. Variable selection */
* select variables that will be potential covariate for GWEIS model;
data UKB; set UKB_covar (keep=eid
"31-0.0"N
"34-0.0"N
"48-0.0"N
"50-0.0"N
"52-0.0"N
"54-0.0"N
"864-0.0"N
"874-0.0"N
"884-0.0"N
"894-0.0"N
"904-0.0"N
"914-0.0"N
"21000-0.0"N
"21001-0.0"N
"21002-0.0"N
"21003-0.0"N
"22000-0.0"N
"22001-0.0"N
"22003-0.0"N
"22004-0.0"N
"22005-0.0"N
"22006-0.0"N
"22007-0.0"N
"22008-0.0"N
"22009-0.1"N
"22009-0.2"N
"22009-0.3"N
"22009-0.4"N
"22009-0.5"N
"22009-0.6"N
"22009-0.7"N
"22009-0.8"N
"22009-0.9"N
"22009-0.10"N
"22009-0.11"N
"22009-0.12"N
"22009-0.13"N
"22009-0.14"N
"22009-0.15"N
"22010-0.0"N
"22018-0.0"N
"22019-0.0"N
"22020-0.0"N
"22021-0.0"N
"22027-0.0"N
"22032-0.0"N
"22037-0.0"N
"22038-0.0"N
"22039-0.0"N
"22040-0.0"N
"23098-0.0"N
"23099-0.0"N
"23100-0.0"N
"23101-0.0"N
"23102-0.0"N
"23104-0.0"N
"23105-0.0"N);
run;

/* 4. SAMPLE QC */

*************************
* a. exclude participants without genetic data and non-caucasian according to genetic ethnic grouping
*************************;
Data UKB_exclu; set UKB;
	if "22000-0.0"N NE .;
run;
*206817 observations; 

/* proc freq data=UKB_exclu; */
/* table "22000-0.0"N; */
/* run; */
/* proc freq data=UKB_exclu; */
/* table "22001-0.0"N  */
/* 	  "22006-0.0"N  */
/* 	  "22021-0.0"N */
/* 	  "22020-0.0"N; */
/* run; */

*************************
* b. exclude outliers for heterozygosity or missing rate
*************************;
/* proc freq data=UKB_exclu; */
/* table "22027-0.0"N; */
/* run; */
*n = 428 marked as outlier;
data UKB_exclu; set UKB_exclu;
if "22027-0.0"N = 1 then delete;
run;
*206389 observations and 58 variables;

*************************
* c. exclude those with inconsistent reported vs. genetic sex
*************************;
/* Data sex_inconsistency; set UKB_exclu; */
/* gender_dif = "31-0.0"N - "22001-0.0"N; */
/* run; */
/* proc freq data=sex_inconsistency; */
/* table gender_dif; */
/* run; */
* n = 83+71 with inconsistently reported and genetic determined sex;
*n = 206235	with gender_dif=0;

Data UKB_exclu; set UKB_exclu;
gender_dif = "31-0.0"N - "22001-0.0"N;
if gender_dif = 0;
drop gender_dif;
run;
* n = 206235;

*************************
* d. exclude genetically non-caucasian;
*************************;
Data UKB_exclu; set UKB_exclu;
	if "22006-0.0"N eq 1;
run;
* n = 174184;

/* proc freq data=UKB_exclu; */
/* table "22006-0.0"N; */
/* run; */

*************************
* e. exclude genetically related individual;
*************************;
Data UKB_exclu; set UKB_exclu;
	if "22020-0.0"N eq 1;
run;
*146011 observations;
/* proc freq data=UKB_exclu; */
/* table  */
/* 	  "22021-0.0"N; */
/* run; */
/* participants with no kinship found:	n=120107	 */
/* participants with at least one relative identified: n=25904	 */

/* proc means data=UKB_exclu; */
/* var "22003-0.0"N	 */
/* "22004-0.0"N */
/* "22005-0.0"N */
/* ; */
/* run; */

* export small database as an "temporary" data for covariate computation;
libname db "&root./Covar";
data db.UKB_Covar; set UKB_exclu; run;
*146011 observations and 58 variables;













