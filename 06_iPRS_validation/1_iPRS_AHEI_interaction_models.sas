/**********************************************************************
*   AUTHOR:      Hannah Han
*   GOAL:        Validation sample (n=10,000): iPRS x AHEI-2010 interaction
*                on BMI for the six probed iPRSs (5th, 10th, 15th, 85th,
*                90th, 95th AHEI percentiles), adjusting for age, sex, PC1-10,
*                genotyping array, energy intake, physical activity and the
*                Locke et al. BMI PRS (97 SNPs)
*   INPUT:       UKB_TEST_iprs.xlsx (10_iPRS_construction.R), validation
*                sample covariates, Locke BMI PRS (11_BMI_PRS_Locke.sas)
***********************************************************************/

/* ------------------------------------------------------------------
   PATHS: set these two before running. No data are included in this
   repository; &root. is the folder holding your UK Biobank-derived files.
   ------------------------------------------------------------------ */
%let root    = /path/to/UKB_project;          /* data folder           */
%let codedir = /path/to/GWIS-diet-quality-BMI; /* this repository       */


	***********************;
	* 1. import TEST data;
	***********************;
	* data contain additive notation of EFFECT ALLELE used by GCTA;

	proc import datafile="&root./PRS/1e3/test_data/UKB_TEST_iprs.xlsx"
	            out=TEST_iprs
	            dbms=xlsx
	            replace;
	    getnames=yes;    
	run;

	data TEST_iprs (rename=(fid=eid) drop=iid pat mat sex phenotype); set test_iprs; run;
	* import TEST ukb covar, pheno data;
	libname db "&root./PRS/TEST/data";
	data TEST; set db.ukb_test;
	run;
	* 10000 observations and 251 variables;
	
	* import TEST PRS_BMI (97 SNPs from Locke);
	libname PRSBMI "&root./PRS/TEST/Locke_BMI_PRS";
	data bmi_prs (rename=(fid=eid) drop=iid pat mat sex phenotype); set PRSBMI.test_prs_bmi; run;
	
	* merge TEST data; 
	proc sort data=TEST_iprs; by eid; run;
	proc sort data=TEST; by eid; run;
	proc sort data=bmi_prs; by eid; run;
	data TEST_AHEI;
		merge TEST_iprs bmi_prs TEST;
		by eid;
	run;
	*10000 observations and 259 variables;

	proc export data=TEST_AHEI
	    outfile="&root./PRS/TRAIN/data/TEST_UKB_complete.csv"
	    dbms=csv
	    replace;
	run;	


	*********************************************************************
	* 2. iPRS x AHEI interaction on BMI, adjusting for the Locke BMI PRS *
	*********************************************************************;

	*** iPRS-5 x AHEI ***;
	proc glm data=TEST_AHEI plots(maxpoints=none)=diagnostics;
	class sex_char IPAQ_full genotyping_batch;
	model bmi = iprs_pctl5 AHEI2010_TOTAL_SCORE prs_bmi age sex_char pc1-pc10 genotyping_batch avg_ahei_kcal IPAQ_full iprs_pctl5*AHEI2010_TOTAL_SCORE/solution;
	title "iprs_pctl5 * AHEI interaction on BMI, adjusting Locke BMI PRS";
	run;

	*** iPRS-10 x AHEI ***;
	proc glm data=TEST_AHEI plots(maxpoints=none)=diagnostics;
	class sex_char IPAQ_full genotyping_batch;
	model bmi = iprs_pctl10 AHEI2010_TOTAL_SCORE prs_bmi age sex_char pc1-pc10 genotyping_batch avg_ahei_kcal IPAQ_full iprs_pctl10*AHEI2010_TOTAL_SCORE/solution;
	title "iprs_pctl10 * AHEI interaction on BMI, adjusting Locke BMI PRS";
	run;

	*** iPRS-15 x AHEI ***;
	proc glm data=TEST_AHEI plots(maxpoints=none)=diagnostics;
	class sex_char IPAQ_full genotyping_batch;
	model bmi = iprs_pctl15 AHEI2010_TOTAL_SCORE prs_bmi age sex_char pc1-pc10 genotyping_batch avg_ahei_kcal IPAQ_full iprs_pctl15*AHEI2010_TOTAL_SCORE/solution;
	title "iprs_pctl15 * AHEI interaction on BMI, adjusting Locke BMI PRS";
	run;

	*** iPRS-85 x AHEI ***;
	proc glm data=TEST_AHEI plots(maxpoints=none)=diagnostics;
	class sex_char IPAQ_full genotyping_batch;
	model bmi = iprs_pctl85 AHEI2010_TOTAL_SCORE prs_bmi age sex_char pc1-pc10 genotyping_batch avg_ahei_kcal IPAQ_full iprs_pctl85*AHEI2010_TOTAL_SCORE/solution;
	title "iprs_pctl85 * AHEI interaction on BMI, adjusting Locke BMI PRS";
	run;

	*** iPRS-90 x AHEI ***;
	proc glm data=TEST_AHEI plots(maxpoints=none)=diagnostics;
	class sex_char IPAQ_full genotyping_batch;
	model bmi = iprs_pctl90 AHEI2010_TOTAL_SCORE prs_bmi age sex_char pc1-pc10 genotyping_batch avg_ahei_kcal IPAQ_full iprs_pctl90*AHEI2010_TOTAL_SCORE/solution;
	title "iprs_pctl90 * AHEI interaction on BMI, adjusting Locke BMI PRS";
	run;

	*** iPRS-95 x AHEI ***;
	proc glm data=TEST_AHEI plots(maxpoints=none)=diagnostics;
	class sex_char IPAQ_full genotyping_batch;
	model bmi = iprs_pctl95 AHEI2010_TOTAL_SCORE prs_bmi age sex_char pc1-pc10 genotyping_batch avg_ahei_kcal IPAQ_full iprs_pctl95*AHEI2010_TOTAL_SCORE/solution;
	title "iprs_pctl95 * AHEI interaction on BMI, adjusting Locke BMI PRS";
	run;
