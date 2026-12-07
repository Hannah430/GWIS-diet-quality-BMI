/**********************************************************************
*   PRODUCT:   SAS
*   VERSION:   SAS 9.4
*   CREATOR:   HH
*   DATE:      22JUL24
*   GOAL:      Covariate processing
***********************************************************************/


/* ------------------------------------------------------------------
   PATHS: set these two before running. No data are included in this
   repository; &root. is the folder holding your UK Biobank-derived files.
   ------------------------------------------------------------------ */
%let root    = /path/to/UKB_project;          /* data folder           */
%let codedir = /path/to/GWIS-diet-quality-BMI; /* this repository       */

*******************
* 1.load data 
*******************;
libname DB "&root./Covar";
data UKB; set DB.ukb_merged;
run;
*145995 observations and 234 variables;

proc contents data=UKB out=content noprint; run;

*******************
* 2. Processing variable for covariate 
*******************;
Data UKB; 
set UKB;

* sex varibale: genetic sex and reported sex should be consistent. so this refers to genetic sex;
rename "31-0.0"N=sex;

* reported age at baseline assessment;
rename "21003-0.0"N=age;

* TOP 10 PC for ancestry;
rename "22009-0.1"N = PC1;
rename "22009-0.2"N = PC2;
rename "22009-0.3"N = PC3;
rename "22009-0.4"N = PC4;
rename "22009-0.5"N = PC5;
rename "22009-0.6"N = PC6;
rename "22009-0.7"N = PC7;
rename "22009-0.8"N = PC8;
rename "22009-0.9"N = PC9;
rename "22009-0.10"N = PC10;
rename "22009-0.11"N = PC11;
rename "22009-0.12"N = PC12;
rename "22009-0.13"N = PC13;
rename "22009-0.14"N = PC14;
rename "22009-0.15"N = PC15;


* genotyping measurement batch;
if "22000-0.0"N < 0 then genotyping_batch = "BiLEVE";
else if "22000-0.0"N > 0 then genotyping_batch = "Axiom";

* physical activity: IPAQ activity group or summed MET minute per week at baseline assessment;
rename "22032-0.0"N = IPAQ; * note that these are pre-calculated data by UKB, but with about 20k of missing, which is 1/7 of data;
rename "22040-0.0"N = MET; * note that these are pre-calculated data by UKB, but with about 20k of missing, which is 1/7 of data;

* physical activity variable, but from the ACE touchscreen, with a lot less missing;
rename "864-0.0"N = walk_days_by_week;
rename "874-0.0"N = walk_duration;
rename "884-0.0"N = mod_days_by_week;
rename "894-0.0"N = mod_duration;
rename "904-0.0"N = vig_days_by_week;
rename "914-0.0"N = vig_duration;


run;

/* proc freq data=UKB; */
/* table sex genotyping_batch IPAQ; */
/* run; */
/* proc means data=UKB; */
/* var age MET IPAQ */
/* 	walk_days_by_week */
/* 	walk_duration */
/* 	mod_days_by_week */
/* 	mod_duration */
/* 	vig_days_by_week */
/* 	vig_duration */
/* ; */
/* run; */
/* !!! NOTE: using pre=processed IPAQ data will chop 1/7 of the data, which is a very large lost, especially for a covariate
			 So self-calculated PA level using UKB PA guideline will be conducted to save the sample size !!! */

*******************
3. self-calculate physical activity IPAQ and MET to conserve sample size 
*******************;

/* 1. Exclude participants who had "Do not know" or "Prefer not to answer" for all three PA: walk, moderate and vig activities */
data UKB; set UKB;
	array testvals {*} walk_days_by_week mod_days_by_week vig_days_by_week;
		do i=1 to dim(testvals); * 3 is the length of array testvals;
			no_PA=sum(no_PA, testvals{i} in (-1,-3)); 
		end;
	drop i;
run;
/* proc freq data=UKB; */
/* table no_PA; */
/* run; */
/* no_PA	Frequency	 */
/* 0	138756	<- number of participants who answered the day_by_week questions for ALL three kind of activities */
/* 1	5716	<- number of participants who answered the day_by_week questions for TWO/three kind of activities */
/* 2	1367	<- number of participants who answered the day_by_week questions for ONE/three kind of activities */
/* 3	172	    <- number of participants who answered the day_by_week questions for ZERO/three kind of activities */

/* proc means data=UKB  ;  */
/* var eid "50-0.0"N "21002-0.0"N  "21001-0.0"N; */
/* run; */

*note that only people with ZERO/Three kind of activites have been deleted, to conserve the sample size.
	For those with 1 or 2 out of 3 physical activity selected, 0 would be assumed for "Do not know" or "Prefer not to answer";
Data PA; set UKB;
if no_PA = 3 then delete; *n = 172 deleted;
if "50-0.0"N eq . then delete; * delete those without measured basedline height; 
if "21002-0.0"N eq . then delete; *delete those without measrued basedline weight;
if "21001-0.0"N eq . then delete; * delete those without calculated BMI based on baseline body composition;
run;
*  145500 observations and 236 variables;

/* 2. compute MET score following Guidelines for data processing and analysis of IPAQ*/
Data PA; set PA;

	* MET score/week for WALK;
	if walk_days_by_week <= 0 then do; *for those answered 0, -1, -2, -3;
		duration_week_walk = 0;
		MET_week_walk = 0;
	end;
	else if walk_days_by_week > 0 then do;
		if walk_duration > 0 then do;
			duration_week_walk = walk_duration * walk_days_by_week;
			MET_week_walk = 3.3 * walk_duration * walk_days_by_week;
		end;	
		* if participants answered "don't know" or "prefer not to answer", assume the minimum of 10 min per day;
		else if walk_duration <= 0 then do;
			duration_week_walk = 10 * walk_days_by_week;
			MET_week_walk = 3.3 * 10 * walk_days_by_week;
		end;
	end;

	* MET score/week for MODERATE ACTIVITY;
	if mod_days_by_week <= 0 then do; *for those answered 0, -1, -2, -3;
		duration_week_mod = 0;
		MET_week_mod = 0;
	end;
	else if mod_days_by_week > 0 then do;
		if mod_duration > 0 then do;
			duration_week_mod = mod_duration * mod_days_by_week;
			MET_week_mod = 4.0 * mod_duration * mod_days_by_week;
		end;	
		* if participants answered "don't know" or "prefer not to answer", assume the minimum of 10 min per day;
		else if mod_duration <= 0 then do;
			duration_week_mod = 10 * mod_days_by_week;
			MET_week_mod = 4.0 * 10 * mod_days_by_week;
		end;
	end;
	
	* MET score/week for VIGOROUS ACTIVITY;
	if vig_days_by_week <= 0 then do; *for those answered 0, -1, -2, -3;
		duration_week_vig = 0;
		MET_week_vig = 0;
	end;
	else if vig_days_by_week > 0 then do;
		if vig_duration > 0 then do;
			duration_week_vig = vig_duration * vig_days_by_week;
			MET_week_vig = 8.0 * vig_duration * vig_days_by_week;
		end;	
		* if participants answered "don't know" or "prefer not to answer", assume the minimum of 10 min per day;
		else if vig_duration <= 0 then do;
			duration_week_vig = 10 * vig_days_by_week;
			MET_week_vig = 8.0 * 10 * vig_days_by_week;
		end;
	end;
	
	MET_week_total = MET_week_walk + MET_week_mod + MET_week_vig;
	
run;

/* proc freq data= PA; */
/* table walk_days_by_week mod_days_by_week vig_days_by_week; */
/* run; */
/* proc means data=PA; */
/* var MET: walk_duration mod_duration vig_duration duration_week:; */
/* run; */
**NOTE: if you inspect some people with > 19000 MET_total_week, some numbers seems quite unrealistic. Maybe better to assess PA
			using a categorical variable;
			
/* 3. assess IPAQ group */
Data PA; set PA; 

length IPAQ_full $8;

*** assess total days of exercise; 
	total_exercise_day =  walk_days_by_week + mod_days_by_week + vig_days_by_week;
	
********************
*High activity level
********************;
** Vigorous-intensity activity on at least 3 days and accumulating at least 1500 MET-minutes/week;
if vig_days_by_week >= 3 and MET_week_total >= 1500 then IPAQ_full = "high";

**7 or more days of any combination of walking, moderate- or vigorous-intensity
activities accumulating at least 3000 MET-minutes/week;

else if total_exercise_day >=7 and MET_week_total >=3000 then IPAQ_full = "high";

********************
* Moderate activity level
********************;
if IPAQ_full ^= "high" then do;
	*3 or more days of vigorous activity of at least 20 minutes per day ;
	if vig_days_by_week >= 3 and vig_duration >=20 then IPAQ_full = "moderate";
	
	*5 or more days of moderate-intensity activity and/or walking of at least 30 minutes per day;
	else if mod_days_by_week >= 5 then IPAQ_full = "moderate";
	else if walk_days_by_week = 7 AND walk_duration >=30 then IPAQ_full = "moderate";

	*5 or more days of any combination of walking, moderate-intensity or vigorous-intensity 
		activities achieving a minimum of at least 600 MET-minutes/week;
	else if total_exercise_day >= 5 and MET_week_total >=600 then IPAQ_full = "moderate";
end;

if IPAQ_full ^= "high" AND IPAQ_full ^= "moderate" then IPAQ_full = "low";

run;
/* proc freq data=PA; */
/* table IPAQ IPAQ_full; */
/* run; */

***********************
4. Assess energy reporter status
***********************;
* Reference: https://pubmed.ncbi.nlm.nih.gov/16076990/ ;
* also used by Didier;

Data ER; 
set PA (rename=("21002-0.0"N = weight_kg
				 "50-0.0"N = height_cm
				 "21001-0.0"N = BMI));

*EER (estimated energy requirement) estimation: https://pubmed.ncbi.nlm.nih.gov/12449285/ <- this citation is the original citation but contain mistakes;
*https://www150.statcan.gc.ca/n1/pub/82-003-x/2008004/article/10703/t/5800493-eng.htm ;
height_m = height_cm/100;

if BMI <=25 then do;
	if sex = 0 then do; *female;
		pER = 354.1 - 6.91 * age + (9.36 * weight_kg + 726 * height_m) ;
	end;
	else if sex = 1 then do; *male;
		pER = 661.8 - 9.53 * age + (15.91 * weight_kg + 539.6 * height_m) ;
	end;
end;
else do;
	if sex = 0 then do; *female;
		pER = 447.6 - 7.95 * age + (11.4 * weight_kg + 619 * height_m) ;
	end;
	else if sex = 1 then do; *male;
		pER = 1085.6 - 10.08 * age + (13.7 * weight_kg + 416 * height_m) ;
	end;
end;

ratio_rEI_pER = avg_AHEI_KCAL/pER * 100;

* using ±1SD cut-off of 26% (obtained from Didier's paper) to assess reporter status;
* note the avergae number of recall is also 2.2, similar to Didier's paper;
Length Ereporter $9;

if ratio_rEI_pER <= 100-26 then Ereporter = "under";
else if ratio_rEI_pER >= 100+26 then Ereporter = "over";
else Ereporter = "plausible";

run;
/* proc means data=ER; */
/* var weight_kg height_cm age height_m pER ratio_rEI_pER adj_nb_recall; */
/* run; */
/* proc freq data=ER; */
/* table Ereporter; */
/* run; */

*Export variable list for reference;
proc contents data=ER out=ER_content noprint; run;
* export data into excel;
proc export data=ER_content
  outfile="&root./Covar/covar_catalogue.xlsx"
  dbms=xlsx
  replace;
run;

libname Covar "&root./Covar";
Data Covar.UKB_full_processed; set ER;
run;





					 