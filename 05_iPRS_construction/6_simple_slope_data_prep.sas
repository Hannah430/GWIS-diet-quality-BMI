/**********************************************************************
*   PRODUCT:     SAS
*   VERSION:     SAS 9.4
*   CREATOR:     HH
*   DATE:        21NOV24
*   MAIN GOAL:   Single SNP analysis from independent SNPs (clump 1e-3) 
*				  that interact with AHEI on BMI 
*	SCRIPT GOAL: Cleaning and merge database and save the dabase
*						for further simple slope analysis. 
*	DATABASE:    1. Data containing SNP data on TRAIN database (SNP nb = 5001)
*			     2. Data containing non-genomic UKB data (n=135,500)
***********************************************************************/


/* ------------------------------------------------------------------
   PATHS: set these two before running. No data are included in this
   repository; &root. is the folder holding your UK Biobank-derived files.
   ------------------------------------------------------------------ */
%let root    = /path/to/UKB_project;          /* data folder           */
%let codedir = /path/to/GWIS-diet-quality-BMI; /* this repository       */

***********************************************************
***
*** A. Import UKB data containing SNP data in TRAINING DATABASE 
***
***********************************************************;

	*************************************************
	*** A1. Import SNP DATA: 5,001 independent SNPs (clumped at p<1e-3), discovery sample
	*************************************************;
		* import data;

/* 		proc contents data=ahei_snp; run; */
		libname db "&root./PRS/test_clump_1e3/data";
		data SNP; set db.train_snp;run;
		*  135500 observations and 5003 variables.

		* Verify number of SNPs missing by each participants;
		data SNP;set SNP;
		snpmiss = nmiss(of rs149362430_A--rs2232882_T);
		run;
		proc freq data=SNP;
		table snpmiss;
		run;

		OPTION mprint;
		
		data UKB (drop=pc11-pc15); set db.ukb_train_clean_wosnp; run;
		* drop pc11 to pc15 since only the first 10 pcs were included in the GCTA GWEIS;
		*  135500 observations and 19 variables;
		proc freq data=UKB;
		table  SEX_CHAR genotyping_batch;
		run;
		*Female: n=73413;
	
		* detect percentile values for AHEI at 5, 10, 15, 85, 90, 95;
		proc univariate data=UKB;
			var AHEI2010_TOTAL_SCORE;
			output out=AHEI_cut pctlpre=P_ pctlpts=5 10 15 85 90 95;
		run;

		* merge both UKB and SNP data together;
		data SNP (rename=(FID=EID));
		set SNP;
		run;
		proc freq data=SNP;
		table sex;
		run; *2=female=73413;
	 
	 
		proc sort data=snp; by eid; run;
		proc sort data=ukb; by eid; run;
		data TRAIN_SS_analysis;
			merge UKB SNP;
			by eid;
		run;
		*save TRAIN_SS_analysis to facilitate analysis;
		data db.TRAIN_SS_analysis; set TRAIN_SS_analysis; run;
		


/* Next: 7_simple_slopes.sas. Earlier versions of the simple slope analysis
   and test-sample PRS code from the original script were removed. */
