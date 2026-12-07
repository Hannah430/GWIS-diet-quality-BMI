/**********************************************************************
*   PRODUCT:   SAS
*   VERSION:   SAS 9.4
*   CREATOR:   HH
*   DATE:      10SEPT24
*   GOAL:      UKB NCIed data prepration for GCTA fastGWA input
***********************************************************************/



/* ------------------------------------------------------------------
   PATHS: set these two before running. No data are included in this
   repository; &root. is the folder holding your UK Biobank-derived files.
   ------------------------------------------------------------------ */
%let root    = /path/to/UKB_project;          /* data folder           */
%let codedir = /path/to/GWIS-diet-quality-BMI; /* this repository       */

*************************************************
*** 1. import data
*************************************************;

	*********************;
	* UKB NCI DATA      *;
	*********************;
	Libname NCI "&root./POST_NCI/data";
	data NCI; 
	retain eid age sex_char_male;
	set NCI.averaged_nci;
	run;

	**********************;
	* UKB Covar/pheno data*;
	**********************;
	Libname UKB "&root./Covar/data";
	data UKB (keep=eid age sex bmi PC: genotyping_batch IPAQ_full);
	set UKB.ukb_full_processed;
	run;
	* n = 145500;
	
	* add extra column of fid to satisfy plink processing file format requirement;
	data UKB; set UKB ;
	'#fid'n = eid;
	run;
	* convert sex into a character variable;
	data UKB; set UKB;
		if sex = 0 then sex_char = "female";
		else sex_char = "male";
	run;
	
	* generate the train dataset using pre-defined seed;
	proc surveyselect data=UKB method=srs n=10000  outall seed=4091796 /*obtained form a random seed generator*/
                  out=UKB_split;
	run;
	
	/* generate training and testing dataset */
	data UKB_train; 
	set UKB_split; 
	if selected ne 1 then output UKB_train; 
	drop selected;
	run;
	
	**********************;
	* Merge both data.   *;
	**********************;
	proc sort data=nci; by eid; run;
	proc sort data=ukb_train; by eid; run;
	
	data UKB_NCI; 
	merge ukb_train nci;
	by eid; 
	run; 
	
	* tester;
/* 	proc freq data=nci;  */
/* 	table sex_char_male; */
/* 	run; */
/* 	proc freq data=ukb_train; */
/* 	table sex_char; */
/* 	run; */
/* 	proc freq data=UKB_NCI; */
/* 	table sex_char; */
/* 	run; */
/* 	proc means data=nci; */
/* 	var age eid; */
/* 	run; */
/* 	proc means data=ukb_train; */
/* 	var age eid; */
/* 	run; */
/* 	 */
/* 	proc means data=UKB_NCI; */
/* 	var age eid; */
/* 	run; */
	
*************************************************
*** 2. export phenotype and covar file
*************************************************;

	*********************;
	* Phenotype: BMI    *;
	*********************;
	 data pheno (keep='#FID'n IID BMI);
	  retain '#FID'n IID BMI;
	  set UKB_NCI;
	  
	   IID=eid;
	    
	  run;
	  *135500 observations and 3 variables.;
	
	  * output phnotype for GCTA;
	  PROC EXPORT DATA= WORK.pheno
		            OUTFILE= "&root./POST_NCI/gcta_pheno_nci_train.txt"
		            DBMS=DLM REPLACE;
		     PUTNAMES=NO;
	  RUN;

	*********************;
	* Covar: categorical*;
	*********************;	  
	 data NCI_covar_cat (keep='#FID'n IID sex_char genotyping_batch IPAQ_full);
	  retain '#FID'n IID sex_char genotyping_batch IPAQ_full;
	  set UKB_NCI;
	   IID=eid;
	  run;
	  * 135500 observations and 4 variables.;
	
	   PROC EXPORT DATA= WORK.NCI_covar_cat
		            OUTFILE= "&root./POST_NCI/gcta_covar_cat_nci_train.txt"
		            DBMS=DLM REPLACE;
		     PUTNAMES=NO;
	   RUN;

	*********************;
	* Covar: continuous *;
	*********************;
	  data nci_covar_q (keep='#FID'n IID age PC1-PC10 kcal);
	  retain '#FID'n IID age PC1-PC10 kcal;
	  set UKB_NCI;
	   IID=eid;
	  run;
	  * 135500 observations and 14 variables.;
	
	   PROC EXPORT DATA= WORK.nci_covar_q
		            OUTFILE= "&root./POST_NCI/gcta_qcovar_nci_train.txt"
		            DBMS=DLM REPLACE;
		     PUTNAMES=NO;
	   RUN;	

	  ********************************************************************************************;
	  * TRAIN: Dropping energy for Transfat (#10) and PUFA (#11) as they are already in % energy *; 
	  ********************************************************************************************;
	  data nci_train_covar_q_noE (keep='#FID'n IID age PC1-PC10);
	  retain '#FID'n IID age PC1-PC10;
	  set UKB_NCI;
	   IID=eid;
	  run;
	  * 135500 observations and 14 variables.;
	
	   PROC EXPORT DATA= WORK.nci_train_covar_q_noE
		            OUTFILE= "&root./POST_NCI/gcta_qcovar_nci_train_noE.txt"
		            DBMS=DLM REPLACE;
		     PUTNAMES=NO;
	   RUN;
   
*************************************************
*** 3. export NCIed environmental variable
*************************************************;
	  *****************;
	  * TRAIN:AHEI    *; 
	  *****************;
	  data UKB_NCI_AHEI_train (keep='#FID'n IID AHEI2010_TOTAL_SCORE_NCI);
	  retain '#FID'n IID AHEI2010_TOTAL_SCORE_NCI;
	  set UKB_NCI;
	   IID=eid;
	  run;
	  *135500 observations and 3 variables.;
	  
	  * output environment for GCTA;
	  PROC EXPORT DATA= WORK.UKB_NCI_AHEI_train
		            OUTFILE= "&root./POST_NCI/gcta_train_nci_AHEI.txt"
		            DBMS=DLM REPLACE;
		     PUTNAMES=NO;
	  RUN;

	  **********************;
	  * TRAIN:Vegetable #1 *; 
	  **********************;
	  data UKB_train_nci_1 (keep='#FID'n IID veg);
	  retain '#FID'n IID veg;
	  set UKB_NCI;
	   IID=eid;
	  run;
	  *135500 observations and 3 variables.;
	  
	  * output environment for GCTA;
	  PROC EXPORT DATA= WORK.UKB_train_nci_1
		            OUTFILE= "&root./POST_NCI/gcta_train_nci_AHEI1.txt"
		            DBMS=DLM REPLACE;
		     PUTNAMES=NO;
	  RUN;
	  
	  **********************;
	  * TRAIN:Fruit #2     *; 
	  **********************;
	  data UKB_train_nci_2 (keep='#FID'n IID fruit);
	  retain '#FID'n IID fruit;
	  set UKB_NCI;
	   IID=eid;
	  run;
	  *135500 observations and 3 variables.;
	  
	  * output environment for GCTA;
	  PROC EXPORT DATA= WORK.UKB_train_nci_2
		            OUTFILE= "&root./POST_NCI/gcta_train_nci_AHEI2.txt"
		            DBMS=DLM REPLACE;
		     PUTNAMES=NO;
	  RUN;
	  
	  **********************;
	  * TRAIN:Grain #3     *; 
	  **********************;
	  data UKB_train_nci_3 (keep='#FID'n IID grain);
	  retain '#FID'n IID grain;
	  set UKB_NCI;
	   IID=eid;
	  run;
	  *135500 observations and 3 variables.;
	  
	  * output environment for GCTA;
	  PROC EXPORT DATA= WORK.UKB_train_nci_3
		            OUTFILE= "&root./POST_NCI/gcta_train_nci_AHEI3.txt"
		            DBMS=DLM REPLACE;
		     PUTNAMES=NO;
	  RUN;
	  
	  **********************;
	  * TRAIN:ssb #4       *; 
	  **********************;
	  data UKB_train_nci_4 (keep='#FID'n IID ssb);
	  retain '#FID'n IID ssb;
	  set UKB_NCI;
	   IID=eid;
	  run;
	  *135500 observations and 3 variables.;
	  
	  * output environment for GCTA;
	  PROC EXPORT DATA= WORK.UKB_train_nci_4
		            OUTFILE= "&root./POST_NCI/gcta_train_nci_AHEI4.txt"
		            DBMS=DLM REPLACE;
		     PUTNAMES=NO;
	  RUN;
  	  
	  **********************;
	  * TRAIN:ntglm #5     *; 
	  **********************;
	  data UKB_train_nci_5 (keep='#FID'n IID Ntlgm);
	  retain '#FID'n IID Ntlgm;
	  set UKB_NCI;
	   IID=eid;
	  run;
	  *135500 observations and 3 variables.;
	  
	  * output environment for GCTA;
	  PROC EXPORT DATA= WORK.UKB_train_nci_5
		            OUTFILE= "&root./POST_NCI/gcta_train_nci_AHEI5.txt"
		            DBMS=DLM REPLACE;
		     PUTNAMES=NO;
	  RUN;
	  
	  **********************;
	  * TRAIN:Meat #6      *; 
	  **********************;
	  data UKB_train_nci_6 (keep='#FID'n IID Meat);
	  retain '#FID'n IID Meat;
	  set UKB_NCI;
	   IID=eid;
	  run;
	  *135500 observations and 3 variables.;
	  
	  * output environment for GCTA;
	  PROC EXPORT DATA= WORK.UKB_train_nci_6
		            OUTFILE= "&root./POST_NCI/gcta_train_nci_AHEI6.txt"
		            DBMS=DLM REPLACE;
		     PUTNAMES=NO;
	  RUN;	  

	  **********************;
	  * TRAIN:Alcohol #7   *; 
	  **********************;
	  data UKB_train_nci_7 (keep='#FID'n IID Alcohol);
	  retain '#FID'n IID Alcohol;
	  set UKB_NCI;
	   IID=eid;
	  run;
	  *135500 observations and 3 variables.;
	  
	  * output environment for GCTA;
	  PROC EXPORT DATA= WORK.UKB_train_nci_7
		            OUTFILE= "&root./POST_NCI/gcta_train_nci_AHEI7.txt"
		            DBMS=DLM REPLACE;
		     PUTNAMES=NO;
	  RUN;
	
	  ************************************;
	  * TRAIN:omega 3 (mg) #8            *; 
	  ************************************;
	  data UKB_train_nci_8 (keep='#FID'n IID Omega3_mg);
	  retain '#FID'n IID Omega3_mg;
	  set UKB_NCI;
	   IID=eid;
	  run;
	  *135500 observations and 3 variables.;
	  
	  * output environment for GCTA;
	  PROC EXPORT DATA= WORK.UKB_train_nci_8
		            OUTFILE= "&root./POST_NCI/gcta_train_nci_AHEI8.txt"
		            DBMS=DLM REPLACE;
		     PUTNAMES=NO;
	  RUN;	  

	  *************************************;
	  * TRAIN: Sodium (mg) #9.            *; 
	  *************************************;
	  data UKB_train_nci_9 (keep='#FID'n IID Na);
	  retain '#FID'n IID Na;
	  set UKB_NCI;
	   IID=eid;
	  run;
	  *135500 observations and 3 variables.;
	  
	  * output environment for GCTA;
	  PROC EXPORT DATA= WORK.UKB_train_nci_9
		            OUTFILE= "&root./POST_NCI/gcta_train_nci_AHEI9.txt"
		            DBMS=DLM REPLACE;
		     PUTNAMES=NO;
	  RUN;
	  
	  ************************************;
	  * TRAIN:Trans fat in % energy #10   *; 
	  ************************************;
	  data UKB_train_nci_10 (keep='#FID'n IID transfat_kcal);
	  retain '#FID'n IID transfat_kcal;
	  set UKB_NCI;
	   IID=eid;
	  run;
	  *135500 observations and 3 variables.;
	  
	  * output environment for GCTA;
	  PROC EXPORT DATA= WORK.UKB_train_nci_10
		            OUTFILE= "&root./POST_NCI/gcta_train_nci_AHEI10.txt"
		            DBMS=DLM REPLACE;
		     PUTNAMES=NO;
	  RUN;
	  
	  ************************************;
	  * TRAIN:PUFA % energy #11          *; 
	  ************************************;
	  data UKB_train_nci_11 (keep='#FID'n IID Pufa_kcal);
	  retain '#FID'n IID Pufa_kcal;
	  set UKB_NCI;
	   IID=eid;
	  run;
	  *135500 observations and 3 variables.;
	  
	  * output environment for GCTA;
	  PROC EXPORT DATA= WORK.UKB_train_nci_11
		            OUTFILE= "&root./POST_NCI/gcta_train_nci_AHEI11.txt"
		            DBMS=DLM REPLACE;
		     PUTNAMES=NO;
	  RUN;  
  
	  
	  
  