/**********************************************************************
*   PRODUCT:   SAS
*   VERSION:   SAS 9.4
*   CREATOR:   HH
*   DATE:      20JUN24
*   GOAL:      Converting UKB Oxford variables into proper serving size
*              for AHEI preparation.
***********************************************************************/


/* ------------------------------------------------------------------
   PATHS: set these two before running. No data are included in this
   repository; &root. is the folder holding your UK Biobank-derived files.
   ------------------------------------------------------------------ */
%let root    = /path/to/UKB_project;          /* data folder           */
%let codedir = /path/to/GWIS-diet-quality-BMI; /* this repository       */

/* 1. load data */
*options symbolgen;  
OPTION mprint;
%include "&codedir./02_diet_quality_AHEI/0_Diet_Import.sas";
* n = 500, column = 842;

/* 2. data verification */
/* verify if the merging on xsv is proper by checking both eid are the same*/
/* note: the data was merged three time: UKB food data + UKB nutrient data (100117, 100118), and fatty acid (HH forgot to include it previously).
		 when merging data with xsv, xsv keep the variables that were used for merging (eids). Thus var788 and var843 were all eids.
		 eid VAR788 VAR843 should all have the same value in case of proper merge */
data a; set UKB (keep=eid VAR788 VAR843);
difference = eid-VAR788;
difference2 = eid-VAR843;
run;
proc means data=a;
var difference difference2;
run; 
* both eid and var788, VAR843 are the same -> proper merging;
* drop extra eid;
data UKB; set UKB (drop=VAR788 VAR843);
run; 
*n = 500, column = 846;

* verify variable type: convert all CHARACTER into NUMERIC variables for food category variables;
proc contents data=UKB out=vars noprint;
run; 
* some proc freq to verify if variables are properly imported, without truncation;
/* proc freq data=vars; */
/* table length; */
/* run; */
/* proc freq data=UKB; */
/* table '104000-0.0'n */
/* '104000-1.0'n */
/* '104000-2.0'n */
/* '104000-3.0'n */
/* '104000-4.0'n; */
/* run; */
/* proc freq data=UKB; */
/* table  */
/* '100190-0.0'n */
/* '100190-1.0'n */
/* '100190-2.0'n */
/* '100190-3.0'n */
/* '100190-4.0'n; */
/* run; */
/* proc freq data=UKB; */
/* table '20077-0.0'n; */
/* run; */


/* 3. serving conversion */

******************************
* 3.0 preparation
******************************;

Data Serving; set UKB;
run;

* import dataset contain unique UID and its corresponding AHEI categories;
PROC IMPORT 
datafile="&root./Food_categorization.xlsx"
OUT=Food_catalogue 
DBMS=xlsx 
  REPLACE;
  GETNAMES=YES; 
RUN;
proc freq data=Food_catalogue;
table AHEI_category;
run;
* convert UDI_header from numeric to char for SQL; 
data Food_catalogue (drop=UDI_header);
set Food_catalogue;
	UDI_header_char = put(UDI_header, 8.);
	rename UDI_header_char = UDI_header;
run;

* include SAS program contain FORMAT code;
%include "&codedir./02_diet_quality_AHEI/0_AHEI_Format.sas";

******************************
* 3.1 Vegetable: format 100017
******************************;
/* use SQL to create macro variable vegetable_list.  */
/* which contain a list of each UID labbeled as      */
/* "Vegetable" in data Food_catalogue                */
proc sql ;
	select trim(left(UDI_header)) into :vegetable_list separated by ' '
	from Food_catalogue
	where AHEI_category="Vegetable";
quit;

%Format100017(var_list=&vegetable_list.);

* tester;
/* proc freq data=UKB; */
/* table '104060-0.0'n  */
/* 	  '104080-3.0'n  */
/* 	  '104130-2.0'n  */
/* 	  '104180-4.0'n */
/* 	  '104230-1.0'n; */
/* run; */
/* proc freq data=serving; */
/* table '104060-0.0'n  */
/* 	  '104080-3.0'n  */
/* 	  '104130-2.0'n  */
/* 	  '104180-4.0'n */
/* 	  '104230-1.0'n; */
/* run; */

******************************
* 3.2 Fruit: format 100004
******************************;
proc sql ;
	select trim(left(UDI_header)) into :fruit_list separated by ' '
	from Food_catalogue
	where AHEI_category="Fruit";
quit;

%Format100004(var_list=&fruit_list.);

* tester;
/* proc freq data=UKB; */
/* table '104410-2.0'n  */
/* 	  '104460-3.0'n  */
/* 	  '104490-4.0'n  */
/* 	  '104530-0.0'n  */
/* 	  '104590-1.0'n; */
/* run; */
/* proc freq data=Serving; */
/* table '104410-2.0'n  */
/* 	  '104460-3.0'n  */
/* 	  '104490-4.0'n  */
/* 	  '104530-0.0'n  */
/* 	  '104590-1.0'n; */
/* run; */

******************************
* 3.3 Whole grain: includes whole grain food, bread, cereal/halfgrain cereal
******************************;

/* 3.3.1 Whole grain food: Format 100001 */
proc sql ;
	select trim(left(UDI_header)) into :wg_food_list separated by ' '
	from Food_catalogue
	where AHEI_category="Whole grain";
quit;

%Format100001(var_list=&wg_food_list.);

* tester;
/* proc freq data=UKB; */
/* table '102720-2.0'n  */
/* 	  '102740-3.0'n  */
/* 	  '102780-4.0'n  */
/* 	  '102720-0.0'n  */
/* 	  '102780-1.0'n; */
/* run; */
/* proc freq data=Serving; */
/* table '102720-2.0'n  */
/* 	  '102740-3.0'n  */
/* 	  '102780-4.0'n  */
/* 	  '102720-0.0'n  */
/* 	  '102780-1.0'n; */
/* run; */

/* 3.3.2: Bread: Sliced bread, baguette, bap, bread roll : Format 81, 100006 */

* reformating servings of consumption answered by the participants: format 100006;
%Format100006(var_list=100950 101020 101090 101160);
* tester;
/* proc freq data=UKB; */
/* table '100950-2.0'n  */
/* 	  '101020-3.0'n  */
/* 	  '101090-4.0'n  */
/* 	  '101160-0.0'n  */
/* 	  '101090-1.0'n; */
/* run; */
/* proc freq data=Serving; */
/* table '100950-2.0'n  */
/* 	  '101020-3.0'n  */
/* 	  '101090-4.0'n  */
/* 	  '101160-0.0'n  */
/* 	  '101090-1.0'n; */
/* run; */


* a macro that find total number of bread type selected by participants, the number of half grain, including granary brown mixed grain and seeded bread, 
  and full grain for each row, and sum them up;
%MACRO Sum_bread_type(uid=);
	%local i j;
	%DO i=0 %TO 4; * days of 24h recall;
		
		data serving; set serving;
			array testvals {*} "&&uid.-&&i..0"n "&&uid.-&&i..1"n "&&uid.-&&i..2"n "&&uid.-&&i..3"n "&&uid.-&&i..4"n;
				
				%do j=1 %to 5; * 5 is the length of array testvals;
					nb_half_&&uid._&&i.=sum(nb_half_&&uid._&&i., testvals{&&j.} in (2,4)); * half grain;
					nb_full_&&uid._&&i.=sum(nb_full_&&uid._&&i., testvals{&&j.} in (3)); * full grain;
					nb_all_&&uid._&&i.=sum(nb_all_&&uid._&&i., testvals{&&j.} in (1,2,3,4,5)); * total type of bread selected;
				%end;
		run;
			
	%END;
	
%MEND Sum_bread_type;


* a macro that loop through different type of bread and calculate 
  number of type consumed by participants, and number of serving of bread: FORMAT 81;
%MACRO Bread(var_list=);
	%local k next_item;
	%do k=1 %to %sysfunc(countw(&var_list));
         %let next_item = %scan(&var_list, &k);
         
         * calculate number of half grain and whole grain for different type of bread;
         %Sum_bread_type(uid=&next_item.);    
          
    %end;
%MEND Bread;

%Bread(var_list=20091 20092 20093 20094);
/* *tester; */
/* proc freq data=serving; */
/* table '20092-0'n: nb_half_20092: nb_full_20092: nb_20092: serving_20092: ; */
/* run; */

* Calculate adjusted serving for bread intake by bread type:
  number of serving selected by participants(non-adjusted based on selection of bread type) / total type of bread selected by participants, 
  then for half grain: multiply by number of half grain bread selected by participants * 0.5 (0.5 as it's half grain)
  then for full grain: multiply by number of whole grain bread selected by participants;
  
%Macro Adjust_serv_bread;
	Data serving;
	Set serving; 
		%local i;
		%DO i=0 %TO 4; * days of 24h recall;
		
			/* sliced bread: type = 20091; intake = 100950 */
			if  nb_all_20091_&i. ^= 0 then do;
				serving_half_100950_&i. = ("100950-&&i..0"n / nb_all_20091_&i. ) * nb_half_20091_&i. * 1/2;
				serving_full_100950_&i. = ("100950-&&i..0"n / nb_all_20091_&i. ) * nb_full_20091_&i. * 1;
				adj_serv_100950_&i. = serving_half_100950_&i. + serving_full_100950_&i.;
			end;			
			else adj_serv_100950_&i. = 0;
			
			/* Baguette:     type = 20092; intake = 101020 */
			if  nb_all_20092_&i. ^= 0 then do;
				serving_half_101020_&i. = ("101020-&&i..0"n / nb_all_20092_&i. ) * nb_half_20092_&i. * 1/2;
				serving_full_101020_&i. = ("101020-&&i..0"n / nb_all_20092_&i. ) * nb_full_20092_&i. * 1;
				adj_serv_101020_&i. = serving_half_101020_&i. + serving_full_101020_&i.;
			end;			
			else adj_serv_101020_&i. = 0;
			
			/* Bap:          type = 20093; intake = 101090 */
			if  nb_all_20093_&i. ^= 0 then do;
				serving_half_101090_&i. = ("101090-&&i..0"n / nb_all_20093_&i. ) * nb_half_20093_&i. * 1/2;
				serving_full_101090_&i. = ("101090-&&i..0"n / nb_all_20093_&i. ) * nb_full_20093_&i. * 1;
				adj_serv_101090_&i. = serving_half_101090_&i. + serving_full_101090_&i.;
			end;			
			else adj_serv_101090_&i. = 0;
			
			/* Bread roll:   type = 20094; intake = 101160 */
			if  nb_all_20094_&i. ^= 0 then do;
				serving_half_101160_&i. = ("101160-&&i..0"n / nb_all_20094_&i. ) * nb_half_20094_&i. * 1/2;
				serving_full_101160_&i. = ("101160-&&i..0"n / nb_all_20094_&i. ) * nb_full_20094_&i. * 1;
				adj_serv_101160_&i. = serving_half_101160_&i. + serving_full_101160_&i.;
			end;			
			else adj_serv_101160_&i. = 0;
			
		%END;
	run;
%mend;
%Adjust_serv_bread;

/* * tester; */
/* proc freq data=serving; */
/* table adj_serv:; */
/* run; */


/* 3.3.3 Cereal: Whole grain cereal Format 100001*/
proc sql;
	select trim(left(UDI_header)) into :whole_cereal_list separated by ' '
	from Food_catalogue
	where AHEI_category="Cereal";
quit;

%Format100001(var_list=&whole_cereal_list.);

/* * tester; */
/* proc freq data=UKB; */
/* table '100770-2.0'n  */
/* 	  '100800-3.0'n  */
/* 	  '100840-4.0'n  */
/* 	  '100850-0.0'n  */
/* 	  '100800-1.0'n; */
/* run; */
/* proc freq data=Serving; */
/* table '100770-2.0'n  */
/* 	  '100800-3.0'n  */
/* 	  '100840-4.0'n  */
/* 	  '100850-0.0'n  */
/* 	  '100800-1.0'n; */
/* run; */

/* 3.3.4 Cereal: Half grain cereal Format 100001 + Half_serving */

proc sql ;
	select trim(left(UDI_header)) into :half_cereal_list separated by ' '
	from Food_catalogue
	where AHEI_category="Halfgrain cereal";
quit;

%Format100001(var_list=&half_cereal_list.);
%half_serving(var_list=&half_cereal_list.);

* tester;
/* proc freq data=UKB; */
/* table '100810-2.0'n  */
/* 	  '100820-3.0'n  */
/* 	  '100810-4.0'n  */
/* 	  '100820-0.0'n  */
/* 	  '100810-1.0'n; */
/* run; */
/* proc freq data=Serving; */
/* table '100810-2.0'n  */
/* 	  '100820-3.0'n  */
/* 	  '100810-4.0'n  */
/* 	  '100820-0.0'n  */
/* 	  '100810-1.0'n; */
/* run; */

******************************
* 3.4 SSB and Juice: includes SSB and Juice
******************************;
/* 3.4.1 SSB: format 100006 */
proc sql ;
	select trim(left(UDI_header)) into :SSB_list separated by ' '
	from Food_catalogue
	where AHEI_category="SSB";
quit;

%Format100006(var_list=&SSB_list.);

* tester;
/* proc freq data=UKB; */
/* table '100170-2.0'n  */
/* 	  '100180-3.0'n  */
/* 	  '100170-4.0'n  */
/* 	  '100180-0.0'n  */
/* 	  '100170-1.0'n; */
/* run; */
/* proc freq data=Serving; */
/* table '100170-2.0'n  */
/* 	  '100180-3.0'n  */
/* 	  '100170-4.0'n  */
/* 	  '100180-0.0'n  */
/* 	  '100170-1.0'n; */
/* run; */

/* 3.4.2 Juice Format: 100006 */
proc sql ;
	select trim(left(UDI_header)) into :juice_list separated by ' '
	from Food_catalogue
	where AHEI_category="Juice";
quit;

%Format100006(var_list=&juice_list.);

* tester;
/* proc freq data=UKB; */
/* table '100190-2.0'n  */
/* 	  '100200-3.0'n  */
/* 	  '100210-4.0'n  */
/* 	  '100220-0.0'n  */
/* 	  '100200-1.0'n; */
/* run; */
/* proc freq data=Serving; */
/* table '100190-2.0'n  */
/* 	  '100200-3.0'n  */
/* 	  '100210-4.0'n  */
/* 	  '100220-0.0'n  */
/* 	  '100200-1.0'n; */
/* run; */

******************************
* 3.5 Nuts and legumes: Bean, Legume, Nuts and seeds, plant protein, peanut butter, hummus
******************************;

/* 3.5.1 Bean: Format 100017 */
proc sql ;
	select trim(left(UDI_header)) into :bean_list separated by ' '
	from Food_catalogue
	where AHEI_category="Bean";
quit;

%Format100017(var_list=&bean_list.);

/* * tester; */
/* proc freq data=UKB; */
/* table '104000-2.0'n  */
/* 	  '104110-3.0'n  */
/* 	  '104000-4.0'n  */
/* 	  '104110-0.0'n  */
/* 	  '104000-1.0'n; */
/* run; */
/* proc freq data=Serving; */
/* table '104000-2.0'n  */
/* 	  '104110-3.0'n  */
/* 	  '104000-4.0'n  */
/* 	  '104110-0.0'n  */
/* 	  '104000-1.0'n; */
/* run; */

/* 3.5.2 Legume: Format 100017 */
proc sql ;
	select trim(left(UDI_header)) into :legume_list separated by ' '
	from Food_catalogue
	where AHEI_category="Legume";
quit;

%Format100017(var_list=&legume_list.);

* tester;
/* proc freq data=UKB; */
/* table '104010-2.0'n  */
/* 	  '104010-3.0'n  */
/* 	  '104010-4.0'n  */
/* 	  '104010-0.0'n  */
/* 	  '104010-1.0'n; */
/* run; */
/* proc freq data=Serving; */
/* table '104010-2.0'n  */
/* 	  '104010-3.0'n  */
/* 	  '104010-4.0'n  */
/* 	  '104010-0.0'n  */
/* 	  '104010-1.0'n; */
/* run; */

/* 3.5.3 Nuts and seeds: Format 100003 */
proc sql ;
	select trim(left(UDI_header)) into :nuts_seed_list separated by ' '
	from Food_catalogue
	where AHEI_category="Nuts and seed";
quit;

%Format100003(var_list=&nuts_seed_list.);

* tester;
/* proc freq data=UKB; */
/* table '102440-2.0'n  */
/* 	  '102430-3.0'n  */
/* 	  '102410-4.0'n  */
/* 	  '102420-0.0'n  */
/* 	  '102450-1.0'n; */
/* run; */
/* proc freq data=Serving; */
/* table '102440-2.0'n  */
/* 	  '102430-3.0'n  */
/* 	  '102410-4.0'n  */
/* 	  '102420-0.0'n  */
/* 	  '102450-1.0'n; */
/* run; */

/* 3.5.4: Plant protein: Format 100004 */
proc sql ;
	select trim(left(UDI_header)) into :plant_protein_list separated by ' '
	from Food_catalogue
	where AHEI_category="plant protein";
quit;

%Format100004(var_list=&plant_protein_list.);

* tester;
/* proc freq data=UKB; */
/* table '103260-2.0'n  */
/* 	  '103270-3.0'n  */
/* 	  '103290-4.0'n  */
/* 	  '103270-0.0'n  */
/* 	  '103290-1.0'n; */
/* run; */
/* proc freq data=Serving; */
/* table '103260-2.0'n  */
/* 	  '103270-3.0'n  */
/* 	  '103290-4.0'n  */
/* 	  '103270-0.0'n  */
/* 	  '103290-1.0'n; */
/* run; */

/* 3.5.5 Peanut butter (334) and Hummus (336): coding 78 */
* a macro that find the number of peanut (334) and hummus (336) selection for each row, 
  and sum them up;
%MACRO peanut_hummus;
	%DO i=0 %TO 4; * days of 24h recall;
	
		data serving; set serving;
			array testvals {*} "20088-&&i..0"n "20088-&&i..1"n "20088-&&i..2"n "20088-&&i..3"n "20088-&&i..4"n
							   "20088-&&i..5"n "20088-&&i..6"n "20088-&&i..7"n "20088-&&i..8"n "20088-&&i..9"n 
							   "20088-&&i..10"n "20088-&&i..11"n "20088-&&i..12"n "20088-&&i..13"n "20088-&&i..14"n
							   "20088-&&i..15"n "20088-&&i..16"n;
				%do j=1 %to 17; * 17 is the length of array testvals;
					Serv_20088_&&i.=sum(Serv_20088_&&i., testvals{&&j.} in (334,336));
				%end;
		run;
		
	%END;
%MEND peanut_hummus;
%peanut_hummus;
			 
* tester;			 
/* proc freq data=serving; */
/* table  */
/* Serv_20088_0 '20088-0.0'n '20088-0.1'n '20088-0.2'n '20088-0.3'n '20088-0.4'n */
/* Serv_20088_1 '20088-1.0'n '20088-1.1'n '20088-1.2'n '20088-1.3'n '20088-1.4'n */
/* Serv_20088_2 '20088-2.0'n '20088-2.1'n '20088-2.2'n '20088-2.3'n '20088-2.4'n */
/* Serv_20088_3 '20088-3.0'n '20088-3.1'n '20088-3.2'n '20088-3.3'n '20088-3.4'n */
/* Serv_20088_4 '20088-4.0'n '20088-4.1'n '20088-4.2'n '20088-4.3'n '20088-4.4'n; */
/* run; */

***********************
* 3.6 Red and processed meat: Red meat, processed meat
***********************;

/* 3.6.1 Red meat: Format 100016 */
proc sql ;
	select trim(left(UDI_header)) into :red_meat_list separated by ' '
	from Food_catalogue
	where AHEI_category="Red meat";
quit;

%Format100016(var_list=&red_meat_list.);

* tester;
/* proc freq data=UKB; */
/* table '103020-2.0'n  */
/* 	  '103030-3.0'n  */
/* 	  '103040-4.0'n  */
/* 	  '103020-0.0'n  */
/* 	  '103040-1.0'n; */
/* run; */
/* proc freq data=Serving; */
/* table '103020-2.0'n  */
/* 	  '103030-3.0'n  */
/* 	  '103040-4.0'n  */
/* 	  '103020-0.0'n  */
/* 	  '103040-1.0'n; */
/* run; */

/* 3.6.2 Processed meat: Format 100016 */
proc sql ;
	select trim(left(UDI_header)) into :processed_meat_list separated by ' '
	from Food_catalogue
	where AHEI_category="Processed meat";
quit;

%Format100016(var_list=&processed_meat_list.);

* tester;
/* proc freq data=UKB; */
/* table '103010-2.0'n  */
/* 	  '103070-3.0'n  */
/* 	  '103080-4.0'n  */
/* 	  '103090-0.0'n  */
/* 	  '103070-1.0'n; */
/* run; */
/* proc freq data=Serving; */
/* table '103010-2.0'n  */
/* 	  '103070-3.0'n  */
/* 	  '103080-4.0'n  */
/* 	  '103090-0.0'n  */
/* 	  '103070-1.0'n; */
/* run; */

************************************
* 3.7 Alochol: wine, beer, sherry or fortified, liquior/other
************************************;

/* 3.7.1 Wine: Format 82 for glass size; Format 100006 for intake conversion */

* red :  100590 intake, 20096 size;
* white: 100670 intake, 20095 size;
* rose:  100630 intake, 20097 size;

* tester database;
/* data wine; set serving (keep='20095'n: '20096'n: '20097'n: '100590'n: '100630'n: '100670'n:); */
/* run; */

* serving conversion for white wine as white wine glass size was allowed to select up to three time;
%MACRO Format82_whitewine; *UID=20095;

	data serving;
	set serving;    
		%do k=0 %to 4; * number of 24h recall;
			
			*intance 0; 
			*small glass 125 ml = 1 serving;
		    if "20095-&&k..0"n = 1 then "adj_20095-&&k..0"n= 1;             
	        *medium glass 175 ml = 1.4 serving;
	        if "20095-&&k..0"n = 2 then "adj_20095-&&k..0"n = 1.4; 	        
	        *large glass 200 ml = 2 servings;
	        if "20095-&&k..0"n = 3 then "adj_20095-&&k..0"n = 2; 
	        
	        *intance 1; 
			*small glass 125 ml = 1 serving;
		    if "20095-&&k..1"n = 1 then "adj_20095-&&k..1"n= 1;             
	        *medium glass 175 ml = 1.4 serving;
	        if "20095-&&k..1"n = 2 then "adj_20095-&&k..1"n = 1.4; 	        
	        *large glass 200 ml = 2 servings;
	        if "20095-&&k..1"n = 3 then "adj_20095-&&k..1"n = 2; 
	        
	        *intance 2; 
			*small glass 125 ml = 1 serving;
		    if "20095-&&k..2"n = 1 then "adj_20095-&&k..2"n= 1;             
	        *medium glass 175 ml = 1.4 serving;
	        if "20095-&&k..2"n = 2 then "adj_20095-&&k..2"n = 1.4; 	        
	        *large glass 200 ml = 2 servings;
	        if "20095-&&k..2"n = 3 then "adj_20095-&&k..2"n = 2; 
	     %end;
	run;
%mend Format82_whitewine;
%Format82_whitewine;

*tester;
/* proc freq data=serving; */
/* table "20095"n:  adj_20095:; */
/* run; */

* a macro that find the number of WHITE WINE glass type selected by the participants, and sum them up;
%MACRO Sum_whitewine_glass(uid=);
	%local i j;
	%DO i=0 %TO 4; * days of 24h recall;
		
		data serving; set serving;
			array testvals {*} "&&uid.-&&i..0"n "&&uid.-&&i..1"n "&&uid.-&&i..2"n;
				
				%do j=1 %to 3; * 3 is the length of array testvals;
					glass_type_&&uid._&&i.=sum(glass_type_&&uid._&&i., testvals{&&j.} in (1,2,3)); 
				%end;
		run;
			
	%END;
	
%MEND Sum_whitewine_glass;
%Sum_whitewine_glass(uid=20095);
/* *tester; */
/* proc freq data=serving; */
/* table glass_type_20095:; */
/* run; */


* serving conversion for RED and ROSE wine as these wine glass size was allowed to select up to TWO time;
%MACRO Format82_otherwine(uid=);

	data serving;
	set serving;    
		%do k=0 %to 4; * number of 24h recall;
			
			*intance 0; 
			*small glass 125 ml = 1 serving;
		    if "&&uid.-&&k..0"n = 1 then "adj_&&uid.-&&k..0"n= 1;             
	        *medium glass 175 ml = 1.4 serving;
	        if "&&uid.-&&k..0"n = 2 then "adj_&&uid.-&&k..0"n = 1.4; 	        
	        *large glass 200 ml = 2 servings;
	        if "&&uid.-&&k..0"n = 3 then "adj_&&uid.-&&k..0"n = 2; 
	        
	        *intance 1; 
			*small glass 125 ml = 1 serving;
		    if "&&uid.-&&k..1"n = 1 then "adj_&&uid.-&&k..1"n= 1;             
	        *medium glass 175 ml = 1.4 serving;
	        if "&&uid.-&&k..1"n = 2 then "adj_&&uid.-&&k..1"n = 1.4; 	        
	        *large glass 200 ml = 2 servings;
	        if "&&uid.-&&k..1"n = 3 then "adj_&&uid.-&&k..1"n = 2; 

	     %end;
	run;
%mend Format82_otherwine;
%Format82_otherwine(uid=20096); *red wine;
%Format82_otherwine(uid=20097); *Rose wine;
*tester;
/* proc freq data=serving; */
/* table "20096-0"n:  "adj_20096-0"n: "20097-3"n:  "adj_20097-3"n:; */
/* run; */

* a macro that find the number of OTHER WINE glass type selected by the participants, and sum them up;
%MACRO Sum_otherwine_glass(uid=);
	%local i j;
	%DO i=0 %TO 4; * days of 24h recall;
		
		data serving; set serving;
			array testvals {*} "&&uid.-&&i..0"n "&&uid.-&&i..1"n;
				
				%do j=1 %to 2; * 2 is the length of array testvals;
					glass_type_&&uid._&&i.=sum(glass_type_&&uid._&&i., testvals{&&j.} in (1,2,3)); 
				%end;
		run;
			
	%END;
	
%MEND Sum_otherwine_glass;
%Sum_otherwine_glass(uid=20096);
%Sum_otherwine_glass(uid=20097);
/* *tester; */
/* proc freq data=serving; */
/* table glass_type_20096: glass_type_20097:; */
/* run; */

* Glass type conversion for 20095, 20096, 20097; 
* if participants selected x number of glass type, sum of serving up and divided by x to get an average;
* the temp_: variables will be used to multiply with the actual number of serving taken by participants;

%MACRO temp_wine_glass_serving(uid=);

data serving;
set serving; 

	%LOCAL i;
	%DO i=0 %TO 4; * number of 24h recall;
	
		if glass_type_&&uid._&&i. = 0 then temp_serving_&&uid._&&i. = 0;

		else if glass_type_&&uid._&&i. =1 then temp_serving_&&uid._&&i. = sum(of "adj_&&uid.-&&i."n:) / 1; 

		else if glass_type_&&uid._&&i. =2 then temp_serving_&&uid._&&i. = sum(of "adj_&&uid.-&&i."n:) / 2;

		else if glass_type_&&uid._&&i. =3 then temp_serving_&&uid._&&i. = sum(of "adj_&&uid.-&&i."n:) / 3;
		
	%END;

run;

%MEND temp_wine_glass_serving;
%temp_wine_glass_serving(uid=20095);  *white wine;
%temp_wine_glass_serving(uid=20096);  *red wine;
%temp_wine_glass_serving(uid=20097);  *rose wine;
* tester;
/* proc freq data=serving; */
/* table 'temp_serving_20095'n: 'temp_serving_20096'n: 'temp_serving_20097'n:; */
/* run; */
/* data wine; */
/* set serving(keep="20095"n: "adj_20095"n: glass_type_20095: temp_serving_20095:); */
/* run; */

* intake conversion: Format 100006;
%Format100006(var_list=100590 100630 100670);
* tester;
/* proc freq data=UKB; */
/* table '100590-2.0'n  */
/* 	  '100630-3.0'n  */
/* 	  '100670-4.0'n  */
/* 	  '100670-0.0'n  */
/* 	  '100590-1.0'n; */
/* run; */
/* proc freq data=Serving; */
/* table '100590-2.0'n  */
/* 	  '100630-3.0'n  */
/* 	  '100670-4.0'n  */
/* 	  '100670-0.0'n  */
/* 	  '100590-1.0'n; */
/* run; */


* finalizing formatting of wine by multiplying selected number of glass (100xxx) with
  the average of selected glass type/size of glass (200xx);
%MACRO Wine_formating;

	data serving;
	set serving;	
		%LOCAL i;
		%DO i=0 %to 4; *number of 24h recall;
			*red wine: 100590 intake, 20096 size;
			serv_100590_&&i. = "100590-&&i..0"n * temp_serving_20096_&&i.;
			
			*white wine: 100670 intake, 20095 size;
			serv_100670_&&i. = "100670-&&i..0"n * temp_serving_20095_&&i.;
			
			* rose:  100630 intake, 20097 size;
			serv_100630_&&i. = "100630-&&i..0"n * temp_serving_20097_&&i.;		
		%END;
	run;

%MEND Wine_formating;
%Wine_formating;

%MACRO Wine_formating;

	data serving;
	set serving;	
		%LOCAL i;
		%DO i=0 %to 4; *number of 24h recall;
			*red wine: 100590 intake, 20096 size;
			if temp_serving_20096_&&i. ^= 0 then
				serv_100590_&&i. = "100590-&&i..0"n * temp_serving_20096_&&i.;
			else if temp_serving_20096_&&i. = 0 then
				serv_100590_&&i. = "100590-&&i..0"n * 1; *if subject selected intake of wine, but forgot to select glass size, assume using small wine glass (= 1 serving);
			
			*white wine: 100670 intake, 20095 size;
			if temp_serving_20095_&&i. ^= 0 then
				serv_100670_&&i. = "100670-&&i..0"n * temp_serving_20095_&&i.;
			else if temp_serving_20095_&&i. = 0 then
				serv_100670_&&i. = "100670-&&i..0"n * 1; *if subject selected intake of wine, but forgot to select glass size, assume using small wine glass (= 1 serving);

			* rose:  100630 intake, 20097 size;
			if temp_serving_20097_&&i. ^= 0 then			
				serv_100630_&&i. = "100630-&&i..0"n * temp_serving_20097_&&i.;		
			else if temp_serving_20097_&&i. = 0 then	
				serv_100630_&&i. = "100630-&&i..0"n * 1; *if subject selected intake of wine, but forgot to select glass size, assume using small wine glass (= 1 serving);
		%END;
	run;

%MEND Wine_formating;
%Wine_formating;

* tester: the number of 0's should be matching;
/* proc freq data=UKB; */
/* table '100590-2.0'n  */
/* 	  '100630-3.0'n  */
/* 	  '100670-4.0'n  */
/* 	  '100670-0.0'n  */
/* 	  '100590-1.0'n; */
/* run; */
/* proc freq data=Serving; */
/* table 'serv_100590_2'n  */
/* 	  'serv_100630_3'n  */
/* 	  'serv_100670_4'n  */
/* 	  'serv_100670_0'n  */
/* 	  'serv_100590_1'n; */
/* run; */


/* 3.7.2: Beer Format 100006, need to be MODIFIED basde on AHEI (US) beer definition */
%Format100006_beer(var_list=100710);
* tester;
/* proc freq data=UKB; */
/* table '100710-2.0'n  */
/* 	  '100710-3.0'n  */
/* 	  '100710-4.0'n  */
/* 	  '100710-0.0'n  */
/* 	  '100710-1.0'n; */
/* run; */
/* proc freq data=Serving; */
/* table '100710-2.0'n  */
/* 	  '100710-3.0'n  */
/* 	  '100710-4.0'n  */
/* 	  '100710-0.0'n  */
/* 	  '100710-1.0'n; */
/* run; */

/* 3.7.3: Sherry, port or fortified wine, Liquor, Other alcohol: Format 100006 */
%Format100006(var_list=100720 100730 100740);
* tester;
/* proc freq data=UKB; */
/* table '100730-3.0'n  */
/* 	  '100740-0.0'n  */
/* 	  '100720-4.0'n  */
/* 	  '100720-2.0'n  */
/* 	  '100730-1.0'n; */
/* run; */
/* proc freq data=Serving; */
/* table '100730-3.0'n  */
/* 	  '100740-0.0'n  */
/* 	  '100720-4.0'n  */
/* 	  '100720-2.0'n  */
/* 	  '100730-1.0'n; */
/* run; */

************************************************************
* END OF UKB SERVING CONVERSION                            *
************************************************************;
