/**********************************************************************
*   PRODUCT:   SAS
*   VERSION:   SAS 9.4
*   CREATOR:   HH
*   DATE:      20JUN24
*   GOAL:      Code to convert UKB data-coding into servings that will 
*			   be used for AHEI calculation
*   Included Format: 
*			   Format100001
*			   Format100003
*			   Format100004
*			   Format100006 or Format100006_beer
*			   Format100016
* 			   Format100017
* 			   half_serving: macro to divide all serving by half
***********************************************************************/


/* This file is %included by other scripts, which define &root. and &codedir. */

*******************
* Format100001.   *
*******************;
/* Macro to convert variables with data-coding 100001 (see UKB)  */
%MACRO Format100001 (var_list=); *var_list: array of UID xxxxxx (NOT xxxxxx-x-x);  

	data serving;
	set Serving;
 		%local i next_item;
		%do i=1 %to %sysfunc(countw(&var_list));
       	  %let next_item = %scan(&var_list, &i);
     			* 24h recall #1;
     			if "&&next_item.-0.0"n eq 555 then "&&next_item.-0.0"n = 0.5;
     			if "&&next_item.-0.0"n eq 1   then "&&next_item.-0.0"n = 1;
     			if "&&next_item.-0.0"n eq 200 then "&&next_item.-0.0"n = 2.5;
     			if "&&next_item.-0.0"n eq .   then "&&next_item.-0.0"n = 0;
     			
     			* 24h recall #2;
     			if "&&next_item.-1.0"n eq 555 then "&&next_item.-1.0"n = 0.5;
     			if "&&next_item.-1.0"n eq 1   then "&&next_item.-1.0"n = 1;
     			if "&&next_item.-1.0"n eq 200 then "&&next_item.-1.0"n = 2.5;
     			if "&&next_item.-1.0"n eq .   then "&&next_item.-1.0"n = 0;
     			
     			* 24h recall #3;
     			if "&&next_item.-2.0"n eq 555 then "&&next_item.-2.0"n = 0.5;
     			if "&&next_item.-2.0"n eq 1   then "&&next_item.-2.0"n = 1;
     			if "&&next_item.-2.0"n eq 200 then "&&next_item.-2.0"n = 2.5;
     			if "&&next_item.-2.0"n eq .   then "&&next_item.-2.0"n = 0;
     			
      			* 24h recall #4;
     			if "&&next_item.-3.0"n eq 555 then "&&next_item.-3.0"n = 0.5;
     			if "&&next_item.-3.0"n eq 1   then "&&next_item.-3.0"n = 1;
     			if "&&next_item.-3.0"n eq 200 then "&&next_item.-3.0"n = 2.5;
     			if "&&next_item.-3.0"n eq .   then "&&next_item.-3.0"n = 0;


      			* 24h recall #5;
     			if "&&next_item.-4.0"n eq 555 then "&&next_item.-4.0"n = 0.5;
     			if "&&next_item.-4.0"n eq 1   then "&&next_item.-4.0"n = 1;
     			if "&&next_item.-4.0"n eq 200 then "&&next_item.-4.0"n = 2.5;
     			if "&&next_item.-4.0"n eq .   then "&&next_item.-4.0"n = 0;
     	 %end;
	run;   		

%MEND Format100001;


*******************
* Format100003.   *
*******************;
/* Macro to convert variables with data-coding 100003 (see UKB)  */
%MACRO Format100003 (var_list=); *var_list: array of UID xxxxxx (NOT xxxxxx-x-x);  

 	data serving;
 	set Serving;
		%local i next_item;
		%do i=1 %to %sysfunc(countw(&var_list));
	         %let next_item = %scan(&var_list, &i);         		
         			* 24h recall #1;
         			if "&&next_item.-0.0"n eq 555 then "&&next_item.-0.0"n = 0.5;
         			if "&&next_item.-0.0"n eq 1   then "&&next_item.-0.0"n = 1;
         			if "&&next_item.-0.0"n eq 2   then "&&next_item.-0.0"n = 2;
         			if "&&next_item.-0.0"n eq 300 then "&&next_item.-0.0"n = 3.5;
         			if "&&next_item.-0.0"n eq .   then "&&next_item.-0.0"n = 0;
         			
         			* 24h recall #2;
         			if "&&next_item.-1.0"n eq 555 then "&&next_item.-1.0"n = 0.5;
         			if "&&next_item.-1.0"n eq 1   then "&&next_item.-1.0"n = 1;
         			if "&&next_item.-1.0"n eq 2   then "&&next_item.-1.0"n = 2;
         			if "&&next_item.-1.0"n eq 300 then "&&next_item.-1.0"n = 3.5;
         			if "&&next_item.-1.0"n eq .   then "&&next_item.-1.0"n = 0;
         			
         			* 24h recall #3;
         			if "&&next_item.-2.0"n eq 555 then "&&next_item.-2.0"n = 0.5;
         			if "&&next_item.-2.0"n eq 1   then "&&next_item.-2.0"n = 1;
         			if "&&next_item.-2.0"n eq 2   then "&&next_item.-2.0"n = 2;
          			if "&&next_item.-2.0"n eq 300 then "&&next_item.-2.0"n = 3.5;
         			if "&&next_item.-2.0"n eq .   then "&&next_item.-2.0"n = 0;
         			
          			* 24h recall #4;
         			if "&&next_item.-3.0"n eq 555 then "&&next_item.-3.0"n = 0.5;
         			if "&&next_item.-3.0"n eq 1   then "&&next_item.-3.0"n = 1;
         			if "&&next_item.-3.0"n eq 2   then "&&next_item.-3.0"n = 2;
          			if "&&next_item.-3.0"n eq 300 then "&&next_item.-3.0"n = 3.5;
         			if "&&next_item.-3.0"n eq .   then "&&next_item.-3.0"n = 0;

          			* 24h recall #5;
         			if "&&next_item.-4.0"n eq 555 then "&&next_item.-4.0"n = 0.5;
         			if "&&next_item.-4.0"n eq 1   then "&&next_item.-4.0"n = 1;
         			if "&&next_item.-4.0"n eq 2   then "&&next_item.-4.0"n = 2;
         			if "&&next_item.-4.0"n eq 300 then "&&next_item.-4.0"n = 3.5;
         			if "&&next_item.-4.0"n eq .   then "&&next_item.-4.0"n = 0;
    	%END;
	run;
         		
%MEND Format100003;

*******************
* Format100004.   *
*******************;
/* Macro to convert variables with data-coding 100004 (see UKB)  */
%MACRO Format100004 (var_list=); *var_list: array of UID xxxxxx (NOT xxxxxx-x-x);  
    
 	data serving;
 	set Serving;
	 	%local i next_item;
		%do i=1 %to %sysfunc(countw(&var_list));
	         %let next_item = %scan(&var_list, &i);        		
         			* 24h recall #1;
         			if "&&next_item.-0.0"n eq 555 then "&&next_item.-0.0"n = 0.5;
         			if "&&next_item.-0.0"n eq 1   then "&&next_item.-0.0"n = 1;
         			if "&&next_item.-0.0"n eq 2   then "&&next_item.-0.0"n = 2;
         			if "&&next_item.-0.0"n eq 3   then "&&next_item.-0.0"n = 3;
         			if "&&next_item.-0.0"n eq 400 then "&&next_item.-0.0"n = 4.5;
         			if "&&next_item.-0.0"n eq .   then "&&next_item.-0.0"n = 0;
         			
         			* 24h recall #2;
         			if "&&next_item.-1.0"n eq 555 then "&&next_item.-1.0"n = 0.5;
         			if "&&next_item.-1.0"n eq 1   then "&&next_item.-1.0"n = 1;
         			if "&&next_item.-1.0"n eq 2   then "&&next_item.-1.0"n = 2;
         			if "&&next_item.-1.0"n eq 3   then "&&next_item.-1.0"n = 3;
         			if "&&next_item.-1.0"n eq 400 then "&&next_item.-1.0"n = 4.5;
         			if "&&next_item.-1.0"n eq .   then "&&next_item.-1.0"n = 0;
         			
         			* 24h recall #3;
         			if "&&next_item.-2.0"n eq 555 then "&&next_item.-2.0"n = 0.5;
         			if "&&next_item.-2.0"n eq 1   then "&&next_item.-2.0"n = 1;
         			if "&&next_item.-2.0"n eq 2   then "&&next_item.-2.0"n = 2;
          			if "&&next_item.-2.0"n eq 3   then "&&next_item.-2.0"n = 3;
         			if "&&next_item.-2.0"n eq 400 then "&&next_item.-2.0"n = 4.5;
         			if "&&next_item.-2.0"n eq .   then "&&next_item.-2.0"n = 0;
         			
          			* 24h recall #4;
         			if "&&next_item.-3.0"n eq 555 then "&&next_item.-3.0"n = 0.5;
         			if "&&next_item.-3.0"n eq 1   then "&&next_item.-3.0"n = 1;
         			if "&&next_item.-3.0"n eq 2   then "&&next_item.-3.0"n = 2;
          			if "&&next_item.-3.0"n eq 3   then "&&next_item.-3.0"n = 3;
         			if "&&next_item.-3.0"n eq 400 then "&&next_item.-3.0"n = 4.5;
         			if "&&next_item.-3.0"n eq .   then "&&next_item.-3.0"n = 0;

          			* 24h recall #5;
         			if "&&next_item.-4.0"n eq 555 then "&&next_item.-4.0"n = 0.5;
         			if "&&next_item.-4.0"n eq 1   then "&&next_item.-4.0"n = 1;
         			if "&&next_item.-4.0"n eq 2   then "&&next_item.-4.0"n = 2;
         			if "&&next_item.-4.0"n eq 3   then "&&next_item.-4.0"n = 3;
         			if "&&next_item.-4.0"n eq 400 then "&&next_item.-4.0"n = 4.5;   
         			if "&&next_item.-4.0"n eq .   then "&&next_item.-4.0"n = 0;
		%END;
    run;
         		
%MEND Format100004;

*******************
* Format100006.   *
*******************;
/* Macro to convert variables with data-coding 100006 (see UKB)  */
%MACRO Format100006 (var_list=); *var_list: array of UID xxxxxx (NOT xxxxxx-x-x);  

 	data serving;
 	set Serving;
		%local i next_item;
		%do i=1 %to %sysfunc(countw(&var_list));
	         %let next_item = %scan(&var_list, &i);         		
         			* 24h recall #1;
         			if "&&next_item.-0.0"n eq 555 then "&&next_item.-0.0"n = 0.5;
         			if "&&next_item.-0.0"n eq 1   then "&&next_item.-0.0"n = 1;
         			if "&&next_item.-0.0"n eq 2   then "&&next_item.-0.0"n = 2;
         			if "&&next_item.-0.0"n eq 3   then "&&next_item.-0.0"n = 3;
         			if "&&next_item.-0.0"n eq 4   then "&&next_item.-0.0"n = 4;
         			if "&&next_item.-0.0"n eq 5   then "&&next_item.-0.0"n = 5;
         			if "&&next_item.-0.0"n eq 600 then "&&next_item.-0.0"n = 6.5;
         			if "&&next_item.-0.0"n eq .   then "&&next_item.-0.0"n = 0;
         			
         			* 24h recall #2;
         			if "&&next_item.-1.0"n eq 555 then "&&next_item.-1.0"n = 0.5;
         			if "&&next_item.-1.0"n eq 1   then "&&next_item.-1.0"n = 1;
         			if "&&next_item.-1.0"n eq 2   then "&&next_item.-1.0"n = 2;
         			if "&&next_item.-1.0"n eq 3   then "&&next_item.-1.0"n = 3;
         			if "&&next_item.-1.0"n eq 4   then "&&next_item.-1.0"n = 4;
         			if "&&next_item.-1.0"n eq 5   then "&&next_item.-1.0"n = 5;
         			if "&&next_item.-1.0"n eq 600 then "&&next_item.-1.0"n = 6.5;
         			if "&&next_item.-1.0"n eq .   then "&&next_item.-1.0"n = 0;
         			
         			* 24h recall #3;
         			if "&&next_item.-2.0"n eq 555 then "&&next_item.-2.0"n = 0.5;
         			if "&&next_item.-2.0"n eq 1   then "&&next_item.-2.0"n = 1;
         			if "&&next_item.-2.0"n eq 2   then "&&next_item.-2.0"n = 2;
          			if "&&next_item.-2.0"n eq 3   then "&&next_item.-2.0"n = 3;
          			if "&&next_item.-2.0"n eq 4   then "&&next_item.-2.0"n = 4;
         			if "&&next_item.-2.0"n eq 5   then "&&next_item.-2.0"n = 5;
         			if "&&next_item.-2.0"n eq 600 then "&&next_item.-2.0"n = 6.5;
         			if "&&next_item.-2.0"n eq .   then "&&next_item.-2.0"n = 0;
         			
          			* 24h recall #4;
         			if "&&next_item.-3.0"n eq 555 then "&&next_item.-3.0"n = 0.5;
         			if "&&next_item.-3.0"n eq 1   then "&&next_item.-3.0"n = 1;
         			if "&&next_item.-3.0"n eq 2   then "&&next_item.-3.0"n = 2;
          			if "&&next_item.-3.0"n eq 3   then "&&next_item.-3.0"n = 3;
          	    	if "&&next_item.-3.0"n eq 4   then "&&next_item.-3.0"n = 4;
         			if "&&next_item.-3.0"n eq 5   then "&&next_item.-3.0"n = 5;
         			if "&&next_item.-3.0"n eq 600 then "&&next_item.-3.0"n = 6.5;
         			if "&&next_item.-3.0"n eq .   then "&&next_item.-3.0"n = 0;

          			* 24h recall #5;
         			if "&&next_item.-4.0"n eq 555 then "&&next_item.-4.0"n = 0.5;
         			if "&&next_item.-4.0"n eq 1   then "&&next_item.-4.0"n = 1;
         			if "&&next_item.-4.0"n eq 2   then "&&next_item.-4.0"n = 2;
         			if "&&next_item.-4.0"n eq 3   then "&&next_item.-4.0"n = 3;
         			if "&&next_item.-4.0"n eq 4   then "&&next_item.-4.0"n = 4;
         			if "&&next_item.-4.0"n eq 5   then "&&next_item.-4.0"n = 5;
         			if "&&next_item.-4.0"n eq 600 then "&&next_item.-4.0"n = 6.5;   
         			if "&&next_item.-4.0"n eq .   then "&&next_item.-4.0"n = 0;
		%END;
    run;
         		
%MEND Format100006;


***************************************
* Format100006. -> modified for BEER: every UKB pint*1.6 to get AHEI serving definition *
**************************************;
/* Macro to convert variables with data-coding 100006 (see UKB)  */
%MACRO Format100006_beer (var_list=); *var_list: array of UID xxxxxx (NOT xxxxxx-x-x);  

 	data serving;
 	set Serving;
		%local i next_item;
		%do i=1 %to %sysfunc(countw(&var_list));
	         %let next_item = %scan(&var_list, &i);         		
         			* 24h recall #1;
         			if "&&next_item.-0.0"n eq 555 then "&&next_item.-0.0"n = 0.8;
         			if "&&next_item.-0.0"n eq 1   then "&&next_item.-0.0"n = 1.6;
         			if "&&next_item.-0.0"n eq 2   then "&&next_item.-0.0"n = 3.2;
         			if "&&next_item.-0.0"n eq 3   then "&&next_item.-0.0"n = 4.8;
         			if "&&next_item.-0.0"n eq 4   then "&&next_item.-0.0"n = 6.4;
         			if "&&next_item.-0.0"n eq 5   then "&&next_item.-0.0"n = 8;
         			if "&&next_item.-0.0"n eq 600 then "&&next_item.-0.0"n = 10.4;
         			if "&&next_item.-0.0"n eq .   then "&&next_item.-0.0"n = 0;
         			
         			* 24h recall #2;
         			if "&&next_item.-1.0"n eq 555 then "&&next_item.-1.0"n = 0.8;
         			if "&&next_item.-1.0"n eq 1   then "&&next_item.-1.0"n = 1.6;
         			if "&&next_item.-1.0"n eq 2   then "&&next_item.-1.0"n = 3.2;
         			if "&&next_item.-1.0"n eq 3   then "&&next_item.-1.0"n = 4.8;
         			if "&&next_item.-1.0"n eq 4   then "&&next_item.-1.0"n = 6.4;
         			if "&&next_item.-1.0"n eq 5   then "&&next_item.-1.0"n = 8;
         			if "&&next_item.-1.0"n eq 600 then "&&next_item.-1.0"n = 10.4;
         			if "&&next_item.-1.0"n eq .   then "&&next_item.-1.0"n = 0;
         			
         			* 24h recall #3;
         			if "&&next_item.-2.0"n eq 555 then "&&next_item.-2.0"n = 0.8;
         			if "&&next_item.-2.0"n eq 1   then "&&next_item.-2.0"n = 1.6;
         			if "&&next_item.-2.0"n eq 2   then "&&next_item.-2.0"n = 3.2;
          			if "&&next_item.-2.0"n eq 3   then "&&next_item.-2.0"n = 4.8;
          			if "&&next_item.-2.0"n eq 4   then "&&next_item.-2.0"n = 6.4;
         			if "&&next_item.-2.0"n eq 5   then "&&next_item.-2.0"n = 8;
         			if "&&next_item.-2.0"n eq 600 then "&&next_item.-2.0"n = 10.4;
         			if "&&next_item.-2.0"n eq .   then "&&next_item.-2.0"n = 0;
         			
          			* 24h recall #4;
         			if "&&next_item.-3.0"n eq 555 then "&&next_item.-3.0"n = 0.8;
         			if "&&next_item.-3.0"n eq 1   then "&&next_item.-3.0"n = 1.6;
         			if "&&next_item.-3.0"n eq 2   then "&&next_item.-3.0"n = 3.2;
          			if "&&next_item.-3.0"n eq 3   then "&&next_item.-3.0"n = 4.8;
          	    	if "&&next_item.-3.0"n eq 4   then "&&next_item.-3.0"n = 6.4;
         			if "&&next_item.-3.0"n eq 5   then "&&next_item.-3.0"n = 8;
         			if "&&next_item.-3.0"n eq 600 then "&&next_item.-3.0"n = 10.4;
         			if "&&next_item.-3.0"n eq .   then "&&next_item.-3.0"n = 0;

          			* 24h recall #5;
         			if "&&next_item.-4.0"n eq 555 then "&&next_item.-4.0"n = 0.8;
         			if "&&next_item.-4.0"n eq 1   then "&&next_item.-4.0"n = 1.6;
         			if "&&next_item.-4.0"n eq 2   then "&&next_item.-4.0"n = 3.2;
         			if "&&next_item.-4.0"n eq 3   then "&&next_item.-4.0"n = 4.8;
         			if "&&next_item.-4.0"n eq 4   then "&&next_item.-4.0"n = 6.4;
         			if "&&next_item.-4.0"n eq 5   then "&&next_item.-4.0"n = 8;
         			if "&&next_item.-4.0"n eq 600 then "&&next_item.-4.0"n = 10.4;   
         			if "&&next_item.-4.0"n eq .   then "&&next_item.-4.0"n = 0;
		%END;
    run;
         		
%MEND Format100006_beer;

*******************
* Format100016.   *
*******************;
/* Macro to convert variables with data-coding 100016 (see UKB)  */
%MACRO Format100016 (var_list=); *var_list: array of UID xxxxxx (NOT xxxxxx-x-x);  

 	data serving;
 	set Serving;
		%local i next_item;
		%do i=1 %to %sysfunc(countw(&var_list));
	         %let next_item = %scan(&var_list, &i);         		
         			* 24h recall #1;
         			if "&&next_item.-0.0"n eq 555 then "&&next_item.-0.0"n = 0.5;
         			if "&&next_item.-0.0"n eq 1   then "&&next_item.-0.0"n = 1;
         			if "&&next_item.-0.0"n eq 2   then "&&next_item.-0.0"n = 2;
         			if "&&next_item.-0.0"n eq 3   then "&&next_item.-0.0"n = 3;
         			if "&&next_item.-0.0"n eq 4   then "&&next_item.-0.0"n = 4;
         			if "&&next_item.-0.0"n eq 500 then "&&next_item.-0.0"n = 5.5;
         			if "&&next_item.-0.0"n eq .   then "&&next_item.-0.0"n = 0;
         			
         			* 24h recall #2;
         			if "&&next_item.-1.0"n eq 555 then "&&next_item.-1.0"n = 0.5;
         			if "&&next_item.-1.0"n eq 1   then "&&next_item.-1.0"n = 1;
         			if "&&next_item.-1.0"n eq 2   then "&&next_item.-1.0"n = 2;
             		if "&&next_item.-1.0"n eq 3   then "&&next_item.-1.0"n = 3;
         			if "&&next_item.-1.0"n eq 4   then "&&next_item.-1.0"n = 4;
         			if "&&next_item.-1.0"n eq 500 then "&&next_item.-1.0"n = 5.5;
         			if "&&next_item.-1.0"n eq .   then "&&next_item.-1.0"n = 0;
         			
         			* 24h recall #3;
         			if "&&next_item.-2.0"n eq 555 then "&&next_item.-2.0"n = 0.5;
         			if "&&next_item.-2.0"n eq 1   then "&&next_item.-2.0"n = 1;
         			if "&&next_item.-2.0"n eq 2   then "&&next_item.-2.0"n = 2;
         			if "&&next_item.-2.0"n eq 3   then "&&next_item.-2.0"n = 3;
         			if "&&next_item.-2.0"n eq 4   then "&&next_item.-2.0"n = 4;
         			if "&&next_item.-2.0"n eq 500 then "&&next_item.-2.0"n = 5.5;
         			if "&&next_item.-2.0"n eq .   then "&&next_item.-2.0"n = 0;
         			
          			* 24h recall #4;
         			if "&&next_item.-3.0"n eq 555 then "&&next_item.-3.0"n = 0.5;
         			if "&&next_item.-3.0"n eq 1   then "&&next_item.-3.0"n = 1;
         			if "&&next_item.-3.0"n eq 2   then "&&next_item.-3.0"n = 2;
         			if "&&next_item.-3.0"n eq 3   then "&&next_item.-0.0"n = 3;
         			if "&&next_item.-3.0"n eq 4   then "&&next_item.-0.0"n = 4;
         			if "&&next_item.-3.0"n eq 500 then "&&next_item.-3.0"n = 5.5;
         			if "&&next_item.-3.0"n eq .   then "&&next_item.-3.0"n = 0;

          			* 24h recall #5;
         			if "&&next_item.-4.0"n eq 555 then "&&next_item.-4.0"n = 0.5;
         			if "&&next_item.-4.0"n eq 1   then "&&next_item.-4.0"n = 1;
         			if "&&next_item.-4.0"n eq 2   then "&&next_item.-4.0"n = 2;
         			if "&&next_item.-4.0"n eq 3   then "&&next_item.-4.0"n = 3;
         			if "&&next_item.-4.0"n eq 4   then "&&next_item.-4.0"n = 4;
         			if "&&next_item.-4.0"n eq 500 then "&&next_item.-4.0"n = 5.5;
         			if "&&next_item.-4.0"n eq .   then "&&next_item.-4.0"n = 0;
		%end;
	run;

%MEND Format100016;

*******************
* Format100017.   *
*******************;
/* Macro to convert variables with data-coding 100017 (see UKB)  */
%MACRO Format100017 (var_list=); *var_list: array of UID xxxxxx (NOT xxxxxx-x-x);  
 
 	data serving;
 	set Serving;
		%local i next_item;
		%do i=1 %to %sysfunc(countw(&var_list));
	         %let next_item = %scan(&var_list, &i);         		
         			* 24h recall #1;
         			if "&&next_item.-0.0"n eq 444 then "&&next_item.-0.0"n = 0.25;
         			if "&&next_item.-0.0"n eq 555 then "&&next_item.-0.0"n = 0.5;
         			if "&&next_item.-0.0"n eq 1   then "&&next_item.-0.0"n = 1;
         			if "&&next_item.-0.0"n eq 2   then "&&next_item.-0.0"n = 2;
         			if "&&next_item.-0.0"n eq 300 then "&&next_item.-0.0"n = 3.5;
         			if "&&next_item.-0.0"n eq .   then "&&next_item.-0.0"n = 0;
         			
         			* 24h recall #2;
         			if "&&next_item.-1.0"n eq 444 then "&&next_item.-1.0"n = 0.25;
         			if "&&next_item.-1.0"n eq 555 then "&&next_item.-1.0"n = 0.5;
         			if "&&next_item.-1.0"n eq 1   then "&&next_item.-1.0"n = 1;
         			if "&&next_item.-1.0"n eq 2   then "&&next_item.-1.0"n = 2;
         			if "&&next_item.-1.0"n eq 300 then "&&next_item.-1.0"n = 3.5;
         			if "&&next_item.-1.0"n eq .   then "&&next_item.-1.0"n = 0;
         			
         			* 24h recall #3;
          			if "&&next_item.-2.0"n eq 444 then "&&next_item.-2.0"n = 0.25;
         			if "&&next_item.-2.0"n eq 555 then "&&next_item.-2.0"n = 0.5;
         			if "&&next_item.-2.0"n eq 1   then "&&next_item.-2.0"n = 1;
         			if "&&next_item.-2.0"n eq 2   then "&&next_item.-2.0"n = 2;
         			if "&&next_item.-2.0"n eq 300 then "&&next_item.-2.0"n = 3.5;
         			if "&&next_item.-2.0"n eq .   then "&&next_item.-2.0"n = 0;
         			
          			* 24h recall #4;
          			if "&&next_item.-3.0"n eq 444 then "&&next_item.-3.0"n = 0.25;
         			if "&&next_item.-3.0"n eq 555 then "&&next_item.-3.0"n = 0.5;
         			if "&&next_item.-3.0"n eq 1   then "&&next_item.-3.0"n = 1;
         			if "&&next_item.-3.0"n eq 2   then "&&next_item.-3.0"n = 2;
         			if "&&next_item.-3.0"n eq 300 then "&&next_item.-3.0"n = 3.5;
         			if "&&next_item.-3.0"n eq .   then "&&next_item.-3.0"n = 0;

          			* 24h recall #5;
          			if "&&next_item.-4.0"n eq 444 then "&&next_item.-4.0"n = 0.25;
         			if "&&next_item.-4.0"n eq 555 then "&&next_item.-4.0"n = 0.5;
         			if "&&next_item.-4.0"n eq 1   then "&&next_item.-4.0"n = 1;
         			if "&&next_item.-4.0"n eq 2   then "&&next_item.-4.0"n = 2;
         			if "&&next_item.-4.0"n eq 300 then "&&next_item.-4.0"n = 3.5;
         			if "&&next_item.-4.0"n eq .   then "&&next_item.-4.0"n = 0;
  		
    	%end;
 	run;
%MEND Format100017;


**********************************************
* Serving manipulation: Half all servings    *
**********************************************;
* Macro used convert any serving size by half. Usually to be used after any %Format; 
%MACRO half_serving (var_list=);  *var_list: array of UID xxxxxx (NOT xxxxxx-x-x);  

         
	 Data serving;
	 Set serving;
		%local i next_item;
		%do i=1 %to %sysfunc(countw(&var_list));
	         %let next_item = %scan(&var_list, &i);         
	         * 24h recall #1;
	         "&&next_item.-0.0"n = "&&next_item.-0.0"n * 0.5;
	         
	         * 24h recall #2;
	         "&&next_item.-1.0"n = "&&next_item.-1.0"n * 0.5;
	
	         * 24h recall #3;
	         "&&next_item.-2.0"n = "&&next_item.-2.0"n * 0.5;
	
	         * 24h recall #4;
	         "&&next_item.-3.0"n = "&&next_item.-3.0"n * 0.5;
	         
	         * 24h recall #5;
	         "&&next_item.-4.0"n = "&&next_item.-4.0"n * 0.5;
 		%end;
	 run;
         

%mend half_serving;

