/**********************************************************************
*   PRODUCT:   SAS
*   VERSION:   SAS 9.4
*   CREATOR:   HH
*			   Code adapted from Brassard et al. Am J Clin Nutr 2022
*			   https://github.com/didierbrassard/hefi2019_cvd
*   DATE:      14AUG24
*   GOAL:      Estimate usual intake of AHEI-2010 components in the discovery
*              sample (n=135,500) with the NCI multivariate MCMC method
***********************************************************************/
* chekc ram size;
proc options option=memsize;run;

/* Indicate location of files (case sensitive) */
	%global path ;
	%let path=/path/to/NCI_project;   /* contains data/, outlib/ and macros/ */
	%let codedir=/path/to/GWIS-diet-quality-BMI;   /* this repository */
	/* Download the NCI multivariate macros (v2.1) into &path./macros/ from:
	   https://epi.grants.cancer.gov/diet/usualintakes/macros_multiple.html */

 /*************************************************************************/
 /*                                                                       */
 /* GENERAL: SET LIBRARIES AND INCLUDE MACROS                             */
 /*                                                                       */
 /*************************************************************************/


/* National Cancer Institute (NCI) macros */
	/* boxcox svy */ %include "&path./macros/boxcox_survey.macro.v1.2.sas";
	/* std boxcox */ %include "&path./macros/std_cov_boxcox24hr_conday_minamt_macro_v2.0.sas";
	/* multi MCMC */ %include "&path./macros/multivar_mcmc_macro_v2.1.sas";
	/* multi dist */ %include "&path./macros/multivar_distrib_macro_v2.1.sas";
	
	/* Available at: https://prevention.cancer.gov/research-groups/biometry/measurement-error-impact/software-measurement-error/several-regularly-consumed-or-0 */
	
/* AHEI-2010 scoring algorithm macro */
	/* AHEI-2010 */ /*%include "&path./macros/0_AHEI2010_macro.sas"; */
	
	*** Input data library ***;
	libname inlib "&path./data";
	
	*** Output data library ***;
	libname outlib "&path./outlib";
	
 /*************************************************************************/
 /*                                                                       */
 /* PRE NCI STEP: PREPARE DATA SETS NEEDED FOR MULTIVARIATE METHOD        */
 /*                                                                       */
 /*************************************************************************/

	**********************************************************************************;
	* load pre-processed dataset including AHEI component and AHEI dietary component  ;
	**********************************************************************************;
	data pre_NCI;
		set inlib.pre_nci_train;
	run;

	**************************************************;
	* Dummy coding of categorical variables           ;
	**************************************************;
		OPTIONS VALIDVARNAME = V7;
		/*generate dummy variables is using PROC GLMSELECT */
		/* 1. add a fake response variable */
		data AddFakeY / view=AddFakeY;
		set pre_NCI;
		_Y = 0;
			* create a categorical variable for sex;
			if sex = 0 then sex_char = "female";
			else sex_char = "male";
		run;
		 
		/* 2. Create the dummy variables as a GLM design matrix. Include the original variables, if desired */
		proc glmselect data=AddFakeY NOPRINT outdesign(addinputvars)=_pre_NCI(drop=_Y);
		   class      sex_char genotyping_batch IPAQ_full ;   /* list the categorical variables here */
		   model _Y = sex_char genotyping_batch IPAQ_full  /  noint selection=none;
		run;
		/*tester:*/
/*		 		proc freq data=_pre_nci;  */
/*		 		table sex_char: genotyping_batch: IPAQ_full:; */
/*		 		run; */
		
		* _toy_pre_NCI dataset contain AHEI component variables and dummy coded covariate. This dataset is 
									   ready for further NCI steps. ;


	**************************************************;
	* Raname AHEI-2010 component variables to 
	* shorten length of variable names and facilitate
	* reading the code 
	**************************************************;		
		%macro remove_str(Dataset, str);
		
		    proc contents noprint
		        data=work.&dataset (keep=&str.:) out=sjm_tmp(keep=NAME);
		    run;
		
		    data sjm_tmp2 ;
		        set sjm_tmp;
		        help= tranwrd(NAME, "&str.", '');
		        foobar=cats(name, '=',help);
		    run;
		
		    proc sql noprint;
		        select foobar into :sjm_list separated by ' ' from sjm_tmp2;
		    quit;
		
		    proc datasets library = work nolist;
		       modify &dataset;
		       rename &sjm_list;
		    quit;
		
		    proc datasets library=work noprint;  
		        delete sjm_tmp sjm_tmp2 ;  
		    run;
		
		%mend;
		
		%remove_str(_pre_NCI, adj_AHEI_); * first remove all adj_AHEI_ prefix;
		%remove_str(_pre_NCI, AHEI_); * then remove all AHEI_ prefix;
		
	**************************************************;
	* Update the ending of variable name to correspond
	* to proper days of 24h recall 
	* i.e. if kcal_0 -> kcal_1
	*		  na_2 -> na_3
	**************************************************;	
	proc contents data=_pre_NCI out=_content (keep=NAME); run;
	
	data _content; set _content;
	
	* create a variable with updated suffix;
	if index(name, '_4')>0 then day_update = '_5' ;
	else if index(name, '_3')>0 then day_update = '_4';
	else if index(name, '_2')>0 then day_update = '_3' ;
	else if index(name, '_1')>0 then day_update = '_2' ;
	else if index(name, '_0')>0 then day_update = '_1' ;
	
	if index(name, '_4')>0 then day = 5 ;
	else if index(name, '_3')>0 then day = 4;
	else if index(name, '_2')>0 then day = 3 ;
	else if index(name, '_1')>0 then day = 2 ;
	else if index(name, '_0')>0 then day = 1 ;
	
	* drop variables that are not part of the AHEI component;
	if day_update ne "";
	
	* create variable with prefix;
	item = substr(name,1,length(name)-2);
	
	* create updated variable name;
	new_var = cats(item,day_update);
	run;
	
	proc sort data= _content; by descending day; run;
	
	* define each rename variable;
	proc sql ;
    select cats(name, '=', new_var)
          into :list
          separated by ' '
          from _content;
	quit;
		
	* rename variables;
	proc datasets library = work;
	   modify _pre_NCI;
	   rename &list;
	quit;
	
	*verify if the data renaming was properly done: ;
 	proc means data=_pre_NCI; 
 	var veg: fruit: grain: ssb: ntlgm: meat: transfat: omega3: pufa: kcal: na: alcohol:; 
 	run; 
 	proc means data=pre_NCI; 
 	var adj_AHEI: AHEI:; 
 	run; 
	
/* 	proc contents data=_toy_pre_NCI out=var_list;run; */
/* 	proc freq data=_toy_pre_NCI; */
/* 	table IPAQ_full genotyping:; */
/* 	run; */
	
 /*************************************************************************/
 /*                                                                       */
 /* PRE NCI STEP: CREATE BOOTSTRAP SAMPLES                                */
 /*                                                                       */
 /*************************************************************************/

	data _original;
	retain replicate;
	set _pre_NCI;
	
	* make replicate data id for original sample;
	replicate=0;
	
	keep /* identification: */
		eid replicate
		
		/* 24-h dietary recall specific variables: */

 		veg_1 fruit_1 grain_1 ssb_1 ntlgm_1 meat_1 transfat_1 omega3_1 pufa_1 kcal_1 Na_1 alcohol_1 
		veg_2 fruit_2 grain_2 ssb_2 ntlgm_2 meat_2 transfat_2 omega3_2 pufa_2 kcal_2 Na_2 alcohol_2
		veg_3 fruit_3 grain_3 ssb_3 ntlgm_3 meat_3 transfat_3 omega3_3 pufa_3 kcal_3 Na_3 alcohol_3 
		veg_4 fruit_4 grain_4 ssb_4 ntlgm_4 meat_4 transfat_4 omega3_4 pufa_4 kcal_4 Na_4 alcohol_4 
		veg_5 fruit_5 grain_5 ssb_5 ntlgm_5 meat_5 transfat_5 omega3_5 pufa_5 kcal_5 Na_5 alcohol_5 

		
		/* Covariates, categorical (reference level for each are not kept): */
		/* reference level: sex -> female genotyping array -> Axiom, IPAQ -> moderate */
		sex_char_male 	genotyping_batch_BiLEVE IPAQ_full_low 	IPAQ_full_high

		
		/* Covariates, continuous: */
		age pc1-pc10 avg_AHEI_KCAL
		;
	run;
	
	/* create new subject id variable, note that bootstrap will not be performed */
    data _original;
      set _original;
      by replicate;

      retain replicaterowid;

      if first.replicate then replicaterowid = 1;
      else replicaterowid = replicaterowid + 1;
    run;
    
    **************************************************;
    *** Save the data***;
    **************************************************;

    data inlib.processed_pre_NCI;
      set _original;
    run;
    
 /*************************************************************************/
 /*                                                                       */
 /* PRE NCI STEP: PREPARE DATA SETS NEEDED FOR MULTIVARIATE METHOD        */
 /*                                                                       */
 /*************************************************************************/

	 /*************************************************************************/
	 /*                                                                       */
	 /*                         BOOTSTRAP LOOP START                          */
	 /*     THE FOLLOWING ANALYSES ARE REQUIRED FOR EACH BOOTSTRAP SAMPLE     */
	 /*                                                                       */
	 /*************************************************************************/

	
	/*******************************************************************************/
	/*    Begin analysis for the base data: note that boostrap are not performed   */
	/*******************************************************************************/

	/* Make data with 1-row per subject (needed AFTER NCI) for current replicate, based on original_and_boot data */
	data subj1rec (drop=eid avg_AHEI_KCAL);
	set inlib.processed_pre_NCI (where = (replicate = 0)); * replace &replicnum. with 0;
	* constant1 - used to have an intercept in NCI multivariate models;
	constant1=1;
	run;

	proc sort data=subj1rec;
	by replicaterowid;
	run;

	/* Make data with m-rows per subject where m = number of 24-h recall (needed FOR NCI)*/
	data datamrec (drop= veg_1 fruit_1 grain_1 ssb_1 ntlgm_1 meat_1 transfat_1 omega3_1 pufa_1 kcal_1 Na_1 alcohol_1 
						veg_2 fruit_2 grain_2 ssb_2 ntlgm_2 meat_2 transfat_2 omega3_2 pufa_2 kcal_2 Na_2 alcohol_2
						veg_3 fruit_3 grain_3 ssb_3 ntlgm_3 meat_3 transfat_3 omega3_3 pufa_3 kcal_3 Na_3 alcohol_3 
						veg_4 fruit_4 grain_4 ssb_4 ntlgm_4 meat_4 transfat_4 omega3_4 pufa_4 kcal_4 Na_4 alcohol_4 
						veg_5 fruit_5 grain_5 ssb_5 ntlgm_5 meat_5 transfat_5 omega3_5 pufa_5 kcal_5 Na_5 alcohol_5 
						ith);
		* drop recall-specific names ;
		retain replicate replicaterowid r24_no;
		set subj1rec;
		
		* generic variable names ;
		array foodlist0 (*) veg fruit grain ssb ntlgm meat transfat omega3 pufa kcal na alcohol ;
			
		* assign generic variable names to recall specific variable names ;
		
		* Recall #1: output data if there are no missing values  ;
		if nmiss(of veg_1 fruit_1 grain_1 ssb_1 ntlgm_1 meat_1 transfat_1 omega3_1 
				pufa_1 kcal_1 Na_1 alcohol_1 )=0 then do;
				* change recall-specific to generic variable names;
				array foodlistr1 (*) veg_1 fruit_1 grain_1 ssb_1 ntlgm_1 meat_1 
					transfat_1 omega3_1 pufa_1 kcal_1 Na_1 alcohol_1 ;
	
				do ith=1 to dim(foodlist0);
					foodlist0(ith)=foodlistr1(ith);
					* reads as: for the <ith> dietary constituent, generic name = recall-specific ... ;
				end;
				* sequential recall id ;
				r24_no=1;
				* writes observation for current recall ;
				output;
			end;


		* Recall #2: output data if there are no missing values  ;
		if nmiss(of veg_2 fruit_2 grain_2 ssb_2 ntlgm_2 meat_2 transfat_2 omega3_2 
				pufa_2 kcal_2 Na_2 alcohol_2)=0 then do;
				* change recall-specific to generic variable names;
				array foodlistr2 (*) veg_2 fruit_2 grain_2 ssb_2 ntlgm_2 meat_2 
					transfat_2 omega3_2 pufa_2 kcal_2 Na_2 alcohol_2;
	
				do ith=1 to dim(foodlist0);
					foodlist0(ith)=foodlistr2(ith);
					* reads as: for the <ith> dietary constituent, generic name = recall-specific ... ;
				end;
				* sequential recall id ;
				r24_no=2;
				* writes observation for current recall ;
				output;
			end;
			
		* Recall #3: output data if there are no missing values  ;
		if nmiss(of veg_3 fruit_3 grain_3 ssb_3 ntlgm_3 meat_3 transfat_3 omega3_3 
				pufa_3 kcal_3 Na_3 alcohol_3)=0 then do;
				* change recall-specific to generic variable names;
				array foodlistr3 (*) veg_3 fruit_3 grain_3 ssb_3 ntlgm_3 meat_3
					transfat_3 omega3_3 pufa_3 kcal_3 Na_3 alcohol_3;
	
				do ith=1 to dim(foodlist0);
					foodlist0(ith)=foodlistr3(ith);
					* reads as: for the <ith> dietary constituent, generic name = recall-specific ... ;
				end;
				* sequential recall id ;
				r24_no=3;
				* writes observation for current recall ;
				output;
			end;

		* Recall #4: output data if there are no missing values  ;
		if nmiss(of veg_4 fruit_4 grain_4 ssb_4 ntlgm_4 meat_4 transfat_4 omega3_4
				pufa_4 kcal_4 Na_4 alcohol_4 )=0 then do;
				* change recall-specific to generic variable names;
				array foodlistr4 (*) veg_4 fruit_4 grain_4 ssb_4 ntlgm_4 meat_4 
					transfat_4 omega3_4 pufa_4 kcal_4 Na_4 alcohol_4 ;
	
				do ith=1 to dim(foodlist0);
					foodlist0(ith)=foodlistr4(ith);
					* reads as: for the <ith> dietary constituent, generic name = recall-specific ... ;
				end;
				* sequential recall id ;
				r24_no=4;
				* writes observation for current recall ;
				output;
			end;
			
		* Recall #5: output data if there are no missing values  ;
		if nmiss(of veg_5 fruit_5 grain_5 ssb_5 ntlgm_5 meat_5 transfat_5 omega3_5 
				pufa_5 kcal_5 Na_5 alcohol_5 )=0 then do;
				* change recall-specific to generic variable names;
				array foodlistr5 (*) veg_5 fruit_5 grain_5 ssb_5 ntlgm_5 meat_5 
					transfat_5 omega3_5 pufa_5 kcal_5 Na_5 alcohol_5 ;
	
				do ith=1 to dim(foodlist0);
					foodlist0(ith)=foodlistr5(ith);
					* reads as: for the <ith> dietary constituent, generic name = recall-specific ... ;
				end;
				* sequential recall id ;
				r24_no=5;
				* writes observation for current recall ;
				output;
			end;
	run;
	* 297707 observations;
	proc sort data=datamrec;
		by replicaterowid ;
	run;

 /*************************************************************************/
 /*                                                                       */
 /* PRE NCI STEP: GET MIN AMOUNT AND FIND BEST BOX-COX TRANSFORMATIONS    */
 /*                                                                       */
 /*************************************************************************/

	/* Output data from the first 24-h dietary recall completed only, save in Inboxcox */
	proc sort data = datamrec nodupkey out=inboxcox;
		by replicaterowid ;
	run;
	*135500 observation;

	/* make a list of covariates for consistency: including all covariates in GWEIS model */
	%let covars  = age pc1 pc2 pc3 pc4 pc5 pc6 pc7 pc8 pc9 pc10
				   sex_char_male genotyping_batch_BiLEVE IPAQ_full_low IPAQ_full_high;
		
	/* ensure that the macro variable <best_lambda> is available outside the <boxcox_survey> macro */
	%global best_lambda ;

	/*******************************************************************************/
	/*** Dietary constituents #1 - grain (whole grain): min. amount and lambda   ***/
	/*******************************************************************************/
	
	/* 1) Get minimum non-zero consumption amount */
	proc means data=datamrec min noprint;
	var grain ;
	where grain > 0;
	output out=_min1(keep=minamount) min=minamount ;
	run;
	
	data _min1;
	set _min1;
	minamount=minamount/2;
	tran_paramindex=1;
	length varname $ 32;
	varname="grain";
	run;
	
	data _temp1;
	set inboxcox(keep=replicaterowid grain &covars. );
	if (grain > 0) then output;
	run;
	
	/* 2) Call the <boxcox_survey> macro to find best normal transformation */
	options nonotes nosource;	
	%boxcox_survey(
	 data    = _temp1, 
	 subject = replicaterowid, 
	 var     = grain,  
	 covars  = &covars.,  
	 weight  = ,  
	 print   = N, 
	 plot    = N, 
	 ntitle  = 4 ); 
	options notes source;
	
	/* 3) Save <best_lambda> macro variable from boxcox_survey for current dietary constituent */
	data _x1;
	length varname $ 32;
	tran_lambda=&best_lambda ; * = macro variable reference ;
	* tran_lambda=0.15; * = value of macro variable for replicate=0 ;
	tran_paramindex=1;
	varname="grain";
	run;
	
	/* note: steps 1-3 are repeated for all other dietary constituents of the HEFI-2019 below */
	
	/**********************************************************************************************************/
	/*** Dietary constituents #2 - ssb (sugar sweetened beverage and juice): min. amount and lambda         ***/
	/**********************************************************************************************************/
	
	/* 1) Get minimum non-zero consumption amount */
	proc means data=datamrec min noprint;
	var ssb ;
	where ssb > 0;
	output out=_min2(keep=minamount) min=minamount ;
	run;
	
	data _min2;
	set _min2;
	minamount=minamount/2;
	tran_paramindex=2;
	length varname $ 32;
	varname="ssb";
	run;
	
	data _temp2;
	set inboxcox(keep=replicaterowid ssb &covars.);
	if (ssb > 0) then output;
	run;
	
	/* 2) Call the <boxcox_survey> macro to find best normal transformation */
	options nonotes nosource;
	%boxcox_survey(
	 data    = _temp2, 
	 subject = replicaterowid, 
	 var     = ssb,  
	 covars  = &covars.,  
	 weight  = ,  
	 print   = N, 
	 plot    = N, 
	 ntitle  = 4 ); 
	options notes source;
	
	/* 3) Save <best_lambda> macro variable from boxcox_survey for current dietary constituent */
	data _x2;
	length varname $ 32;
	tran_lambda=&best_lambda ; * = macro variable reference ;
	*tran_lambda=0; * = value of macro variable for replicate=0 ;
	tran_paramindex=2;
	varname="ssb";
	run;
	
	
	/*****************************************************************************************/
	/*** Dietary constituents #3 - ntlgm (nuts and legume): min. amount and lambda         ***/
	/*****************************************************************************************/
	
	/* 1) Get minimum non-zero consumption amount */
	proc means data=datamrec min noprint;
	var ntlgm ;
	where ntlgm > 0;
	output out=_min3(keep=minamount) min=minamount ;
	run;
	
	
	data _min3;
	set _min3;
	minamount=minamount/2;
	tran_paramindex=3;
	length varname $ 32;
	varname="ntlgm";
	run;
	
	data _temp3;
	set inboxcox(keep=replicaterowid ntlgm &covars.);
	if (ntlgm > 0) then output;
	run;
	
	/* 2) Call the <boxcox_survey> macro to find best normal transformation */
	options nonotes nosource;
	%boxcox_survey(
	 data    = _temp3, 
	 subject = replicaterowid, 
	 var     = ntlgm,  
	 covars  = &covars.,  
	 weight  = ,  
	 print   = N, 
	 plot    = N, 
	 ntitle  = 4 ); 
	options notes source;
	
	/* 3) Save <best_lambda> macro variable from boxcox_survey for current dietary constituent */	
	data _x3;
	length varname $ 32;
	tran_lambda=&best_lambda ; * = macro variable reference ;
	*tran_lambda=0.08; * = value of macro variable for replicate=0 ;
	tran_paramindex=3;
	varname="ntlgm";
	run;
	
	
	/********************************************************************************************************************/
	/*** Dietary constituents #4 - meat (red and processed meat): min. amount and lambda                              ***/
	/********************************************************************************************************************/
	
	/* 1) Get minimum non-zero consumption amount */
	proc means data=datamrec min noprint;
	var meat ;
	where meat > 0;
	output out=_min4(keep=minamount) min=minamount ;
	run;
	
	
	data _min4;
	set _min4;
	minamount=minamount/2;
	tran_paramindex=4;
	length varname $ 32;
	varname="meat";
	run;
	
	data _temp4;
	set inboxcox(keep=replicaterowid meat &covars.);
	if (meat > 0) then output;
	run;
	
	/* 2) Call the <boxcox_survey> macro to find best normal transformation */
	options nonotes nosource;
	%boxcox_survey(
	 data    = _temp4, 
	 subject = replicaterowid, 
	 var     = meat,  
	 covars  = &covars.,  
	 weight  = ,  
	 print   = N, 
	 plot    = N, 
	 ntitle  = 4 ); 
	options notes source;
	
	/* 3) Save <best_lambda> macro variable from boxcox_survey for current dietary constituent */	
	data _x4;
	length varname $ 32;
	tran_lambda=&best_lambda ; * = macro variable reference ;
	*tran_lambda=0;* = value of macro variable for replicate=0 ;
	tran_paramindex=4;
	varname="meat";
	run;
	
	/*****************************************************************************************/
	/*** Dietary constituents #5 - alcohol : min. amount and lambda                        ***/
	/*****************************************************************************************/
	
	/* 1) Get minimum non-zero consumption amount */
	proc means data=datamrec min noprint;
	var alcohol ;
	where alcohol > 0;
	output out=_min5(keep=minamount) min=minamount ;
	run;
	
	data _min5;
	set _min5;
	minamount=minamount/2;
	tran_paramindex=5;
	length varname $ 32;
	varname="alcohol";
	run;
	
	data _temp5;
	set inboxcox(keep=replicaterowid alcohol &covars.);
	if (alcohol > 0) then output;
	run;
	
	/* 2) Call the <boxcox_survey> macro to find best normal transformation */
	options nonotes nosource;
	%boxcox_survey(
	 data    = _temp5, 
	 subject = replicaterowid, 
	 var     = alcohol,  
	 covars  = &covars.,  
	 weight  = ,  
	 print   = N, 
	 plot    = N, 
	 ntitle  = 4 ); 
	options notes source;
	
	/* 3) Save <best_lambda> macro variable from boxcox_survey for current dietary constituent */	
	data _x5;
	length varname $ 32;
	tran_lambda=&best_lambda ; * = macro variable reference ;
	*tran_lambda=0.13;* = value of macro variable for replicate=0 ;
	tran_paramindex=5;
	varname="alcohol";
	run;
	
	
	/*********************************************************************************************/
	/*** Dietary constituents #6 - veg (vegetable): min. amount and lambda                     ***/
	/*********************************************************************************************/
	
	/* 1) Get minimum non-zero consumption amount */
	proc means data=datamrec min noprint;
	var veg ;
	where veg > 0;
	output out=_min6(keep=minamount) min=minamount ;
	run;
	
	data _min6;
	set _min6;
	minamount=minamount/2;
	tran_paramindex=6;
	length varname $ 32;
	varname="veg";
	run;
	
	data _temp6;
	set inboxcox(keep=replicaterowid veg &covars.);
	if (veg > 0) then output;
	run;
	
	/* 2) Call the <boxcox_survey> macro to find best normal transformation */
	options nonotes nosource;
	%boxcox_survey(
	 data    = _temp6, 
	 subject = replicaterowid, 
	 var     = veg,  
	 covars  = &covars.,  
	 weight  = ,  
	 print   = N, 
	 plot    = N, 
	 ntitle  = 4 );
	options notes source;

	/* 3) Save <best_lambda> macro variable from boxcox_survey for current dietary constituent */	
	data _x6;
	length varname $ 32;
	tran_lambda=&best_lambda ; * = macro variable reference ;
	*tran_lambda=0.2;* = value of macro variable for replicate=0 ;
	tran_paramindex=6;
	varname="veg";
	run;
	
	
	/****************************************************************************************/
	/*** Dietary constituents #7 - fruit (whole fruit): min. amount and lambda            ***/
	/****************************************************************************************/
	
	/* 1) Get minimum non-zero consumption amount */
	proc means data=datamrec min noprint;
	var fruit ;
	where fruit > 0;
	output out=_min7(keep=minamount) min=minamount ;
	run;
	
	data _min7;
	set _min7;
	minamount=minamount/2;
	tran_paramindex=7;
	length varname $ 32;
	varname="fruit";
	run;
	
	data _temp7;
	set inboxcox(keep=replicaterowid fruit &covars.);
	if (fruit > 0) then output;
	run;
	
	/* 2) Call the <boxcox_survey> macro to find best normal transformation */
	options nonotes nosource;
	%boxcox_survey(
	 data    = _temp7, 
	 subject = replicaterowid, 
	 var     = fruit,  
	 covars  = &covars.,  
	 weight  = ,  
	 print   = N, 
	 plot    = N, 
	 ntitle  = 4 ); 
	options notes source;
		
	/* 3) Save <best_lambda> macro variable from boxcox_survey for current dietary constituent */	
	data _x7;
	length varname $ 32;
	tran_lambda=&best_lambda ; * = macro variable reference ;
	*tran_lambda=0.16;* = value of macro variable for replicate=0 ;
	tran_paramindex=7;
	varname="fruit";
	run;
	
	
	/****************************************************************************/
	/*** Dietary constituents #8 - transfat (in g): min. amount and lambda    ***/
	/****************************************************************************/
	
	/* 1) Get minimum non-zero consumption amount */
	proc means data=datamrec min noprint;
	var transfat ;
	where transfat > 0;
	output out=_min8(keep=minamount) min=minamount ;
	run;
	
	data _min8;
	set _min8;
	minamount=minamount/2;
	tran_paramindex=8;
	length varname $ 32;
	varname="transfat";
	run;
	
	data _temp8;
	set inboxcox(keep=replicaterowid transfat &covars.);
	
	if (transfat > 0) then output;
	run;
	
	/* 2) Call the <boxcox_survey> macro to find best normal transformation */
	options nonotes nosource;
	%boxcox_survey(
	 data    = _temp8, 
	 subject = replicaterowid, 
	 var     = transfat,  
	 covars  = &covars.,  
	 weight  = ,  
	 print   = N, 
	 plot    = N, 
	 ntitle  = 4 );
	options notes source;
	
	/* 3) Save <best_lambda> macro variable from boxcox_survey for current dietary constituent */	
	data _x8;
	length varname $ 32;
	tran_lambda=&best_lambda ; * = macro variable reference ;
	*tran_lambda=0.32;* = value of macro variable for replicate=0 ;
	tran_paramindex=8;
	varname="transfat";
	run;
	
	/*************************************************************************************************/
	/*** Dietary constituents #9 - omega3 (omega3 in g): min. amount and lambda                    ***/
	/*************************************************************************************************/
	
	/* 1) Get minimum non-zero consumption amount */
	proc means data=datamrec min noprint;
	var omega3 ;
	where omega3 > 0;
	output out=_min9(keep=minamount) min=minamount ;
	run;
	
	data _min9;
	set _min9;
	minamount=minamount/2;
	tran_paramindex=9;
	length varname $ 32;
	varname="omega3";
	run;
	
	data _temp9;
	set inboxcox(keep=replicaterowid omega3 &covars.);
	if (omega3 > 0) then output;
	run;
	
	/* 2) Call the <boxcox_survey> macro to find best normal transformation */
	options nonotes nosource;
	%boxcox_survey(
	 data    = _temp9, 
	 subject = replicaterowid, 
	 var     = omega3,  
	 covars  = &covars.,  
	 weight  = ,  
	 print   = N, 
	 plot    = N, 
	 ntitle  = 4 ); 
	options notes source;
	
	/* 3) Save <best_lambda> macro variable from boxcox_survey for current dietary constituent */	
	data _x9;
	length varname $ 32;
	tran_lambda=&best_lambda ; * = macro variable reference ;
	*tran_lambda=0;* = value of macro variable for replicate=0 ;
	tran_paramindex=9;
	varname="omega3";
	run;
	

	/***************************************************************************************************/
	/*** Dietary constituents #10 - pufa (pufa in g, excluding omega 3): min. amount and lambda      ***/
	/***************************************************************************************************/
	
	/* 1) Get minimum non-zero consumption amount */
	proc means data=datamrec min noprint;
	var pufa ;
	where pufa > 0;
	output out=_min10(keep=minamount) min=minamount ;
	run;
	
	data _min10;
	set _min10;
	minamount=minamount/2;
	tran_paramindex=10;
	length varname $ 32;
	varname="pufa";
	run;
	
	data _temp10;
	set inboxcox(keep=replicaterowid pufa &covars.);
	if (pufa > 0) then output;
	run;
	
	/* 2) Call the <boxcox_survey> macro to find best normal transformation */
	options nonotes nosource;
	%boxcox_survey(
	 data    = _temp10, 
	 subject = replicaterowid, 
	 var     = pufa,  
	 covars  = &covars.,  
	 weight  = ,  
	 print   = N, 
	 plot    = N, 
	 ntitle  = 4 ); 
	options notes source;
	
	/* 3) Save <best_lambda> macro variable from boxcox_survey for current dietary constituent */	
	data _x10;
	length varname $ 32;
	tran_lambda=&best_lambda ; * = macro variable reference ;
	*tran_lambda=0.18;* = value of macro variable for replicate=0 ;
	tran_paramindex=10;
	varname="pufa";
	run;
	
	
	/*************************************************************************************/
	/*** Dietary constituents #11 - kcal (energy in kcal): min. amount and lambda      ***/
	/*************************************************************************************/
	
	/* 1) Get minimum non-zero consumption amount */
	proc means data=datamrec min noprint;
	var kcal ;
	where kcal > 0;
	output out=_min11(keep=minamount) min=minamount ;
	run;
	
	data _min11;
	set _min11;
	minamount=minamount/2;
	tran_paramindex=11;
	length varname $ 32;
	varname="kcal";
	run;
	
	data _temp11;
	set inboxcox(keep=replicaterowid kcal &covars.);
	if (kcal > 0) then output;
	run;
	
	/* 2) Call the <boxcox_survey> macro to find best normal transformation */
	options nonotes nosource;
	%boxcox_survey(
	 data    = _temp11, 
	 subject = replicaterowid, 
	 var     = kcal,  
	 covars  = &covars.,  
	 weight  = ,  
	 print   = N, 
	 plot    = N, 
	 ntitle  = 4 ); 
	options notes source;
	
	/* 3) Save <best_lambda> macro variable from boxcox_survey for current dietary constituent */	
	data _x11;
	length varname $ 32;
	tran_lambda=&best_lambda ; * = macro variable reference ;
	*tran_lambda=0.21;* = value of macro variable for replicate=0 ;
	tran_paramindex=11;
	varname="kcal";
	run;
	
	
	
	/*********************************************************************************/
	/*** Dietary constituents #12 - na (sodium in mg): min. amount and lambda      ***/
	/*********************************************************************************/
	/* 1) Get minimum non-zero consumption amount */
	proc means data=datamrec min noprint;
	var na ;
	where na > 0;
	output out=_min12(keep=minamount) min=minamount ;
	run;
	
	data _min12;
	set _min12;
	minamount=minamount/2;
	tran_paramindex=12;
	length varname $ 32;
	varname="na";
	run;
	
	data _temp12;
	set inboxcox(keep=replicaterowid na &covars.);
	
	if (na > 0) then output;
	run;
	
	/* 2) Call the <boxcox_survey> macro to find best normal transformation */
	options nonotes nosource;
	%boxcox_survey(
	 data    = _temp12, 
	 subject = replicaterowid, 
	 var     = na,  
	 covars  = &covars.,  
	 weight  = ,  
	 print   = N, 
	 plot    = N, 
	 ntitle  = 4 ); 
	options notes source;
	
	/* 3) Save <best_lambda> macro variable from boxcox_survey for current dietary constituent */	
	data _x12;
	length varname $ 32;
	tran_lambda=&best_lambda ; * = macro variable reference ;
	*tran_lambda=0.15;* = value of macro variable for replicate=0 ;
	tran_paramindex=12;
	varname="na";
	run;
	

 /*****************************************************************/
 /*** Final step: Append data sets of all dietary constituents  ***/
 /*****************************************************************/
	
	data work.xlambdas_rep0; * replaced &replicnum. with 0;
	set _x1-_x12;
	run;
	
	data work.xminamount_rep0;
	set _min1-_min12;
	label minamount= "Min. non zero amount divided by 2";
	run;


 /*************************************************************************/
 /*                                                                       */
 /* PRE NCI STEP: STANDARDIZE DATA <std_cov_boxcox24hr_conday_minamt>     */
 /*                                                                       */
 /*************************************************************************/

	/* Call the <std_cov_boxcox24hr_conday_minamt> macro with <xlambdas_rep&replicnum.> and <xminamount_rep&replicnum.> as inputs */
	%std_cov_boxcox24hr_conday_minamt(
	 data                       = datamrec, 
	 prestand_continuous_covars = age pc1 pc2 pc3 pc4 pc5 pc6 pc7 pc8 pc9 pc10 , 
	 rec24hr_epis_vars          = grain ssb ntlgm meat alcohol, 
	 rec24hr_daily_vars         = veg fruit transfat omega3 pufa kcal na , 
	 boxcox_tran_lambda_data    = xlambdas_rep0,  /*replaced &replicnum. with 0*/
	 minamount_data             = xminamount_rep0,  /*replaced &replicnum. with 0*/
	 print                      = y, 
	 titles                     = 3 ); 
	 

	/* note: contivuous covariates in <prestand_continuous_covars> are standardized and renamed as std_<covar> */

 /*************************************************************************/
 /*                                                                       */
 /* NCI PART 1: Fit the multivariate meas. error model (MULTIVAR_MCMC)    */
 /*                                                                       */
 /*************************************************************************/

   /* Transfer SAS log to file */
	filename UILOG "&path./log/nci_part2.log";
	proc printto log = UILOG; run;
	
	/* Print contextual information to log */
	%put # Started on: &sysdate9 (&systime) ;
	%put # Current analysis is for base data;
	
	
	/* note: multivar_mcmc may take 24 to 48h to complete */
options NOTHREADS;
	%multivar_mcmc(
	 data                        = stdcov_stdbc24hr_conday_out, 
	 subject                     = replicaterowid, 
	 weight_var                  =  , 
	 repeat                      = r24_no, 
	 conday_epis_vars            = conday_grain  conday_ssb  conday_ntlgm  conday_meat conday_alcohol, 
	 gst_rec24hr_epis_vars       = stdbc_grain  stdbc_ssb  stdbc_ntlgm  stdbc_meat stdbc_alcohol, 
	 gst_rec24hr_daily_vars      = stdbc_veg  stdbc_fruit  stdbc_transfat  stdbc_omega3  stdbc_pufa  stdbc_kcal  stdbc_na , 
	 covars_epis_prob            = constant1 sex_char_male genotyping_batch_BiLEVE IPAQ_full_low IPAQ_full_high
								   std_age std_pc1 std_pc2 std_pc3 std_pc4 std_pc5 std_pc6 std_pc7 
								   std_pc8 std_pc9 std_pc10  ,								   
	 covars_epis_amt             = constant1 sex_char_male genotyping_batch_BiLEVE IPAQ_full_low IPAQ_full_high
								   std_age std_pc1 std_pc2 std_pc3 std_pc4 std_pc5 std_pc6 std_pc7 
								   std_pc8 std_pc9 std_pc10  , 
	 covars_daily_amt            = constant1 sex_char_male genotyping_batch_BiLEVE IPAQ_full_low IPAQ_full_high
								   std_age std_pc1 std_pc2 std_pc3 std_pc4 std_pc5 std_pc6 std_pc7 
								   std_pc8 std_pc9 std_pc10  , 
	 nev_consumers_epis1         = , 
	 covars_prob_consumer_epis1  = , 
	 set_seed_mcmc               = 91663249,  /* randomly generated 8 digit seed */ 
	 set_number_mcmc_iterations  = 2500, 
	 set_number_burn_iterations  = 500, 
	 set_thin                    = 10, 
	 prior_sigmau_mean_data      = , 
	 sigmau_constant             = , 
	 gen_inverse                 = , 
	 print                       = y, 
	 titles                      = 3, 
	 std_print_store             = y, 
	 notes_print                 = y, 
	 out_lib                     = outlib,  /*replace &outlib. with baselib */
	 out_store_label             = mcmc_rep0, /* replace &replicnum. with 0 */
	 out_save_label_max5char     = _r0,  /* replace &replicnum. with 0 */
	 set_number_saved_out_data   = , 
	 save_mcmc_u_out_data        = , 
	 set_number_post_mcmc_u_out  = 1000,
	 traceplots_method1_gpath    = , 
	 traceplots_method2_file_pdf = epi_trace_rep0.pdf,  /* replace &replicnum. with 0 */
	 optional_iml_store_data     = backtran_out, 
	 optional_iml_store_names    = constant1 sex_char_male genotyping_batch_BiLEVE IPAQ_full_low IPAQ_full_high
								   std_age std_pc1 std_pc2 std_pc3 std_pc4 std_pc5 std_pc6 std_pc7 
								   std_pc8 std_pc9 std_pc10 
								   tran_paramindex tran_lambda tran_center tran_scale minamount 
	 ); 
quit;
options THREADS;

	 /* save transformation and min. amount of dietary constituents */
	 data outlib.backtran_out0;
	 set backtran_out;
	 run;

 /*************************************************************************/
 /*                                                                       */
 /* NCI PART 2: Simulation of pseudo-individuals (MULTIVAR_DISTRIB)       */
 /*             MACRO start here for coding efficiency                    */
 /*************************************************************************/
	/* note: the simulation data is divided in 5 subsets to lower
		memory requirements (200 simulations per subset). The number of simulations must
		be consistent with the value of <set_number_post_mcmc_u_out> in
		the multivar_mcmc macro (i.e., 1000 in the present code). */
%MACRO NCI_Part2;	
	%let num_subsets_monte_carlo_distrib = 5;
    %let subset_number_post_mcmc_u_out = 200;

	/* begin subset loop */
	%do subset_monte_carlo_distrib = 1 %to &num_subsets_monte_carlo_distrib;

	/* create seed for current subset */
	%let loopseed_distrib = %eval(89009890 + (0 * 10000) + (&subset_monte_carlo_distrib * 111));
	
	/*  Handling subset # <subset_monte_carlo_distrib> / 5 */
	data outlib.subset_r0;
		set outlib.multivar_post_mcmc_u_out_r0;
	* keep only pseudo-individuals of current subset;
	if (&subset_number_post_mcmc_u_out * (&subset_monte_carlo_distrib - 1)) < iteration <= (&subset_number_post_mcmc_u_out * &subset_monte_carlo_distrib);
	iteration = iteration - (&subset_number_post_mcmc_u_out * (&subset_monte_carlo_distrib - 1));
	run;

	 %multivar_distrib(
	 multivar_mcmc_out_lib           = outlib,  /*replace &outlib. with baselib */
	 multivar_mcmc_out_store_label   = mcmc_rep0,  /*replace &replicnum with 0*/
	 t_weightavg_covariates_list1    = constant1 sex_char_male genotyping_batch_BiLEVE IPAQ_full_low IPAQ_full_high
								 	   std_age std_pc1 std_pc2 std_pc3 std_pc4 std_pc5 std_pc6 std_pc7 
								  	   std_pc8 std_pc9 std_pc10 ,  
	 t_weightavg_covariates_list2    = , 
	 set_value_for_weight_cov_list1  = , 
	 set_value_for_weight_cov_list2  = , 
	 nev_consumers_epis1             = , 
	 covars_prob_consumer_epis1      = , 
	 optional_input_data             = subj1rec , 
	 optional_input_data_var_list    = replicaterowid constant1 sex_char_male genotyping_batch_BiLEVE IPAQ_full_low IPAQ_full_high
								 	   age pc1 pc2 pc3 pc4 pc5 pc6 pc7 
								  	   pc8 pc9 pc10  , 
	 optional_input_mcmc_u_out_data  = subset_r0, /*replace &replicnum with 0*/
	 additional_output_var_list      =  , 
	 additional_output_subject_var   = replicaterowid , 
	 output_mcmc_weight_var          = y  , 
	 set_seed_distrib                = &loopseed_distrib, 
	 set_number_monte_carlo_rand_obs = ,  
	 print                           = y 
	 ); 

	 /*Save current subset (i.e., pseudo-individuals data) */
	data outlib.allsubsets_mc_t_distrib0;
	%if (&subset_monte_carlo_distrib = 1) %then %do;
		set mc_t_distrib_out;
	%end;
 	%else %do;
		set outlib.allsubsets_mc_t_distrib0 mc_t_distrib_out;
	%end;
	run;

    %end; /* end of monte carlo simulation subset loop */
	 
%MEND NCI_Part2;
%NCI_Part2;

	 data outlib.allsubsets_mc_t_distrib0; /*replace &outlib. with baselib */ /*replace &replicnum with 0*/
		set mc_t_distrib_out;
	run;

/* end of monte carlo simulation on the original sample step, with no boostrap step followed */

	data usintake_mc_t0(drop=mc_t1-mc_t12 i mc_prob: mc_amount: );
	set outlib.allsubsets_mc_t_distrib0;
	* Assign original variable names to the output from the MULTIVAR_DISTRIB macro ;
	array outmc (*) mc_t1-mc_t12 ;
	array clean (*) grain ssb ntlgm meat alcohol veg fruit transfat omega3 pufa kcal na;
	do i=1 to dim(outmc);
		clean(i)=outmc(i);
	end;
	run; /* end of monte carlo simulation on the original sample step, with no boostrap step followed */


 /*************************************************************************/
 /*                                                                       */
 /* POST NCI STEP: Format output data from MULTIVAR_DISTRIB               */
 /*                                                                       */
 /*************************************************************************/

	data usintake_mc_t0(drop=mc_t1-mc_t12 i mc_prob: mc_amount: );
	set outlib.allsubsets_mc_t_distrib_out;
	* Assign original variable names to the output from the MULTIVAR_DISTRIB macro ;
	array outmc (*) mc_t1-mc_t12 ;
	array clean (*) grain ssb ntlgm meat alcohol veg fruit transfat omega3 pufa kcal na;
	do i=1 to dim(outmc);
		clean(i)=outmc(i);
	end;
	run;


proc means data=usintake_mc_t0 min median max;
var grain ssb ntlgm meat alcohol veg fruit transfat omega3 pufa kcal na;
run;
