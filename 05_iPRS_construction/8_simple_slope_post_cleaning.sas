***********************************************************
***
*** TRAIN- 1e3 Simple slope analysis cleaning
***
***********************************************************;

/* ------------------------------------------------------------------
   PATHS: set these two before running. No data are included in this
   repository; &root. is the folder holding your UK Biobank-derived files.
   ------------------------------------------------------------------ */
%let root    = /path/to/UKB_project;          /* data folder           */
%let codedir = /path/to/GWIS-diet-quality-BMI; /* this repository       */


libname ss "&root./PRS/1e3/1e3_simple_slope";

*****************************
* A. SNP verification 
*****************************;
	

	data snp_id_list; set ss.snp_id_list;
		 /* Truncate to 20 characters */
  		 trim_name = substr(NAME, 1, 20);
  		 
  		  /* create variable that reflect plink SNP ID */
  		 /* Find the position of the last underscore */
		 last_underscore_pos = findc(NAME, '_', -length(NAME), 'b');
		   
		 /* Extract everything before the last underscore */
		 RSID = substr(NAME, 1, last_underscore_pos - 1);
	run;

	*****************************
	* 1. SNP verification in pctl 5
	*****************************;	
	data simple_slope_ahei_cut_5; set ss.ss_ahei_cut_pctl5_:;
		 /* Truncate to 20 characters for merging purpose*/
  		 t_parameter = substr(Parameter, 1, 20);
	run;
	*nb of snp = 4977;
	
	proc sql;
	   create table pctl5 as
	   select a.trim_NAME, a.name, a.rsid, b.*
	   from snp_id_list as a
	   full join simple_slope_ahei_cut_5 as b
	   on a.trim_NAME = b.Parameter;
	quit;
	*5001 rows;
	
	data miss_pctl5; set pctl5;
	if parameter = "" or trim_name = "";
	miss_pctl5=1;
	run;
	*miss = 24 SNPs need to get re-ran;

	*****************************
	* 2. SNP verification in pctl 10
	*****************************;
	
	data simple_slope_ahei_cut_10; set ss.ss_ahei_cut_pctl10_:;
	 /* Truncate to 20 characters for merging purpose*/
  	 t_parameter = substr(Parameter, 1, 20);	  
	run;
	*nb of SNP =4965;
	
	proc sql;
	   create table pctl10 as
	   select a.trim_NAME, a.name, a.rsid, b.*
	   from snp_id_list as a
	   full join simple_slope_ahei_cut_10 as b
	   on a.trim_NAME = b.Parameter;
	quit;
	*5001 rows;
	
	data miss_pctl10; set pctl10;
	if parameter = "" or trim_name = "";
	miss_pctl10=1;
	run;
	*nb of snp need to get re-ran: 36;
	
	*****************************
	* 3. SNP verification in pctl 15
	*****************************;
	
	data simple_slope_ahei_cut_15; set ss.ss_ahei_cut_pctl15_:;
	 /* Truncate to 20 characters for merging purpose*/
  	 t_parameter = substr(Parameter, 1, 20);	  
	run;
	*nb of SNP =4966;
	
	proc sql;
	   create table pctl15 as
	   select a.trim_NAME, a.name, a.rsid, b.*
	   from snp_id_list as a
	   full join simple_slope_ahei_cut_15 as b
	   on a.trim_NAME = b.Parameter;
	quit;
	*5001 rows;
	
	data miss_pctl15; set pctl15;
	if parameter = "" or trim_name = "";
	miss_pctl15=1;
	run;
	*nb of snp need to get re-ran: 35;	
	
	*****************************
	* 4. SNP verification in pctl 85
	*****************************;
	
	data simple_slope_ahei_cut_85; set ss.ss_ahei_cut_pctl85_:;
	 /* Truncate to 20 characters for merging purpose*/
  	 t_parameter = substr(Parameter, 1, 20);	  
	run;
	*nb of SNP =4966;
	
	proc sql;
	   create table pctl85 as
	   select a.trim_NAME, a.name, a.rsid, b.*
	   from snp_id_list as a
	   full join simple_slope_ahei_cut_85 as b
	   on a.trim_NAME = b.Parameter;
	quit;
	*5001 rows;
	
	data miss_pctl85; set pctl85;
	if parameter = "" or trim_name = "";
	miss_pctl85=1;
	run;
	*nb of snp need to get re-ran: 35;		
	
	*****************************
	* 5. SNP verification in pctl 90
	*****************************;
	
	data simple_slope_ahei_cut_90; set ss.ss_ahei_cut_pctl90_:;
	 /* Truncate to 20 characters for merging purpose*/
  	 t_parameter = substr(Parameter, 1, 20);	  
	run;
	*nb of SNP =4966;
	
	proc sql;
	   create table pctl90 as
	   select a.trim_NAME, a.name, a.rsid, b.*
	   from snp_id_list as a
	   full join simple_slope_ahei_cut_90 as b
	   on a.trim_NAME = b.Parameter;
	quit;
	*5001 rows;
	
	data miss_pctl90; set pctl90;
	if parameter = "" or trim_name = "";
	miss_pctl90=1;
	run;
	*nb of snp need to get re-ran: 35;			
	
	*****************************
	* 6. SNP verification in pctl 95
	*****************************;
	data simple_slope_ahei_cut_95; set ss.ss_ahei_cut_pctl95_:;
	 /* Truncate to 20 characters for merging purpose*/
  	 t_parameter = substr(Parameter, 1, 20);	  
	run;
	*nb of SNP =4965;
	
	proc sql;
	   create table pctl95 as
	   select a.trim_NAME, a.name, a.rsid, b.*
	   from snp_id_list as a
	   full join simple_slope_ahei_cut_95 as b
	   on a.trim_NAME = b.Parameter;
	quit;
	*5001 rows;
	
	data miss_pctl95; set pctl95;
	if parameter = "" or trim_name = "";
	miss_pctl95=1;
	run;
	*nb of snp need to get re-ran: 36;			
	
	*****************************
	* Merge all miss_pctl: together
	*****************************;

	proc sort data=miss_pctl5; by trim_name;run;
	proc sort data=miss_pctl10; by trim_name;run;
	proc sort data=miss_pctl15; by trim_name;run;
	proc sort data=miss_pctl85; by trim_name;run;
	proc sort data=miss_pctl90; by trim_name;run;
	proc sort data=miss_pctl95; by trim_name;run;
	
	data ss.missing_snp; 
	merge miss_pctl:;
	keep trim_name name rsid miss_pctl:;
	run;
	
	/* export in excel */
	proc export data=missing_snp
  	  outfile="&root./PRS/1e3/1e3_simple_slope/train_missing_snp_from_r1_ss.xlsx"
    	dbms=xlsx replace;
	run;
	
	