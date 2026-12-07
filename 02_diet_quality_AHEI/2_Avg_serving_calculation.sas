/**********************************************************************
*   PRODUCT:   SAS
*   VERSION:   SAS 9.4
*   CREATOR:   HH
*   DATE:      28JUN24
*   GOAL:      Averaging itnake of different food based on number of
*			   	completed Oxford 24h recall 
			   Create dataset AHEI_UKB_full which include all variables
			   	needed to calculate AHEI for all eligible participants
			   	with dietary information in UKB (n=210,886)
***********************************************************************/


/* ------------------------------------------------------------------
   PATHS: set these two before running. No data are included in this
   repository; &root. is the folder holding your UK Biobank-derived files.
   ------------------------------------------------------------------ */
%let root    = /path/to/UKB_project;          /* data folder           */
%let codedir = /path/to/GWIS-diet-quality-BMI; /* this repository       */

**************************************************************
* 1. sum individual food intake to create food group intake  *
**************************************************************;

/* 1.1 total VEGETABLE intake by days of 24h recall*/
%MACRO Veg_sum;
		
	data serving; set serving;
		
		%local i j;
		%DO i=0 %to 4; * number of 24h recall;
		
			array testvals_&i. {*} "104060-&&i..0"n "104070-&&i..0"n "104080-&&i..0"n "104090-&&i..0"n 
								  "104100-&&i..0"n "104120-&&i..0"n "104130-&&i..0"n "104140-&&i..0"n 
								  "104150-&&i..0"n "104160-&&i..0"n "104170-&&i..0"n "104180-&&i..0"n 
								  "104190-&&i..0"n "104200-&&i..0"n "104210-&&i..0"n "104220-&&i..0"n 
								  "104230-&&i..0"n "104240-&&i..0"n "104250-&&i..0"n "104260-&&i..0"n 
								  "104270-&&i..0"n "104280-&&i..0"n "104290-&&i..0"n "104300-&&i..0"n 
								  "104310-&&i..0"n "104320-&&i..0"n "104340-&&i..0"n "104350-&&i..0"n 
								  "104360-&&i..0"n "104370-&&i..0"n "104380-&&i..0"n;
				
				%do j=1 %to 31; * length of array testvals;
					AHEI_Veg_&i.=sum(AHEI_Veg_&i., testvals_&i.{&&j.}); 	
				%end;
				
		%END;
	run;
			
%MEND Veg_sum;
%Veg_sum;
proc means data=serving;
var AHEI_Veg:;
run;

/* 1.2 total FRUIT intake by days of 24h recall*/
%MACRO Fruit_sum;
		
	data serving; set serving;
		%local i j;
		%DO i=0 %to 4; * number of 24h recall;
		
			array testvals_&i. {*} 	"104410-&&i..0"n "104420-&&i..0"n "104430-&&i..0"n "104440-&&i..0"n 
									"104450-&&i..0"n "104460-&&i..0"n "104470-&&i..0"n "104480-&&i..0"n 
									"104490-&&i..0"n "104500-&&i..0"n "104510-&&i..0"n "104520-&&i..0"n 
									"104530-&&i..0"n "104540-&&i..0"n "104550-&&i..0"n "104560-&&i..0"n 
									"104570-&&i..0"n "104580-&&i..0"n "104590-&&i..0"n ;				
				%do j=1 %to 19; * length of array testvals;
					AHEI_Fruit_&i.=sum(AHEI_Fruit_&i., testvals_&i.{&&j.}); 	
				%end;			
		%END;
	run;
			
%MEND Fruit_sum;
%Fruit_sum;
proc means data=serving;
var AHEI_Fruit:;
run;

/* 1.3 total WHOLE GRAIN intake by days of 24h recall*/
%MACRO Grain_sum;
		
	data serving; set serving;
		%local i j;
		%DO i=0 %to 4; * number of 24h recall;
		
			array testvals_&i. {*} 	"102720-&&i..0"n "102740-&&i..0"n "102780-&&i..0"n 
									"adj_serv_100950_&&i."n "adj_serv_101020_&&i."n 
									"adj_serv_101090_&&i."n "adj_serv_101160_&&i."n 
									"100770-&&i..0"n "100800-&&i..0"n "100840-&&i..0"n 
									"100850-&&i..0"n "100810-&&i..0"n "100820-&&i..0"n ;				
				%do j=1 %to 13; * length of array testvals;
					AHEI_Grain_&i.=sum(AHEI_Grain_&i., testvals_&i.{&&j.}); 	
				%end;			
		%END;
	run;
			
%MEND Grain_sum;
%Grain_sum;

proc means data=serving;
var AHEI_Grain_:;
run;

/* 1.4 total SSB and fruit juice intake by days of 24h recall*/
%MACRO SSB_sum;
		
	data serving; set serving;
		%local i j;
		%DO i=0 %to 4; * number of 24h recall;
		
			array testvals_&i. {*} "100170-&&i..0"n "100180-&&i..0"n "100190-&&i..0"n "100200-&&i..0"n
								   "100210-&&i..0"n "100220-&&i..0"n;				
				%do j=1 %to 6; * length of array testvals;
					AHEI_Ssb_&i.=sum(AHEI_Ssb_&i., testvals_&i.{&&j.}); 	
				%end;			
		%END;
	run;
			
%MEND SSB_sum;
%SSB_sum;

proc means data=serving;
var AHEI_Ssb_:;
run;
*tester;
/* data SSB; set serving (keep= "100170-0"n: "100180-0"n: "100190-0"n: "100200-0"n: "100210-0"n: "100220-0"n: AHEI_Ssb_0); run; */

/* 1.5 total NUTS&Legume intake by days of 24h recall*/
%MACRO Ntlgm_sum;
		
	data serving; set serving;
		%local i j;
		%DO i=0 %to 4; * number of 24h recall;
		
			array testvals_&i. {*} "102410-&&i..0"n "102420-&&i..0"n "102430-&&i..0"n "102440-&&i..0"n 
								   "102450-&&i..0"n "103260-&&i..0"n "103270-&&i..0"n "103290-&&i..0"n 
								   "104000-&&i..0"n "104010-&&i..0"n "104110-&&i..0"n "Serv_20088_&&i."n;				
				%do j=1 %to 12; * length of array testvals;
					AHEI_Ntlgm_&i.=sum(AHEI_Ntlgm_&i., testvals_&i.{&&j.}); 	
				%end;			
		%END;
	run;
			
%MEND Ntlgm_sum;
%Ntlgm_sum;

proc means data=serving;
var AHEI_Ntlgm_:;
run;

/* 1.6 total RED&PROCESSED MEAT intake by days of 24h recall*/
%MACRO Meat_sum;
		
	data serving; set serving;
		%local i j;
		%DO i=0 %to 4; * number of 24h recall;
		
			array testvals_&i. {*} "103010-&&i..0"n "103020-&&i..0"n "103030-&&i..0"n "103040-&&i..0"n 
								   "103070-&&i..0"n "103080-&&i..0"n "103090-&&i..0"n ;				
				%do j=1 %to 7; * length of array testvals;
					AHEI_Meat_&i.=sum(AHEI_Meat_&i., testvals_&i.{&&j.}); 	
				%end;			
		%END;
	run;
			
%MEND Meat_sum;
%Meat_sum;

proc means data=serving;
var AHEI_Meat_:;
run;

/* 1.7 total ALCOHOL intake by days of 24h recall*/
%MACRO Alcohol_sum;
		
	data serving; set serving;
		%local i j;
		%DO i=0 %to 4; * number of 24h recall;
		
			array testvals_&i. {*} "100710-&&i..0"n "100720-&&i..0"n "100730-&&i..0"n "100740-&&i..0"n
								   "serv_100590_&&i."n "serv_100670_&&i."n "serv_100630_&&i."n   ;				
				%do j=1 %to 7; * length of array testvals;
					AHEI_Alcohol_&i.=sum(AHEI_Alcohol_&i., testvals_&i.{&&j.}); 	
				%end;			
		%END;
	run;
			
%MEND Alcohol_sum;
%Alcohol_sum;

proc means data=serving;
var AHEI_Alcohol_:;
run;

/* 1.8 RENAME trans fat 26155 into AHEI_xx format */ 
*tester;
/* data trans_fat; set serving (keep=eid "26155"n:);run; */
Data serving; 
	set serving (rename=("26155-0.0"n = AHEI_Transfat_0
					     "26155-1.0"n = AHEI_Transfat_1
					     "26155-2.0"n = AHEI_Transfat_2
					     "26155-3.0"n = AHEI_Transfat_3
					     "26155-4.0"n = AHEI_Transfat_4));
run;

/* 1.9 RENAME long chain omega-3 fat 26015 into AHEI_xx format */ 
*tester;
/* data omega_3; set serving (keep=eid "26015"n:);run; */
Data serving; 
	set serving (rename=("26015-0.0"n = AHEI_Omega3_0
					     "26015-1.0"n = AHEI_Omega3_1
					     "26015-2.0"n = AHEI_Omega3_2
					     "26015-3.0"n = AHEI_Omega3_3
					     "26015-4.0"n = AHEI_Omega3_4));
run;

/* 1.10 RENAME PUFA (excluding omega-3) 26016 into AHEI_xx format */ 
*tester;
/* data PUFA; set serving (keep=eid "26016"n:);run; */
Data serving; 
	set serving (rename=("26016-0.0"n = AHEI_Pufa_0
					     "26016-1.0"n = AHEI_Pufa_1
					     "26016-2.0"n = AHEI_Pufa_2
					     "26016-3.0"n = AHEI_Pufa_3
					     "26016-4.0"n = AHEI_Pufa_4));
run;

/* 1.11 RENAME Sodium 26052 into AHEI_xx format */ 
*tester;
/* data Sodium; set serving (keep=eid "26052"n:);run; */
Data serving; 
	set serving (rename=("26052-0.0"n = AHEI_Na_0
					     "26052-1.0"n = AHEI_Na_1
					     "26052-2.0"n = AHEI_Na_2
					     "26052-3.0"n = AHEI_Na_3
					     "26052-4.0"n = AHEI_Na_4));
run;

/* 1.12 RENAME total energy intake 26002 into AHEI_xx format */ 
*tester;
/* data Energy; set serving (keep=eid "26002"n:);run; */
Data serving; 
	set serving (rename=("26002-0.0"n = AHEI_Energy_0
					     "26002-1.0"n = AHEI_Energy_1
					     "26002-2.0"n = AHEI_Energy_2
					     "26002-3.0"n = AHEI_Energy_3
					     "26002-4.0"n = AHEI_Energy_4));
run;

/* create a dataset that include only variables that will be usde to calculate AHEI-2010 */
DATA AHEI; set serving (keep=eid 
							"31-0.0"n 
							"22001-0.0"n
							"20077-0.0"n 
							"20078"n:
							"20080"n:
							"20081"n:
							"100010"n: 
							AHEI: );
run;
*210886 observations and 84 variables;

****************************
* export into sas database 
****************************;
libname hh "&root./data";
data hh.UKB_AHEI_full; set work.AHEI; run;
* export into csv;
proc export data=work.AHEI           
     outfile="&root./data/Foodgroup_UKB_full.csv"   
     dbms=csv                                     
     replace;                                     
run;

* Foodgroup_UKB_full: full UKB dataset (n=210,886) including processed variables by days of 24h recall that will be used for AHEI calculation.
					  Part of this dataset including variables strting from AHEI_: will be used for NCI. For the NCI method, 
					  covariates (from a different database) will be needed to be merged with the dataset including AHEI: variables;







