/**********************************************************************
*   PRODUCT:   SAS
*   VERSION:   SAS 9.4
*   CREATOR:   HH
*   DATE:      25JUL24
*   GOAL:      Export IDs of the analytical sample (n=145,500) for
*				sample filtering in PLINK (sample_keep.txt)
***********************************************************************/


/* ------------------------------------------------------------------
   PATHS: set these two before running. No data are included in this
   repository; &root. is the folder holding your UK Biobank-derived files.
   ------------------------------------------------------------------ */
%let root    = /path/to/UKB_project;          /* data folder           */
%let codedir = /path/to/GWIS-diet-quality-BMI; /* this repository       */

*************************************************
* 1. import fully processed UKB data, with merged covariate and AHEI information 
*************************************************;

Libname DB "&root./Covar";
data UKB ; set DB.ukb_full_processed;
run;

*export fully processed data into csv;
/* proc export data=UKB           */
/*      outfile="&root./Covar/ukb_full_processed.csv"    */
/*      dbms=csv                                    */
/*      replace;                                      */
/* run; */

* create a file with two row of eid, to prepare for sample extraction in plink;
data id_only; set UKB (keep=eid);
fid = eid;
run;
PROC EXPORT DATA= WORK.id_only
            OUTFILE= "&root./Covar/sample_keep.txt"
            DBMS=DLM REPLACE;
     PUTNAMES=NO;
RUN;


/* Exploratory summary statistics from the original script were removed.
   Final AHEI-2010 scores are calculated in 5_Train_test_splitting.sas. */
