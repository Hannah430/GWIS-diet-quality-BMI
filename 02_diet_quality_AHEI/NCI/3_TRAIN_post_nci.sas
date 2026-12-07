/**********************************************************************
*   PRODUCT:   SAS
*   VERSION:   SAS 9.4
*   CREATOR:   HH
*			   Code adapted from Brassard et al. Am J Clin Nutr 2022
*			   https://github.com/didierbrassard/hefi2019_cvd
*   DATE:      21AUG24
*   GOAL:      POST NCI PROCESSING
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

/* AHEI-2010 scoring algorithm macro */
	/* AHEI-2010 */ %include "&codedir./02_diet_quality_AHEI/NCI/0_AHEI2010_macro_alcohol_forNCI.sas"; 
	
	*** Input data library ***;
	libname inlib "&path./outlib";
	libname UKB "&path./data";


 /*************************************************************************/
 /*                                                                       */
 /* POST NCI STEP: Format output data from MULTIVAR_DISTRIB               */
 /*                                                                       */
 /*************************************************************************/

	**************************************************;
	* data mergeing for AHEI DATA preparation         ;
	**************************************************;
	data usintake_mc_t0(drop=mc_t1-mc_t12 i mc_prob: mc_amount: );
	set inlib.allsubsets_mc_t_distrib0;
	* Assign original variable names to the output from the MULTIVAR_DISTRIB macro ;
	array outmc (*) mc_t1-mc_t12 ;
	array clean (*) grain ssb ntlgm meat alcohol veg fruit transfat omega3 pufa kcal na;
	do i=1 to dim(outmc);
		clean(i)=outmc(i);
	end;
	run;	

/*proc means data=usintake_mc_t0 min median max;*/
/*var grain ssb ntlgm meat alcohol veg fruit transfat omega3 pufa kcal na;*/
/*run;*/

	* import original UKB to match sample with sex and eid;
	data ukb (keep = sex_char_male eid age replicaterowid) ;
	set ukb.processed_pre_nci;

	run;
	
	* merge data to get sex and eid;
	proc sql;
	create table combined as
		select usintake_mc_t0.*, ukb.*
		from usintake_mc_t0 as usintake_mc_t0, ukb as ukb
		where usintake_mc_t0.replicaterowid = ukb.replicaterowid;
	quit;


	* check proper merging ;
/*	data check_freq;*/
/*	set combined;*/
/*	if replicaterowid = 5;*/
/*	run;*/
/*	proc freq data=check_freq ;*/
/*	table sex_char_male;*/
/*	run;*/
/*	proc means data=check_freq;*/
/*	var eid;*/
/*	run;*/

	**************************************************;
	* variable processing to prepare for AHEI input   ;
	**************************************************;

	data AHEI; 
	set combined;

	transfat_kcal = (transfat * 9 / kcal) * 100;
	pufa_kcal = (pufa * 9 / kcal) * 100;
	omega3_mg = omega3 * 1000;

	run;

    *get the first and last decile of SSB intake;
proc univariate data=AHEI noprint;
   var na;
   output out=decile pctlpre=P_ pctlpts= 10, 90;
   run;
/*data inlib.decile; set decile; run;*/
data decile;
   set decile end=lr;
   if lr then call symputx('p10', p_10);
   if lr then call symputx('p90', p_90);
run;
/* p10: 1382.6145975  p90: 2614.9960739 */
 %put &p10.; 
 %put &p90.; 


 	**************************************************;
	* RUN NCI                                         ;
	**************************************************;

 %AHEI2010 (indat=AHEI, 
		   gender=sex_char_male, 
		   kcal=kcal, 
		   veg_serv=veg, 
		   fruit_serv=fruit,
		   wg_serv=grain,
		   ssb_serv=ssb,
		   ntlgm_serv=ntlgm,
		   meat_serv=meat,
		   transfat_kcal=transfat_kcal,
		   omega3_mg=omega3_mg,
		   pufa_kcal=pufa_kcal,
		   sodium_mg=na,
		   alcohol_serv=alcohol,
		   outdat=inlib.NCI_AHEI_alcohol_updated_data);

	* average across pseudo individual;
  proc sort data=inlib.NCI_AHEI_alcohol_updated_data;
      by replicaterowid;
    run;
	proc means data=inlib.NCI_AHEI_alcohol_updated_data noprint;
	by replicaterowid;
	var grain ssb ntlgm meat alcohol veg fruit transfat omega3 pufa kcal na transfat_kcal pufa_kcal omega3_mg AHEI2010_TOTAL_SCORE_NCI HEIX:;
	output out=averaged_NCI mean= ;
	run;


	* merge data to get sex and eid;
	proc sql;
	create table NCI_combined as
		select averaged_NCI.*, ukb.*
		from averaged_NCI as averaged_NCI, ukb as ukb
		where averaged_NCI.replicaterowid = ukb.replicaterowid;
	quit;

	data inlib.averaged_NCI; set NCI_combined; run;


 	**************************************************;
	* run some summary statistics                     ;
	**************************************************;
	TITLE 'NCIed AHEI and dietary components distribution';
	proc univariate data=NCI_combined NOPRINT;
		histogram grain ssb ntlgm meat alcohol veg fruit transfat omega3 pufa kcal na transfat_kcal pufa_kcal omega3_mg AHEI2010_TOTAL_SCORE_NCI/normal kernel;
	run;

	proc means data=NCI_combined;
	var grain ssb ntlgm meat alcohol veg fruit transfat omega3 pufa kcal na transfat_kcal pufa_kcal omega3_mg AHEI2010_TOTAL_SCORE_NCI;
	run;

	/* Checks of individual pseudo-participant distributions were removed. */
