/**********************************************************************
*   PRODUCT:     SAS
*   VERSION:     SAS 9.4
*   CREATOR:     HH
*   DATE:        26NOV24
*   MAIN GOAL:   ROUND 2 Single SNP analysis from independent SNPs (clump 1e-3) 
*				  that interact with AHEI on BMI.
*				 These SNPs were not analyzed in the first round due to long variable names.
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

	*************************************************
	*** A. Import SNP DATA: containing 479 independent SNP that were not 
	***		analyzed in round 1 analysis and passing suggestive threshold for AHEIxSNP on BMI
	*************************************************;
		
	proc import datafile="&root./PRS/1e3/train_data/train_indep_1e3_ahei_round2_ra_noNA.txt"
	    out=r2_train_data
	    dbms=dlm
	    replace;
	    delimiter='09'x; 
	run;

	data temp (Drop=fid iid pat mat sex phenotype); set r2_train_data; run;
	proc contents data=temp out=snp_id noprint; run;
	proc delete data=temp;run;
	
	
	/* import snp indicating SNPs that were missed */
	libname ss "&root./PRS/1e3/1e3_simple_slope";
	data missing_snp (drop=name); set ss.missing_snp;run;
	* snp number = 385;
	
	data snp_id (keep=name trimed_name); set snp_id;
		 /* Truncate to 20 characters for merging purpose*/
  		 trimed_name = substr(name, 1, 20);
	run;	
	*snp number = 379;
	
	proc sql;
	   create table snp_seletion as
	   select a.*, b.*
	   from snp_id as a
	   left join missing_snp as b
	   on a.trimed_name = b.trim_name;
	quit;
	* remove duplicated rsid;
	proc sort data=snp_seletion nodupkey;
	   by name;
	run;
	* nb of snp = 379;

	*************************************************
	*** B. Merge SNP and COVAR data
	***		analyzed in round 1 analysis and passing suggestive threshold for AHEIxSNP on BMI
	*************************************************;
	OPTION mprint;
	Libname DB "&root./Covar/data";
	
	data UKB (drop=pc11-pc15); set db.UKB_train_clean_woSNP; run;
	* drop pc11 to pc15 since only the first 10 pcs were included in the GCTA GWEIS;
	
	proc freq data=UKB;
	table SEX_CHAR genotyping_batch;
	run;
	*Female: n=73413;	
	data r2_train_data (rename=(FID=EID) drop=iid mat pat phenotype);
		set r2_train_data;
	run;
		
	proc sort data=r2_train_data; by eid; run;
	proc sort data=UKB; by eid; run;
	data TRAIN_SS_analysis_R2;
		merge UKB r2_train_data;
		by eid;
	run;
	* n = 135500 observations and 399 variables;
	
	***********************************************************
	***
	*** C.R2 Creating SNP Arrays
	***
	***********************************************************;	
	
	*creta array SNP_list containing column name of SNP that need to re-ran based on percentile;
	*pctl5;
	data snp_pctl5; set snp_seletion;
	if miss_pctl5 = 1;
	run;
/* 	proc sql noprint;                                          */
/* 		select trim(left(NAME)) */
/* 		       into :snp_list_pctl5 separated by ' ' */
/* 		       from snp_pctl5;                                                 */
/* 	quit; */
	
	proc sql ;                                         
		select trim(left(NAME))
		       into :snp_list_pctl5 separated by ' '
		       from miss_pctl5;                                                
	quit;
	
	*pctl10;
	data snp_pctl10; set snp_seletion;
	if miss_pctl10 = 1;
	run;
	proc sql ;                                         
		select trim(left(NAME))
		       into :snp_list_pctl10 separated by ' '
		       from snp_pctl10;                                                
	quit;	

	*pctl15;
	data snp_pctl15; set snp_seletion;
	if miss_pctl15 = 1;
	run;
	proc sql ;                                         
		select trim(left(NAME))
		       into :snp_list_pctl15 separated by ' '
		       from snp_pctl15;                                                
	quit;	
	
	*pctl85;
	data snp_pctl85; set snp_seletion;
	if miss_pctl85 = 1;
	run;
	proc sql ;                                         
		select trim(left(NAME))
		       into :snp_list_pctl85 separated by ' '
		       from snp_pctl85;                                                
	quit;	

	*pctl90;
	data snp_pctl90; set snp_seletion;
	if miss_pctl90 = 1;
	run;
	proc sql ;                                         
		select trim(left(NAME))
		       into :snp_list_pctl90 separated by ' '
		       from snp_pctl90;                                                
	quit;	
	
	*pctl95;
	data snp_pctl95; set snp_seletion;
	if miss_pctl95 = 1;
	run;
	proc sql ;                                         
		select trim(left(NAME))
		       into :snp_list_pctl95 separated by ' '
		       from snp_pctl95;                                                
	quit;
	
	***********************************************************
	***
	*** D.TRAIN-R2-Interaction analysis using SNP that were missed in R1 analysis
	***
	***********************************************************;
	
	libname r2_ss "&root./PRS/1e3/1e3_simple_slope";
	*here, i am modelling SNP as a continuous variable (0-2), in order to assess simple slope;
	%MACRO ss_analysis (snp_list=, ahei_pctl=, ahei_cut=, );
	
		*create variable by centering AHEI to the desired cut-off;
		data analysis; set TRAIN_SS_analysis_R2; ahei_&ahei_pctl. = AHEI2010_TOTAL_SCORE - &ahei_cut.; run;
		
		*get simple effect of SNP on BMI at desired ahei_cut;
		%local i next_snp;
		%do i=1 %to %sysfunc(countw(&snp_list));
       	  %let next_snp = %scan(&snp_list, &i);
       	  
				proc glm data=analysis;
					class sex_char (ref='female') genotyping_batch IPAQ_full;
					model bmi = "&&next_snp."n "ahei_&ahei_pctl."n age sex_char pc: genotyping_batch avg_ahei_kcal IPAQ_full "&&next_snp."n*"ahei_&ahei_pctl."n/solution;
					ods output parameterestimates=&next_snp.;	
				run;
				
				data &next_snp. ; set &next_snp. (drop=biased);
				rownum=_n_;
				if _N_ in (2) then output;
				run;
				
		%end;
		
		*merge simple slope together into one database;
		data r2_ss.ss_AHEI_cut_pctl&ahei_pctl._r2;
			set X: rs:;
			AHEI = &ahei_cut.;
			AHEI_pctl = &ahei_pctl.;
		run;

		* delete saved param to save memory;
		proc datasets nolist lib=work;
		 delete X: rs: ;
		quit;
	
	%MEND;

	%ss_analysis(snp_list=&snp_list_pctl5., ahei_pctl=5, ahei_cut=39.7197); 
	%ss_analysis(snp_list=&snp_list_pctl10., ahei_pctl=10, ahei_cut=43.7121); 
	%ss_analysis(snp_list=&snp_list_pctl15., ahei_pctl=15, ahei_cut=46.4832); 	
	%ss_analysis(snp_list=&snp_list_pctl85., ahei_pctl=85, ahei_cut=71.2919); 
	%ss_analysis(snp_list=&snp_list_pctl90., ahei_pctl=90, ahei_cut=74.3119); 
	%ss_analysis(snp_list=&snp_list_pctl95., ahei_pctl=95, ahei_cut=78.7541);  
	
	*re-run rs370435582_TTATTTATTTATTTATG for pctl 10,15,85,90,95;
	%MACRO ss_analysis_single_snp (snp_list=, ahei_pctl=, ahei_cut=, );
	
		*create variable by centering AHEI to the desired cut-off;
		data analysis; set TRAIN_SS_analysis_R2; ahei_&ahei_pctl. = AHEI2010_TOTAL_SCORE - &ahei_cut.; run;
		
		*get simple effect of SNP on BMI at desired ahei_cut;
		%local i next_snp;
		%do i=1 %to %sysfunc(countw(&snp_list));
       	  %let next_snp = %scan(&snp_list, &i);
       	  
				proc glm data=analysis;
					class sex_char (ref='female') genotyping_batch IPAQ_full;
					model bmi = "&&next_snp."n "ahei_&ahei_pctl."n age sex_char pc: genotyping_batch avg_ahei_kcal IPAQ_full "&&next_snp."n*"ahei_&ahei_pctl."n/solution;
					ods output parameterestimates=&next_snp.;	
				run;
				
				data &next_snp. ; set &next_snp. (drop=biased);
				rownum=_n_;
				if _N_ in (2) then output;
				run;
				
		%end;
		
		*merge simple slope together into one database;
		data r2_ss.pctl&ahei_pctl._rs370435582_TTATTTA;
			set &next_snp.;
			AHEI = &ahei_cut.;
			AHEI_pctl = &ahei_pctl.;
		run;
	
	%MEND;
	%ss_analysis_single_snp(snp_list=rs370435582_TTATTTATTTATTTATG, ahei_pctl=10, ahei_cut=43.7121); 
	%ss_analysis_single_snp(snp_list=rs370435582_TTATTTATTTATTTATG, ahei_pctl=15, ahei_cut=46.4832); 	
	%ss_analysis_single_snp(snp_list=rs370435582_TTATTTATTTATTTATG, ahei_pctl=85, ahei_cut=71.2919); 
	%ss_analysis_single_snp(snp_list=rs370435582_TTATTTATTTATTTATG, ahei_pctl=90, ahei_cut=74.3119); 
	%ss_analysis_single_snp(snp_list=rs370435582_TTATTTATTTATTTATG, ahei_pctl=95, ahei_cut=78.7541);  				
				
	***********************************************************
	***
	*** D. Merge simple slope analysis for each pctl
	***
	***********************************************************;		
	
	
	data r2_ss.complete_ss_ahei_pctl5; 
	length parameter $100;
	set r2_ss.ss_ahei_cut_pctl5_r2 simple_slope_ahei_cut_5;
	run;
	
	data r2_ss.full_ss_ahei_pctl10; 
	length parameter $100;
	set r2_ss.ss_ahei_cut_pctl10_:;
	run;

	data r2_ss.full_ss_ahei_pctl15; 
	length parameter $100;
	set r2_ss.ss_ahei_cut_pctl15_:;
	run;
		
	data r2_ss.full_ss_ahei_pctl85; 
	length parameter $100;
	set r2_ss.ss_ahei_cut_pctl85_:;
	run;	
	
	data r2_ss.full_ss_ahei_pctl90; 
	length parameter $100;
	set r2_ss.ss_ahei_cut_pctl90_:;
	run;	

	data r2_ss.full_ss_ahei_pctl95; 
	length parameter $100;
	set r2_ss.ss_ahei_cut_pctl95_:;
	run;	
	
	*merge in rs370435582_TTATTTATTTATTTATG for pctl 10,15,85, 90, 95;
	data r2_ss.complete_ss_ahei_pctl5; 
	set r2_ss.full_ss_ahei_pctl5 ;
	run;
	
	data r2_ss.complete_ss_ahei_pctl10; 
	set r2_ss.full_ss_ahei_pctl10 r2_ss.pvtl10_rs370435582_ttattta;
	run;	
	
	data r2_ss.complete_ss_ahei_pctl15; 
	set r2_ss.full_ss_ahei_pctl15 r2_ss.pvtl15_rs370435582_ttattta;
	run;	
	
	data r2_ss.complete_ss_ahei_pctl85; 
	set r2_ss.full_ss_ahei_pctl85 r2_ss.pvtl85_rs370435582_ttattta;
	run;	

	data r2_ss.complete_ss_ahei_pctl90; 
	set r2_ss.full_ss_ahei_pctl90 r2_ss.pvtl90_rs370435582_ttattta;
	run;	
	
	data r2_ss.complete_ss_ahei_pctl95; 
	set r2_ss.full_ss_ahei_pctl95 r2_ss.pvtl95_rs370435582_ttattta;
	run;	
	
	/* export complete summary stat into excel file */
	ods excel file="&root./PRS/1e3/1e3_simple_slope/1e3_summary_stat.xlsx";

	proc print data=r2_ss.complete_ss_ahei_pctl5;
	   title 'ss_ahei_pctl5';
	run;
	
	proc print data=r2_ss.complete_ss_ahei_pctl10;
	   title 'ss_ahei_pctl10';
	run;
	
	proc print data=r2_ss.complete_ss_ahei_pctl10;
	   title 'ss_ahei_pctl10';
	run;
	
	proc print data=ss.complete_ss_ahei_pctl15;
	   title 'ss_ahei_pctl15';
	run;

	proc print data=ss.complete_ss_ahei_pctl85;
	   title 'ss_ahei_pctl85';
	run;

	proc print data=ss.complete_ss_ahei_pctl90;
	   title 'ss_ahei_pctl90';
	run;	

	proc print data=ss.complete_ss_ahei_pctl95;
	   title 'ss_ahei_pctl95';
	run;
	ods excel close;