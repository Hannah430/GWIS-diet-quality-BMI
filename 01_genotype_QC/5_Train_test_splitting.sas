/**********************************************************************
*   PRODUCT:   SAS
*   VERSION:   SAS 9.4
*   CREATOR:   HH
*   DATE:      06AUG24
*   GOAL:      Split UKB sample into discovery and replicate sample 
*				with replicate sample with a sample size of 10k
***********************************************************************/


/* ------------------------------------------------------------------
   PATHS: set these two before running. No data are included in this
   repository; &root. is the folder holding your UK Biobank-derived files.
   ------------------------------------------------------------------ */
%let root    = /path/to/UKB_project;          /* data folder           */
%let codedir = /path/to/GWIS-diet-quality-BMI; /* this repository       */

*************************************************
*** 1. import fully processed UKB data, with merged covariate and AHEI information 
*************************************************;

Libname DB "&root./Covar/data";
data UKB (drop=AHEI2010_TOTAL_SCORE HEIX:); set DB.ukb_full_processed;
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
/* proc freq data=UKB; */
/* table sex sex_char; */
/* run;  */

*************************************************
*** 2. Split sample into train (discover) and test (replciate)
*************************************************;
/* randomly select 10k participants to be included in the testing dataset */
proc surveyselect data=UKB method=srs n=10000  outall seed=4091796 /*obtained form a random seed generator*/
                  out=UKB_split;
run;

/* generate training and testing dataset */
data UKB_train UKB_test; 
set UKB_split; 
if selected =1 then output UKB_test; 
else output UKB_train; 
drop selected;
run;
/*  NOTE: There were 145500 observations read from the data set WORK.UKB_SPLIT. */
/*  NOTE: The data set WORK.UKB_TEST has 10000 observations and 250 variables. */
/*  NOTE: The data set WORK.UKB_TRAIN has 135500 observations and 250 variables. */

*verify male/female frequency;
proc freq data=UKB_test;
table sex sex_char;
run;
proc freq data=UKB_train;
table sex sex_char;
run;

**********************************************************
*** 3. processing of train and test dataset                                      
**********************************************************;

  **************************************************************************;
  *** 3.1 get csv fid and eid file to prepare genetic data spliting.     ***;
  **************************************************************************;
  
    data id_train; set UKB_train (keep=eid '#fid'n); run;
	PROC EXPORT DATA= WORK.id_train
	            OUTFILE= "&root./Covar/sample_keep_train.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
	RUN;
	* n = 135,500;
	
	data id_test; set UKB_test (keep=eid '#fid'n); run;
	PROC EXPORT DATA= WORK.id_test
	            OUTFILE= "&root./Covar/sample_keep_test.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
	RUN;	
	* n = 10000;
	
  **************************************************************************;
  *** 3.2 re-calculate AHEI-2010 for both training and test sample.      ***;
  **************************************************************************;	
	OPTION mprint;
	%include "&codedir./02_diet_quality_AHEI/0_AHEI2010_macro_alcohol.sas";

    * training;
	%AHEI2010 (indat=UKB_train, 
			   gender=sex, 
			   kcal=avg_AHEI_KCAL, 
			   veg_serv=avg_AHEI_Veg, 
			   fruit_serv=avg_AHEI_Fruit,
			   wg_serv=avg_AHEI_Grain,
			   ssb_serv=avg_AHEI_Ssb,
			   ntlgm_serv=avg_AHEI_Ntlgm,
			   meat_serv=avg_AHEI_Meat,
			   transfat_kcal=avg_AHEI_Transfat_energy,
			   omega3_mg=avg_AHEI_Omega3_mg,
			   pufa_kcal=avg_AHEI_Pufa_energy,
			   sodium_mg=avg_AHEI_Na,
			   alcohol_serv=avg_AHEI_Alcohol,
			   outdat=UKB_train);
		* sodium decile cut-off-> p10: 1124.665		 p90: 2940.5775		;
	
	* testing;
	%AHEI2010 (indat=UKB_test, 
			   gender=sex, 
			   kcal=avg_AHEI_KCAL, 
			   veg_serv=avg_AHEI_Veg, 
			   fruit_serv=avg_AHEI_Fruit,
			   wg_serv=avg_AHEI_Grain,
			   ssb_serv=avg_AHEI_Ssb,
			   ntlgm_serv=avg_AHEI_Ntlgm,
			   meat_serv=avg_AHEI_Meat,
			   transfat_kcal=avg_AHEI_Transfat_energy,
			   omega3_mg=avg_AHEI_Omega3_mg,
			   pufa_kcal=avg_AHEI_Pufa_energy,
			   sodium_mg=avg_AHEI_Na,
			   alcohol_serv=avg_AHEI_Alcohol,
			   outdat=UKB_test);	
	    * sodium deciile cut-off ->  p10:1146.2698333		p90:2962.0583333	
	
	*save data in PRS folder;
	libname prs "&root./PRS/AHEI/data";
	data prs.UKB_test; set UKB_test;run;
	
  **************************************************************************;
  *** 3.3 Keep outcome variables and save it in a datafile.              ***;
  **************************************************************************;	
  
  * training;
  data UKB_train_phenotype (keep='#FID'n IID BMI);
  retain '#FID'n IID BMI;
  set UKB_train;
  
   IID=eid;
    
  run;
  *135500 observations and 3 variables.;
  PROC EXPORT DATA= WORK.UKB_train_phenotype
	            OUTFILE= "&root./Covar/UKB_pheno_train.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=YES;
  RUN;
  * output phnotype for GCTA;
  PROC EXPORT DATA= WORK.UKB_train_phenotype
	            OUTFILE= "&root./Covar/gcta_pheno_train.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
  RUN;
  
  * testing;
  data UKB_test_phenotype (keep='#FID'n IID BMI);
  retain '#FID'n IID BMI;
  set UKB_test;
  
   IID=eid;
    
  run;
  *10000 observations and 3 variables;
  
  PROC EXPORT DATA= WORK.UKB_test_phenotype
	            OUTFILE= "&root./Covar/UKB_pheno_test.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=YES;
  RUN;
  * output phenotype for GCTA;
  PROC EXPORT DATA= WORK.UKB_test_phenotype
	            OUTFILE= "&root./Covar/gcta_pheno_test.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
  RUN;
  *10000 observations and 3 variables.;
  
  ****************************************************************************;
  *** 3.4 Keep ENVIRONMENT VARIABLE for GCTA and save it in a datafile.    ***;
  ****************************************************************************;	  

  *****************;
  * TRAIN:AHEI    *; 
  *****************;
  data UKB_train_env (keep='#FID'n IID AHEI2010_TOTAL_SCORE);
  retain '#FID'n IID AHEI2010_TOTAL_SCORE;
  set UKB_train;
   IID=eid;
  run;
  *135500 observations and 3 variables.;
  
  * output environment for GCTA;
  PROC EXPORT DATA= WORK.UKB_train_env
	            OUTFILE= "&root./Covar/gcta_train_non_nci_ahei.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
  RUN;
  
  **********************;
  * TRAIN:Vegetable #1 *; 
  **********************;
  data UKB_train_1 (keep='#FID'n IID avg_AHEI_veg);
  retain '#FID'n IID avg_AHEI_veg;
  set UKB_train;
   IID=eid;
  run;
  *135500 observations and 3 variables.;
  
  * output environment for GCTA;
  PROC EXPORT DATA= WORK.UKB_train_1
	            OUTFILE= "&root./Covar/gcta_train_non_nci_AHEI1.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
  RUN;
  
  **********************;
  * TRAIN:Fruit #2     *; 
  **********************;
  data UKB_train_2 (keep='#FID'n IID avg_AHEI_fruit);
  retain '#FID'n IID avg_AHEI_fruit;
  set UKB_train;
   IID=eid;
  run;
  *135500 observations and 3 variables.;
  
  * output environment for GCTA;
  PROC EXPORT DATA= WORK.UKB_train_2
	            OUTFILE= "&root./Covar/gcta_train_non_nci_AHEI2.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
  RUN;
  
  **********************;
  * TRAIN:Grain #3     *; 
  **********************;
  data UKB_train_3 (keep='#FID'n IID avg_AHEI_Grain);
  retain '#FID'n IID avg_AHEI_Grain;
  set UKB_train;
   IID=eid;
  run;
  *135500 observations and 3 variables.;
  
  * output environment for GCTA;
  PROC EXPORT DATA= WORK.UKB_train_3
	            OUTFILE= "&root./Covar/gcta_train_non_nci_AHEI3.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
  RUN;
  
  **********************;
  * TRAIN:ssb #4       *; 
  **********************;
  data UKB_train_4 (keep='#FID'n IID avg_AHEI_Ssb);
  retain '#FID'n IID avg_AHEI_Ssb;
  set UKB_train;
   IID=eid;
  run;
  *135500 observations and 3 variables.;
  
  * output environment for GCTA;
  PROC EXPORT DATA= WORK.UKB_train_4
	            OUTFILE= "&root./Covar/gcta_train_non_nci_AHEI4.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
  RUN;
  
  **********************;
  * TRAIN:ntglm #5     *; 
  **********************;
  data UKB_train_5 (keep='#FID'n IID avg_AHEI_Ntlgm);
  retain '#FID'n IID avg_AHEI_Ntlgm;
  set UKB_train;
   IID=eid;
  run;
  *135500 observations and 3 variables.;
  
  * output environment for GCTA;
  PROC EXPORT DATA= WORK.UKB_train_5
	            OUTFILE= "&root./Covar/gcta_train_non_nci_AHEI5.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
  RUN;
  
  **********************;
  * TRAIN:Meat #6      *; 
  **********************;
  data UKB_train_6 (keep='#FID'n IID avg_AHEI_Meat);
  retain '#FID'n IID avg_AHEI_Meat;
  set UKB_train;
   IID=eid;
  run;
  *135500 observations and 3 variables.;
  
  * output environment for GCTA;
  PROC EXPORT DATA= WORK.UKB_train_6
	            OUTFILE= "&root./Covar/gcta_train_non_nci_AHEI6.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
  RUN;
  
  **********************;
  * TRAIN:Alcohol #7   *; 
  **********************;
  data UKB_train_7 (keep='#FID'n IID avg_AHEI_Alcohol);
  retain '#FID'n IID avg_AHEI_Alcohol;
  set UKB_train;
   IID=eid;
  run;
  *135500 observations and 3 variables.;
  
  * output environment for GCTA;
  PROC EXPORT DATA= WORK.UKB_train_7
	            OUTFILE= "&root./Covar/gcta_train_non_nci_AHEI7.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
  RUN;

  ************************************;
  * TRAIN:omega 3 fatty acid (mg) #8 *; 
  ************************************;
  data UKB_train_8 (keep='#FID'n IID avg_AHEI_Omega3_mg);
  retain '#FID'n IID avg_AHEI_Omega3_mg;
  set UKB_train;
   IID=eid;
  run;
  *135500 observations and 3 variables.;
  
  * output environment for GCTA;
  PROC EXPORT DATA= WORK.UKB_train_8
	            OUTFILE= "&root./Covar/gcta_train_non_nci_AHEI8.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
  RUN;
  
  *************************************;
  * TRAIN: Sodium (mg) #9.            *; 
  *************************************;
  data UKB_train_9 (keep='#FID'n IID avg_AHEI_Na);
  retain '#FID'n IID avg_AHEI_Na;
  set UKB_train;
   IID=eid;
  run;
  *135500 observations and 3 variables.;
  
  * output environment for GCTA;
  PROC EXPORT DATA= WORK.UKB_train_9
	            OUTFILE= "&root./Covar/gcta_train_non_nci_AHEI9.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
  RUN;
  
  ************************************;
  * TRAIN:Trans fat in % energy #10   *; 
  ************************************;
  data UKB_train_10 (keep='#FID'n IID avg_AHEI_Transfat_energy);
  retain '#FID'n IID avg_AHEI_Transfat_energy;
  set UKB_train;
   IID=eid;
  run;
  *135500 observations and 3 variables.;
  
  * output environment for GCTA;
  PROC EXPORT DATA= WORK.UKB_train_10
	            OUTFILE= "&root./Covar/gcta_train_non_nci_AHEI10.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
  RUN;
  
  ************************************;
  * TRAIN:PUFA % energy #11          *; 
  ************************************;
  data UKB_train_11 (keep='#FID'n IID avg_AHEI_Pufa_energy);
  retain '#FID'n IID avg_AHEI_Pufa_energy;
  set UKB_train;
   IID=eid;
  run;
  *135500 observations and 3 variables.;
  
  * output environment for GCTA;
  PROC EXPORT DATA= WORK.UKB_train_11
	            OUTFILE= "&root./Covar/gcta_train_non_nci_AHEI11.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
  RUN;  
  
  *****************;
  * TEST.        *; 
  *****************;
  data UKB_test_env (keep='#FID'n IID AHEI2010_TOTAL_SCORE);
  retain '#FID'n IID AHEI2010_TOTAL_SCORE;
  set UKB_test;
   IID=eid;
  run;
  *10000 observations and 3 variables.;
  
  * output environment for GCTA;
  PROC EXPORT DATA= WORK.UKB_test_env
	            OUTFILE= "&root./Covar/gcta_env_test.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
  RUN;

  **************************************************************************;
  *** 3.5 GCTA categorical covariate: Energy reporter status have been dropped***;
  **************************************************************************;	
  proc contents data=UKB_train out=content noprint;run;
  
  *****************;
  * TRAIN.        *; 
  *****************;
  data UKB_train_covar_cat (keep='#FID'n IID sex_char genotyping_batch IPAQ_full);
  retain '#FID'n IID sex_char genotyping_batch IPAQ_full;
  set UKB_train;
   IID=eid;
  run;
  * 135500 observations and 4 variables.;

   PROC EXPORT DATA= WORK.UKB_train_covar_cat
	            OUTFILE= "&root./Covar/gcta_covar_cat_train.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
   RUN;
  
  *****************;
  * TEST.         *; 
  *****************;
  data UKB_test_covar_cat (keep='#FID'n IID sex_char genotyping_batch IPAQ_full);
  retain '#FID'n IID sex_char genotyping_batch IPAQ_full;
  set UKB_test;
   IID=eid;
  run;
  * 10000 observations and 4 variables.;

   PROC EXPORT DATA= WORK.UKB_test_covar_cat
	            OUTFILE= "&root./Covar/gcta_covar_cat_test.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
   RUN; 
   
  **************************************************************************;
  *** 3.6 CGTA continuous covariate                                      ***;
  **************************************************************************;	
  
  *****************;
  * TRAIN.        *; 
  *****************;
  data UKB_train_covar_q (keep='#FID'n IID age PC1-PC10 avg_AHEI_KCAL);
  retain '#FID'n IID age PC1-PC10 avg_AHEI_KCAL;
  set UKB_train;
   IID=eid;
  run;
  * 135500 observations and 14 variables.;

   PROC EXPORT DATA= WORK.UKB_train_covar_q
	            OUTFILE= "&root./Covar/gcta_qcovar_train.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
   RUN;
   
  ********************************************************************************************;
  * TRAIN: Dropping energy for Transfat (#10) and PUFA (#11) as they are already in % energy *; 
  ********************************************************************************************;
  data UKB_train_covar_q_noE (keep='#FID'n IID age PC1-PC10);
  retain '#FID'n IID age PC1-PC10;
  set UKB_train;
   IID=eid;
  run;
  * 135500 observations and 14 variables.;

   PROC EXPORT DATA= WORK.UKB_train_covar_q_noE
	            OUTFILE= "&root./Covar/gcta_qcovar_train_noE.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
   RUN;
  
  *****************;
  * TEST.        *; 
  *****************;
  data UKB_test_covar_q (keep='#FID'n IID age PC1-PC10 avg_AHEI_KCAL );
  retain '#FID'n IID age PC1-PC10 avg_AHEI_KCAL;
  set UKB_test;
   IID=eid;
  run;  
  *10000 observations and 14 variables. ;

  PROC EXPORT DATA= WORK.UKB_test_covar_q
	            OUTFILE= "&root./Covar/gcta_qcovar_test.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=NO;
   RUN;
   
  **************************************************************************;
  *** 3.7 Keep AHEI and covariate and save it in a datafile - FOR PLINK  ***;
  **************************************************************************;	
  proc contents data=UKB_train out=content noprint;run;
  
  *****************;
  * TRAIN.        *; 
  *****************;
  data UKB_train_covar (keep='#FID'n IID AHEI2010_TOTAL_SCORE age sex_char genotyping_batch PC1-PC10 avg_AHEI_KCAL IPAQ_full Ereporter);
  retain '#FID'n IID AHEI2010_TOTAL_SCORE age sex_char genotyping_batch PC1-PC10 avg_AHEI_KCAL IPAQ_full Ereporter;
  set UKB_train;
   IID=eid;
  run;
  * 139500 observations and 19 variables.;

   PROC EXPORT DATA= WORK.UKB_train_covar
	            OUTFILE= "&root./Covar/UKB_covar_train.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=YES;
   RUN;
  
  *****************;
  * TEST.        *; 
  *****************;
  data UKB_test_covar (keep='#FID'n IID AHEI2010_TOTAL_SCORE age sex_char genotyping_batch PC1-PC10 avg_AHEI_KCAL IPAQ_full Ereporter);
  retain '#FID'n IID AHEI2010_TOTAL_SCORE age sex_char genotyping_batch PC1-PC10 avg_AHEI_KCAL IPAQ_full Ereporter;
  set UKB_test;
   IID=eid;
  run;  
  *6000 observations and 19 variables. ;

  PROC EXPORT DATA= WORK.UKB_test_covar
	            OUTFILE= "&root./Covar/UKB_covar_test.txt"
	            DBMS=DLM REPLACE;
	     PUTNAMES=YES;
   RUN;
  
  **************************************************************************;
  *** 3.5 Summary statistics comparison.                                 ***;
  **************************************************************************;	  
  
 ods excel file="&root./summary_stat/train_test_summary_stat.xlsx" options(sheet_name="Summary Statistics");

  	proc means data=UKB_train n min median mean max std;
	var age PC: AHEI2010_TOTAL_SCORE avg_: ahei_transfat: adj_nb_recall BMI;
	run;
   
     proc means data=UKB_test;
	  var  age PC: AHEI2010_TOTAL_SCORE avg_: ahei_transfat: adj_nb_recall BMI;
	  run;
	  
ods excel options(sheet_name="Frequency");	 
	  proc freq data=UKB_train;
	  table IPAQ_full sex_char genotyping_batch adj_nb_recall;
	  run;

  
    proc freq data=UKB_test;
	  table IPAQ_full  sex_char genotyping_batch adj_nb_recall;
	  run;
ods excel close;
	
	 proc univariate data=UKB_train;
    var AHEI2010_TOTAL_SCORE avg_: ;
    histogram AHEI2010_TOTAL_SCORE avg_:/normal;
    run;
    proc univariate data=UKB_test;
    var AHEI2010_TOTAL_SCORE avg_: ;
    histogram AHEI2010_TOTAL_SCORE avg_:/normal;
    run;
    
    * conduct comparison test: t-test, wilcoxin;
    data combined;
    set UKB_train (keep=age PC: AHEI2010_TOTAL_SCORE avg_: ahei_transfat: adj_nb_recall BMI IPAQ_full sex_char genotyping_batch adj_nb_recall in=a) 
    	UKB_test (keep=age PC: AHEI2010_TOTAL_SCORE avg_: ahei_transfat: adj_nb_recall BMI IPAQ_full sex_char genotyping_batch adj_nb_recall in=b);
    group = (b = 1); /* Assign group 0 for dataset1 and group 1 for dataset2 */
	run;
	proc freq data=combined;
	table group;
	run;
	
	proc ttest data=combined;
    class group; /* Grouping variable (0 = dataset1, 1 = dataset2) */
    var age AHEI2010_TOTAL_SCORE avg_: adj_nb_recall BMI; /* List of continuous variables to test */
	run;
	
	proc npar1way data=combined wilcoxon;
	    class group; /* Grouping variable (e.g., 0 and 1) */
 		  var age AHEI2010_TOTAL_SCORE avg_: adj_nb_recall BMI; /* List of continuous variables to test */
	run;
	
	
	*chi square test;
	%macro chi_square(vars);
	    %let i = 1;
	    %do %while (%scan(&vars, &i) ne );
	        %let var = %scan(&vars, &i);
	        proc freq data=combined;
	            tables group*&var / chisq;
	        run;
	        %let i = %eval(&i + 1);
	    %end;
	%mend;
	
	/* List of categorical variables */
	%let cat_vars = IPAQ_full  sex_char genotyping_batch adj_nb_recall;
	
	/* Run macro */
	%chi_square(&cat_vars);
	