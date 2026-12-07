/*********************************************************************/
/*********************************************************************/
/*                                                                   */
/*             THE ALTERNATIVE HEI-2010 SCORING MACRO                */                                               
/*   (original article: https://pubmed.ncbi.nlm.nih.gov/22513989/)   */
/*********************************************************************/
/*                  VERSION 1         07/09/2024                     */
/*                                                                   */
/*                  Author: Hannah Han                  	 		 */
/* 			 		Contact: yang.han3@mail.mcgill.ca 				 */
/*                                                                   */
/* This AHEI-2010 macro is to be used to calculate AHEI-2010		 */
/* component and total scores.                        			     */
/*																	 */
/* This macro is adapted from hei2010.score.macro.sas which is a 	 */
/* SAS macro to calcualte HEI-2010 published on NCI.			     */
/*																	 */
/* The macro requires an input dataset with variables for each of    */
/* the AHEI-2010 components, noted below.                            */
/*                                                                   */
/* The resulting dataset, which is named by the user, contains the   */
/* same variables as the supplied dataset, and creates 11 new        */
/* variables. These include:					   				     */		    
/*                                                                   */
/*   Scores for the 11 components of the AHEI-2010.                  */
/*                                                                   */
/*   The total HEI-2010 score, which is the sum of the               */
/*    scores for the 11 components.                                  */
/*                                                                   */
/*                                                                   */
/* It is very important for the user to specify variable that		 */
/* indicate the gender of the participants.                          */
/* Please set:														 */
/*	 Female as 0 (numeric)											 */
/*	 Male as 1 (numeric)											 */
/*                                                                   */
/* The threshold for whole grain calculation has been set to:		 */
/* 	  Women: 5 servings which is equivalent to 75g                   */  
/* 	  Men:   6 servings which is equivalent to 90g                   */  
/*                                                                   */
/* The min and max cutoff for sodium need to be updated depending 	 */
/* on the sodium's lowest and highest decile cut-off.				 */
/*																	 */                                                                    
/* The syntax for calling the macro is:                              */
/*                                                                   */
/* %AHEI2010                                                         */
/* (indat=, gender=, kcal=, veg_serv=, fruit_serv=, wg_serv=, 		 */
/*	  ssb_serv=, ntlgm_serv=, meat_serv=, transfat_kcal=,     		 */
/*    omega3_mg=, pufa_kcal=, sodium_rank=, alcohol_serv=, outdat=); */
/*                                                                   */
/*  where                                                            */
/*                                                                   */
/*   "indat"        * Specifies the dataset to be used.              */
/*                                                                   */
/*   "gender"       * Specifies the gender of participants           */
/*                                                                   */
/*   "kcal"         * Specifies the total calories intake (kcal)     */
/*                                                                   */
/*   "veg_serv"     * Specifies the serving number of all vegetable  */
/*                      except potatoes and legume.					 */
/*                                                                   */
/*   "fruit_serv"   * Specifies the serving number of whole fruit    */
/*                      without including fruit juice.     		     */
/*                                                                   */
/*   "wg_serv"      * Specifies the serving number of whole grain    */
/*                      food instead of g of whole grain inside 	 */
/*                      different food containing whole grain.   	 */
/*                                                                   */
/*   "ssb_serv"     * Specifies the serving number of soda,  		 */
/*						fruit drink, and fruit juice.  				 */
/*                                                                   */
/*   "ntlgm_serv"   * Specifies the serving number of Nuts, seeds 	 */
/*						legumes, and vegetable protein (i.e. peanut  */
/*						butter and hummus. 							 */
/*                                                                   */
/*   "meat_serv"    * Specifies the serving number of red and 		 */
/*						processed meat. 							 */
/*                                                                   */
/*   "transfat_kcal"* Specifies the energy density of trans fat      */
/*                       in % of energy.              			     */
/*                                                                   */
/*   "omega3_mg"    * Specifies long chain omega-3 fat intake        */
/*                       EPA+DHA in mg/d.     						 */
/*                                                                   */
/*   "pufa_kcal"    * Specifies the energy density of PUFA in %      */
/*						 of energy w/o including EPA or DHA intake.  */
/*                                                                   */
/*   "sodium_mg.    * Specifies sodium in mg.           			 */
/*                                                                   */
/*   "alcohol_serv" * Specifies the serving number (drink/d) of      */
/*						 alcohol intake.  							 */
/*                                                                   */                                                                 
/*   "outdat"       * Specifies the name of the resulting dataset.   */
/*                                                                   */                                                                  
/* Caution:  variable names "SODMAX", "SODMIN", "SODMED",            */
/*   "SOFAMIN", "SOFAMAX" are reserved for this macro.               */
/*                                                                   */
/*                                                                   */
/*********************************************************************/




%macro AHEI2010 (indat=, gender=, kcal=, veg_serv=, fruit_serv=, wg_serv=, ssb_serv=, ntlgm_serv=, 
						meat_serv=, transfat_kcal=,omega3_mg=, pufa_kcal=, sodium_mg=, alcohol_serv=, outdat=);

* note that for memory efficiency, the percile related steps were run outside of the macro;
*get the first and last decile of SSB intake;
/*proc univariate data=&indat noprint;*/
/*   var avg_AHEI_Na;*/
/*   output out=decile pctlpre=P_ pctlpts= 10, 90;*/
/*   run;*/
/*data decile;*/
/*   set decile end=lr;*/
/*   if lr then call symputx('p10', p_10);*/
/*   if lr then call symputx('p90', p_90);*/
/*run;*/
/* %put &p10.; */
/* %put &p90.; */

* macro for AHEI;
data &outdat (drop=SSBMIN SSBMAX MEATMIN MEATMAX TFMIN TFMAX PUFAMIN PUFAMAX NAMIN NAMAX);
  set &indat;

IF &KCAL ne 0 THEN DO;	
  * 1.vegetable;
  IF &veg_serv < 5 and &veg_serv > 0 then 
  	HEIX1_VEG=10*(&veg_serv/5);
  ELSE IF &veg_serv >= 5 THEN HEIX1_VEG=10;
  ELSE IF &veg_serv = 0 THEN HEIX1_VEG=0;
  
  * 2.fruit;
  IF &fruit_serv < 4 and &fruit_serv > 0 then 
  	HEIX2_FRUIT=10*(&fruit_serv/4);
  ELSE IF &fruit_serv >= 4 THEN HEIX2_FRUIT=10;
  ELSE IF &fruit_serv = 0 THEN HEIX2_FRUIT=0;
  
  * 3.whole grain;
  IF &gender = 0 THEN DO; *female;
	  if &wg_serv < 5 and &wg_serv > 0 then 
	  	HEIX3_WHOLEGRAIN=10*(&wg_serv/5);
	  else if &wg_serv >= 5 then HEIX3_WHOLEGRAIN=10;
	  else if &wg_serv = 0 then HEIX3_WHOLEGRAIN=0;
  END;
  ELSE IF &gender = 1 THEN DO; *male;
  	  if &wg_serv < 6 and &wg_serv > 0 then 
	  	HEIX3_WHOLEGRAIN=10*(&wg_serv/6);
	  else if &wg_serv >= 6 then HEIX3_WHOLEGRAIN=10;
	  else if &wg_serv = 0 then HEIX3_WHOLEGRAIN=0;
  END;

  * 4.SSB;
  SSBMIN=0;
  SSBMAX=1; 
  IF &ssb_serv <= SSBMIN THEN HEIX4_SSB=10;
    ELSE IF &ssb_serv >= SSBMAX THEN HEIX4_SSB=0;
    ELSE HEIX4_SSB = 10 - ( 10* (&ssb_serv-SSBMIN) / (SSBMAX-SSBMIN) ); 
    
  * 5.Nuts and legume;
  IF &ntlgm_serv < 1 and &ntlgm_serv > 0 then 
  	HEIX5_NTLGM=10*(&ntlgm_serv/1);
  ELSE IF &ntlgm_serv >= 1 THEN HEIX5_NTLGM=10;
  ELSE IF &ntlgm_serv = 0 THEN HEIX5_NTLGM=0;
  
  * 6.Red and processed meat;
  MEATMIN=0;
  MEATMAX=1.5; 
  IF &meat_serv <= MEATMIN THEN HEIX6_MEAT=10;
    ELSE IF &meat_serv >= MEATMAX THEN HEIX6_MEAT=0;
    ELSE HEIX6_MEAT = 10 - ( 10* (&meat_serv-MEATMIN) / (MEATMAX-MEATMIN) ); 
    
  * 7. Trans fat;
  TFMIN=0.5;
  TFMAX=4; 
  IF &transfat_kcal <= TFMIN THEN HEIX7_TRANSFAT=10;
    ELSE IF &transfat_kcal >= TFMAX THEN HEIX7_TRANSFAT=0;
    ELSE HEIX7_TRANSFAT = 10 - ( 10* (&transfat_kcal-TFMIN) / (TFMAX-TFMIN) ); 
    
  * 8. long chain omega-3 fat;
  IF &omega3_mg < 250 and &omega3_mg > 0 then 
  	HEIX8_OMEGA3=10*(&omega3_mg/250);
  ELSE IF &omega3_mg >= 250 THEN HEIX8_OMEGA3=10;
  ELSE IF &omega3_mg = 0 THEN HEIX8_OMEGA3=0;
  
  * 9. PUFA;
  PUFAMIN=2;
  PUFAMAX=10;
  if &pufa_kcal >= PUFAMAX THEN HEIX9_PUFA=10;
  else if &pufa_kcal <= PUFAMIN THEN HEIX9_PUFA=0;
  else HEIX9_PUFA=10* ( (&pufa_kcal-PUFAMIN) / (PUFAMAX-PUFAMIN) );

  * 10. Sodium;
  NAMIN=&p10.; *lowest decile cutoff;
  NAMAX=&p90.; *highest decile cutoff;	
  IF &sodium_mg <= NAMIN THEN HEIX10_NA=10;
    ELSE IF &sodium_mg >= NAMAX THEN HEIX10_NA=0;
    ELSE HEIX10_NA = 10 - ( 10* (&sodium_mg-NAMIN) / (NAMAX-NAMIN) );  

  * 11. Alcohol;
  IF &gender = 0 THEN DO; *female;
	  if &alcohol_serv = 0 then HEIX11_ALCOHOL = 2.5;
	  else if &alcohol_serv > 0 and &alcohol_serv < 0.5 then HEIX11_ALCOHOL = 5;
	  else if &alcohol_serv >= 0.5 and &alcohol_serv <=1.5 then HEIX11_ALCOHOL = 10;
	  else if &alcohol_serv > 1.5 and &alcohol_serv < 2 then HEIX11_ALCOHOL = 5;
	  else if &alcohol_serv >= 2 and &alcohol_serv < 2.5 then HEIX11_ALCOHOL = 2.5;
	  else if &alcohol_serv >= 2.5 then HEIX11_ALCOHOL = 0;
  END; 
  ELSE IF &gender = 1 THEN DO; *male;
  	  if &alcohol_serv = 0 then HEIX11_ALCOHOL = 2.5;
	  else if &alcohol_serv > 0 and &alcohol_serv < 0.5 then HEIX11_ALCOHOL = 5;
	  else if &alcohol_serv >= 0.5 and &alcohol_serv <=2 then HEIX11_ALCOHOL = 10;
	  else if &alcohol_serv > 2 and &alcohol_serv < 2.5 then HEIX11_ALCOHOL = 5;
	  else if &alcohol_serv >= 2.5 and &alcohol_serv < 3.5 then HEIX11_ALCOHOL = 2.5;
	  else if &alcohol_serv >= 3.5 then HEIX11_ALCOHOL = 0;	  	
  END;
END;  
ELSE IF &kcal=0 THEN DO;
	  HEIX1_VEG=0; HEIX2_FRUIT=0; HEIX3_WHOLEGRAIN=0; HEIX4_SSB=0; HEIX5_NTLGM=0; HEIX6_MEAT=0; 
	  HEIX7_TRANSFAT=0; HEIX8_OMEGA3=0; HEIX9_PUFA=0; HEIX10_NA=0; HEIX11_ALCOHOL=0; 
END;

*Calculate AHEI-2010 total score
total AHEI-2010 score is the sum of 11 AHEI component scores;

AHEI2010_TOTAL_SCORE_NCI = HEIX1_VEG + HEIX2_FRUIT + HEIX3_WHOLEGRAIN + HEIX4_SSB + HEIX5_NTLGM + 
					  HEIX6_MEAT + HEIX7_TRANSFAT + HEIX8_OMEGA3 + HEIX9_PUFA + HEIX10_NA + HEIX11_ALCOHOL ;


LABEL AHEI2010_TOTAL_SCORE_NCI='TOTAL AHEI-2010 SCORE using NCI'
      HEIX1_VEG='AHEI-2010 COMPONENT 1 TOTAL VEGETABLES'
      HEIX2_FRUIT='AHEI-2010 COMPONENT 2 WHOLE FRUIT'
      HEIX3_WHOLEGRAIN='AHEI-2010 COMPONENT 3 WHOLE GRAIN'
      HEIX4_SSB='AHEI-2010 COMPONENT 4 SUGAR SWEETENED BEVERAGES AND JUICE'
      HEIX5_NTLGM='AHEI-2010 COMPONENT 5 NUTS AND LEGUMES' 
      HEIX6_MEAT='AHEI-2010 COMPONENT 6 RED AND PROCESSED MEAT'
      HEIX7_TRANSFAT='AHEI-2010 COMPONENT 7 TRANS FAT % ENERGY' 
      HEIX8_OMEGA3='AHEI-2010 COMPONENT 8 LONG CHAIN OMEGA3'
      HEIX9_PUFA='AHEI-2010 COMPONENT 9 PUFA'
      HEIX10_NA='AHEI-2010 COMPONENT 10 SODIUM'
      HEIX11_ALCOHOL='AHEI-2010 COMPONENT 11 ALCOHOL'
      ;

run;


%mend AHEI2010;




/*  END OF THE AHEI2010 MACRO                                       */
/*******************************************************************/



