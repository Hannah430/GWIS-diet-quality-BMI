/**********************************************************************
*   PRODUCT:   SAS
*   VERSION:   SAS 9.4
*   CREATOR:   HH
*   DATE:      07JUL24
*   GOAL:      To pre-process data such as adjusting serving size,
			   averaging through number of completed questionnaire
			   to make the data ready for AHEI computation
***********************************************************************/


/* ------------------------------------------------------------------
   PATHS: set these two before running. No data are included in this
   repository; &root. is the folder holding your UK Biobank-derived files.
   ------------------------------------------------------------------ */
%let root    = /path/to/UKB_project;          /* data folder           */
%let codedir = /path/to/GWIS-diet-quality-BMI; /* this repository       */

************************************************
* 1. import prepossed Foodgroup_UKB_full dataset 
************************************************;
* directly importing sas database can avoid formatting issue that comes with csv file import;
OPTION mprint;
libname db "&root.";

Data work.UKB; set db.Foodgroup_UKB_full; run;
* n = 210,886, 84 variables;

proc contents data=ukb noprint out=ukb_catalogue; 
run;

************************************************
* 2. Exclude participants who completed less than one 24-h recall reporting ≥ 100 kcal
*    Dataset AHEI include only participants with one or more valid 24h-recall reporting ≥ 100 KCAL
************************************************;
*** !!!!! UKB originally had energy in KJ/D !!!!! ***;
* 1 KCAL = 4.184 KJ;
* 100 KCAL = 418.4 KJ;

* a macro that determine if the energy intake on specific day of recall is less than 100 KCAL;
* low_E_count_1 = 1 -> energy intake reported on the 2nd 24h recall is < 100 KCAL;
* low_E_count_4 = 0 -> energy intake reported on the 5th 24h recall is ≥ 100 KCAL;
* low_E_count_0 = 77 ->energy intake reported on the 1st 24h recall was originally set as ".", meaning that participants did not fill 24h recall on that instance;
%MACRO low_energy_count;
	data UKB; 
	set UKB;
		%local i;
		%DO i=0 %TO 4; * days of 24h recall;
			if AHEI_Energy_&i. ne . then do;
				if AHEI_Energy_&i. < 418.4  then low_E_count_&i. = 1; 
				else low_E_count_&i. = 0;
			end;
			else if AHEI_Energy_&i. eq . then low_E_count_&i. = 77; *77 would indicate that the participants originally had the energy missing;
		%END;	
		
	run;
%MEND low_energy_count;
%low_energy_count;

*tester: number of missing for AHEI_energy variables should be the same as count of 77 in low_E_count vars;
/* proc freq data=UKB; */
/* table low_E_count:; */
/* run; */
/* proc means data=UKB nmiss; */
/* var AHEI_Energy:; */
/* run; */

data UKB;
set UKB;

	array testvals {*} low_E_count_0 low_E_count_1 low_E_count_2 low_E_count_3 low_E_count_4;
		
		do i=1 to dim(testvals); 
			sum_low_E_count = sum(sum_low_E_count, testvals{i} in (1)); *per row, numbre of completed 24h recall with energy <100;
			sum_any_E_count = sum(sum_any_E_count, testvals{i} in (0,1)); *per row, numeber of completed 24h recall with some energy being calculated;
		end;
		drop i;

run;
*tester: 20077-0.0 should have the same frequency with sum_any_E_count. 
		 this would show that if energy is missing for a 24h recall, that means the participants did not complete this 24h recall;
/* proc freq data=UKB; */
/* table "20077-0.0"N sum_any_E_count sum_low_E_count; */
/* run; */
* n = 117 with one recall instance with <100KCAL;
* n = 4 with two recall instances with <100KCAL;

/* data a; set UKB; */
/* if sum_low_E_count ne 0; */
/* run; */
/* * n = 121 participants had at least one completed 24h recall that reported energy <100 KCAL; */

* a macro: fo instance of 24h recall that has been flagged as having low energy (<100KCAL), set all other variables of that instance to be missing;
%MACRO set_missing;
	data UKB; 
	set UKB; 
		%local i;
		%DO i=0 %TO 4; * days of 24h recall;
			if low_E_count_&i. = 1 
				then do;
					"20078-&&i..0"n = .;
					"20080-&&i..0"n = .;
					"20081-&&i..0"n = .;
					"100010-&&i..0"n = .;
					AHEI_Energy_&i. = .;
					AHEI_Na_&i. = .;
					AHEI_Omega3_&i. = .;
					AHEI_Pufa_&i. = .;
					AHEI_Transfat_&i. = .;
					AHEI_Veg_&i. = .;
					AHEI_Fruit_&i. = .;
					AHEI_Grain_&i. = .;
					AHEI_Ssb_&i. = .;
					AHEI_Ntlgm_&i. = .;
					AHEI_Meat_&i. = .;
					AHEI_Alcohol_&i. = .;
				end;
		%END;
	run;
%MEND set_missing;
%set_missing;
* tester: manual inspection of dataset:;
/* data a; set UKB; */
/* if sum_low_E_count ne 0; */
/* run; */
/* proc means data=UKB nmiss; */
/* var AHEI_Veg: AHEI_Meat: AHEI_Ntlgm:; */
/* run; */

* verify if those with non missing energy count reflect instance of completed 24h recall;
/* data tester; */
/* set UKB; */
/* dif = "20077-0.0"n - sum_any_E_count;  */
/* run; */
/* proc means data=tester; */
/* var dif; */
/* run; */

* Final data wraggle;
Data UKB;
Set UKB;

*variable that reflecct number of valid 24h recall (energy >= 100KCAL as valid) a participants has filled up;
adj_nb_recall = N(of AHEI_Energy:); 

*calculate variable reflecting energy intake in KCAL: * 1 KCAL = 4.184 KJ;
AHEI_KCAL_0 = AHEI_Energy_0 * (1/4.184);
AHEI_KCAL_1 = AHEI_Energy_1 * (1/4.184);
AHEI_KCAL_2 = AHEI_Energy_2 * (1/4.184);
AHEI_KCAL_3 = AHEI_Energy_3 * (1/4.184);
AHEI_KCAL_4 = AHEI_Energy_4 * (1/4.184);

run;
/* proc means data=UKB nmiss n min max mean; */
/* var AHEI_KCAL_: AHEI_Energy: ; */
/* run; */
/* proc freq data=UKB; */
/* table adj_nb_recall "20077-0.0"n; */
/* run; */

* Create dataset that only includes participants with one or more valid 24h recall with energy >= 100KCAL);
data AHEI;
set UKB;
	if adj_nb_recall = 0 then delete;
run;
* 210849 observations and 97 variables;
* n = 37 participants exluded due to having less than one valid 24h recall with reported energy >= 100 kcal;
/* proc means data=AHEI nmiss n min max mean; */
/* var AHEI_KCAL_: AHEI_Energy: ; */
/* run; */
/* proc freq data=AHEI; */
/* table adj_nb_recall "20077-0.0"n; */
/* run; */

************************************************
* 3. Adjust variables with serving as unit to according to the portion size selected by participants
************************************************;
* variables that need to be adjusted: vegetable,
								      fruit,
								      whole grain, 
								      nuts and legumes,
								      red and processed meat, 
  Note that SSB and Alcohol was not adjsuted as the questionnaire specified the specific unit i.e. small glass~125ml, sherry glass, can etc.) ; 

* reformatting UID 100010 to proper format;
* note that small portion is estimated to be 0.9 times that of serving size, 
			average portion        "         1        "                    ,
			larger portion         "         1.1      "                    ;		

%MACRO portion_adjustment (var_list=); *var_list: array of UID xxxxxx (NOT xxxxxx-x-x);  

	data AHEI;
	set AHEI;
 		%local i next_item;
		%do i=1 %to %sysfunc(countw(&var_list));
       	  %let next_item = %scan(&var_list, &i);
			
			* 24h recall 1;
			* if subject did not fill up portion size, then portion size equal to whatever was estimated;
			if "100010-0.0"n eq . then adj_&next_item._0 = &next_item._0;
			else if "100010-0.0"n ne . then do; 
				if "100010-0.0"n = 5 then adj_&next_item._0 = &next_item._0 * 0.9;
				else if "100010-0.0"n = 10 then adj_&next_item._0 = &next_item._0 * 1;
				else if "100010-0.0"n = 15 then adj_&next_item._0 = &next_item._0 * 1.1;
			end;
			
			* 24h recall 2;
			if "100010-1.0"n eq . then adj_&next_item._1 = &next_item._1;
			else if "100010-1.0"n ne . then do; 
				if "100010-1.0"n = 5 then adj_&next_item._1 = &next_item._1 * 0.9;
				else if "100010-1.0"n = 10 then adj_&next_item._1 = &next_item._1 * 1;
				else if "100010-1.0"n = 15 then adj_&next_item._1 = &next_item._1 * 1.1;
			end;
			
			* 24h recall 3;
			if "100010-2.0"n eq . then adj_&next_item._2 = &next_item._2;
			else if "100010-2.0"n ne . then do; 
				if "100010-2.0"n = 5 then adj_&next_item._2 = &next_item._2 * 0.9;
				else if "100010-2.0"n = 10 then adj_&next_item._2 = &next_item._2 * 1;
				else if "100010-2.0"n = 15 then adj_&next_item._2 = &next_item._2 * 1.1;
			end;
			
			* 24h recall 4;
			if "100010-3.0"n eq . then adj_&next_item._3 = &next_item._3;
			else if "100010-3.0"n ne . then do; 
				if "100010-3.0"n = 5 then adj_&next_item._3 = &next_item._3 * 0.9;
				else if "100010-3.0"n = 10 then adj_&next_item._3 = &next_item._3 * 1;
				else if "100010-3.0"n = 15 then adj_&next_item._3 = &next_item._3 * 1.1;
			end;
			
			if "100010-4.0"n eq . then adj_&next_item._4 = &next_item._4;
			else if "100010-4.0"n ne . then do; 
				if "100010-4.0"n = 5 then adj_&next_item._4 = &next_item._4 * 0.9;
				else if "100010-4.0"n = 10 then adj_&next_item._4 = &next_item._4 * 1;
				else if "100010-4.0"n = 15 then adj_&next_item._4 = &next_item._4 * 1.1;
			end;
		%end;
	run;
	
%MEND portion_adjustment;
%portion_adjustment(var_list=AHEI_Veg AHEI_Fruit AHEI_Grain AHEI_Ntlgm AHEI_Meat); *Alcohol and SSB won't be adjusted:AHEI_Alcohol AHEI_Ssb;

/* * tester; */
/* * the number of 0's should be the same; */
/* data tester;set AHEI; */
/* if _N_ <=10; */
/* run; */
/* proc freq data=tester;  */
/* table AHEI_Veg: adj_AHEI_Veg: AHEI_Fruit: adj_AHEI_Fruit: AHEI_Grain: adj_AHEI_Grain: AHEI_Ssb: adj_AHEI_Ssb: AHEI_Ntlgm: adj_AHEI_Ntlgm:  */
/* 	  AHEI_Meat: adj_AHEI_Meat: AHEI_Alcohol: adj_AHEI_Alcohol:; */
/* run; */
/* Proc means data=AHEI; */
/* var AHEI_Veg: adj_AHEI_Veg: AHEI_Fruit: adj_AHEI_Fruit: AHEI_Grain: adj_AHEI_Grain: AHEI_Ssb: adj_AHEI_Ssb: AHEI_Ntlgm: adj_AHEI_Ntlgm:   */
/*  	  AHEI_Meat: adj_AHEI_Meat: AHEI_Alcohol: adj_AHEI_Alcohol:; */
/* run; */
************************************************
* 4. FOR NON-NCI data only: calculate energy density for trans fat and PUFA
************************************************;

* verify if kcal's min is no less than 100kcal and there's no 0 in the AHEI_KCAL_ variables;
/* proc means data=AHEI nmiss n min ; */
/* var AHEI_KCAl_:; */
/* run; */
%MACRO fa_density;
	Data AHEI; 
	Set AHEI;
		%local i;
		%DO i=0 %TO 4; * days of 24h recall;
			if AHEI_KCAl_&i. ne . then do;
				* trans fat:orinally in g;
				AHEI_Transfat_energy_&i. = (AHEI_Transfat_&i. * 9 / AHEI_KCAl_&i.) * 100;
				* PUFA: originally in g;
				AHEI_Pufa_energy_&i. = (AHEI_Pufa_&i. * 9 / AHEI_KCAl_&i.) * 100;
			end;
			else if AHEI_KCAl_&i. eq . then do;
				AHEI_Transfat_energy_&i. = .;
				AHEI_Pufa_energy_&i. = .;
			end;
		%end;
	run;
%MEND fa_density;
%fa_density;
/* *tester; */
/* proc means data=ahei nmiss n min mean max; */
/* var AHEI_KCAL_0 AHEI_Transfat_0 AHEI_Transfat_energy_0 AHEI_Pufa_energy_0 */
/* 	AHEI_KCAL_1 AHEI_Transfat_1 AHEI_Transfat_energy_1 AHEI_Pufa_energy_1 */
/* 	AHEI_KCAL_2 AHEI_Transfat_2 AHEI_Transfat_energy_2 AHEI_Pufa_energy_2 */
/* 	AHEI_KCAL_3 AHEI_Transfat_3 AHEI_Transfat_energy_3 AHEI_Pufa_energy_3 */
/* 	AHEI_KCAL_4 AHEI_Transfat_4 AHEI_Transfat_energy_4 AHEI_Pufa_energy_4; */
/* run; */
* one participant had a missing AHEI_Transfat_3 value while indicating completing 24h recall instance 4,
  will consider this person hacing AHEI_transfat3 = 0 instead of 0;

data AHEI; set AHEI;
	if AHEI_Transfat_3 = . and AHEI_Energy_3 ne . then do;
		AHEI_Transfat_3 = 0 ;
		AHEI_Transfat_energy_3 = 0;
	end;
run;
/* proc means data=AHEI nmiss n min mean max; */
/* var AHEI_KCAL_0 AHEI_Transfat_0 AHEI_Transfat_energy_0 AHEI_Pufa_energy_0 */
/* 	AHEI_KCAL_1 AHEI_Transfat_1 AHEI_Transfat_energy_1 AHEI_Pufa_energy_1 */
/* 	AHEI_KCAL_2 AHEI_Transfat_2 AHEI_Transfat_energy_2 AHEI_Pufa_energy_2 */
/* 	AHEI_KCAL_3 AHEI_Transfat_3 AHEI_Transfat_energy_3 AHEI_Pufa_energy_3 */
/* 	AHEI_KCAL_4 AHEI_Transfat_4 AHEI_Transfat_energy_4 AHEI_Pufa_energy_4; */
/* run; */
Proc means data=AHEI;
var AHEI_Veg: adj_AHEI_Veg: AHEI_Fruit: adj_AHEI_Fruit: AHEI_Grain: adj_AHEI_Grain: AHEI_Ssb: adj_AHEI_Ssb: AHEI_Ntlgm: adj_AHEI_Ntlgm:  
 	  AHEI_Meat: adj_AHEI_Meat: AHEI_Alcohol: adj_AHEI_Alcohol: AHEI_KCAL: AHEI_Transfat_energy: AHEI_Pufa_energy:;
run;

************************************************
* 5. FOR NON-NCI data only: Averaging each AHEI components 
************************************************;
*Note that the NON-ADJUSTED SSB and Alcohol serving will be used as they questionnaire specified the 
	specific unit i.e. small glass~125ml, sherry glass, can etc.;
data AHEI; set AHEI;

* energy: kcal/d;
sum_AHEI_KCAL = sum(of AHEI_KCAL:);
avg_AHEI_KCAL = sum_AHEI_KCAL / adj_nb_recall;

* vegetable: serving/d;
sum_AHEI_Veg = sum(of adj_AHEI_Veg:);
avg_AHEI_Veg = sum_AHEI_Veg / adj_nb_recall;

* fruit: serving/d;
sum_AHEI_Fruit = sum(of adj_AHEI_Fruit:);
avg_AHEI_Fruit = sum_AHEI_Fruit / adj_nb_recall;

* whole grain: serving/d;
sum_AHEI_Grain = sum(of adj_AHEI_Grain:);
avg_AHEI_Grain = sum_AHEI_Grain / adj_nb_recall;

* ssb and fruit juice: serving/d;
** used non-serving size adjusted value;
sum_AHEI_Ssb = sum(of AHEI_Ssb:);
avg_AHEI_Ssb = sum_AHEI_Ssb / adj_nb_recall;

* nuts and legume: serving/d;
sum_AHEI_Ntlgm = sum(of adj_AHEI_Ntlgm:);
avg_AHEI_Ntlgm = sum_AHEI_Ntlgm / adj_nb_recall;

* processed meat: serving/d;
sum_AHEI_Meat = sum(of adj_AHEI_Meat:);
avg_AHEI_Meat = sum_AHEI_Meat / adj_nb_recall;

* trans-fat: % energy;
sum_AHEI_Transfat_energy = sum(of AHEI_Transfat_energy:);
avg_AHEI_Transfat_energy = sum_AHEI_Transfat_energy / adj_nb_recall;

* omega-3 long chain fat: g/d -> then transformed in mg/d;
sum_AHEI_Omega3 = sum(of AHEI_Omega3:);
avg_AHEI_Omega3 = sum_AHEI_Omega3 / adj_nb_recall;
avg_AHEI_Omega3_mg = avg_AHEI_Omega3 * 1000;

* PUFA: & energy;
sum_AHEI_Pufa_energy = sum(of AHEI_Pufa_energy:);
avg_AHEI_Pufa_energy = sum_AHEI_Pufa_energy / adj_nb_recall;

* sodium: mg/d;
sum_AHEI_Na = sum(of AHEI_Na:); 
avg_AHEI_Na = sum_AHEI_Na / adj_nb_recall;

* alcohol: drink/d;
** used non-serving size adjusted value;
sum_AHEI_Alcohol = sum(of AHEI_Alcohol:);
avg_AHEI_Alcohol = sum_AHEI_Alcohol / adj_nb_recall;

run;

proc means data=AHEI;
var sum_AHEI: avg_AHEI:;
run;
/* proc univariate data=AHEI; */
/* var avg_AHEI:; */
/* histogram /normal; */
/* run;  */

* find the cut off for first and last decile for sodium;
proc means data=AHEI min p10 p20 p30 p40 p50 p60 p70 p80 p90 max;
var avg_AHEI_Na;
run;

************************************************
* 6. AHEI-2010 Calculation 
************************************************;

* include SAS program contain AHEI2010 MACRO code;
%include "&codedir./02_diet_quality_AHEI/0_AHEI2010_macro_alcohol.sas"; /* original: 0_AHEI2010_macro.sas (earlier version, not in repository; see README) */

%AHEI2010 (indat=AHEI, 
		   gender="31-0.0"n, 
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
		   outdat=AHEI);

************************************************
* 7. Export into database: UKB_AHEI_Score
************************************************;

Data DB.UKB_AHEI_Score; set AHEI; RUN;
/* Proc contents data=AHEI; run; */

* UKB_AHEI_Score: n = 210,849. Included only participants with at least one VALID 24h-recall (VALID means energy by recall ≥ 100 kcal).
				  Dataset includes Processed AHEI-2010, its individual components, corrected number of valid 24h recall by participants,
				  individual intake of AHEI component by days of 24h recall, averaged intake of AHEI component by total number of valid 
				  24 recall.
				  This dataset can also be used for NCI calculation.



								     