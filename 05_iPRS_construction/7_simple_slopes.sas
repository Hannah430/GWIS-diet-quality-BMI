/**********************************************************************
*   PRODUCT:     SAS
*   CREATOR:     HH
*   MAIN GOAL:   Simple slope of each of the 5,001 independent SNPs on BMI
*                at six AHEI-2010 percentiles (discovery sample, n=135,500)
*                  lower : 5th (39.7197), 10th (43.7121), 15th (46.4832)
*                  upper : 85th (71.2919), 90th (74.3119), 95th (78.7541)
*   METHOD:      AHEI is centred at the percentile value, so the SNP main-
*                effect estimate is the simple slope at that percentile.
*                SNP is modelled as an additive count (0-2).
*   INPUT:       db.TRAIN_SS_analysis (6_simple_slope_data_prep.sas)
*                db.SNP_ID_list (SNP variable names, with VARNUM)
*   OUTPUT:      db.SS_AHEI_cut_pctl<pctl>_<start>_<end>
*
*   NOTE:        The original analysis ran each percentile as 5 chunks of
*                ~1,000 SNPs in separate SAS sessions in parallel (systask).
*                The 30 chunk scripts were identical apart from the SNP range
*                and percentile; they are combined here with the same macro.
***********************************************************************/

/* ------------------------------------------------------------------
   PATHS: set before running. No data are included in this repository.
   ------------------------------------------------------------------ */
%let root = /path/to/UKB_project;
libname db "&root./PRS/test_clump_1e3/data";

*here, SNP is modelled as a continuous variable (0-2), in order to assess simple slope;
%MACRO ss_analysis (snp_list=, ahei_pctl=, ahei_cut=, );

	*create variable by centering AHEI to the desired cut-off;
	data analysis; set db.TRAIN_SS_analysis; ahei_&ahei_pctl. = AHEI2010_TOTAL_SCORE - &ahei_cut.; run;

	*get simple effect of SNP on BMI at desired ahei_cut;
	%local i next_snp;
	%do i=1 %to %sysfunc(countw(&snp_list));
		%let next_snp = %scan(&snp_list, &i);
		proc glm data=analysis;
			class sex_char (ref='female') genotyping_batch IPAQ_full;
			model bmi = "&&next_snp."n "ahei_&ahei_pctl."n age sex_char pc: genotyping_batch avg_ahei_kcal IPAQ_full "&&next_snp."n*"ahei_&ahei_pctl."n/solution;
			ods output parameterestimates="param_&ahei_pctl._&next_snp."n;
		run;
		data param_&ahei_pctl._&next_snp. ; set param_&ahei_pctl._&next_snp. (drop=biased);
			rownum=_n_;
			if _N_ in (2) then output;
		run;
	%end;

	*merge simple slope together into one database;
	data SS_AHEI_cut_&ahei_pctl.;
		set param_&ahei_pctl.:;
		AHEI = &ahei_cut.;
		AHEI_pctl = &ahei_pctl.;
	run;

	* delete saved param to save memory;
	proc datasets nolist lib=work;
		delete param_: ;
	quit;
%MEND;

data snp_list;
	set db.SNP_ID_list;
run;
proc sort data=snp_list; by VARNUM; run;

%macro ss_loop (start=,end=,ahei_pctl=,ahei_cut=);
	/* extract a block of SNPs at a time */
	proc sql;
		select trim(left(NAME))
			into :snp_list separated by ' '
			from snp_list
			where VARNUM >=&start. & VARNUM<=&end.;
	quit;
	%ss_analysis(snp_list=&snp_list., ahei_pctl=&ahei_pctl., ahei_cut=&ahei_cut.);
	data db.SS_AHEI_cut_pctl&ahei_pctl._&start._&end;
		set SS_AHEI_cut_&ahei_pctl.;
	run;
%mend;

/* run all SNP blocks for one percentile */
%macro ss_pctl(ahei_pctl=, ahei_cut=);
	%ss_loop(start=1,    end=1000, ahei_pctl=&ahei_pctl., ahei_cut=&ahei_cut.);
	%ss_loop(start=1001, end=2000, ahei_pctl=&ahei_pctl., ahei_cut=&ahei_cut.);
	%ss_loop(start=2001, end=3000, ahei_pctl=&ahei_pctl., ahei_cut=&ahei_cut.);
	%ss_loop(start=3001, end=4000, ahei_pctl=&ahei_pctl., ahei_cut=&ahei_cut.);
	%ss_loop(start=4001, end=5001, ahei_pctl=&ahei_pctl., ahei_cut=&ahei_cut.);
%mend;

%ss_pctl(ahei_pctl=5,  ahei_cut=39.7197);
%ss_pctl(ahei_pctl=10, ahei_cut=43.7121);
%ss_pctl(ahei_pctl=15, ahei_cut=46.4832);
%ss_pctl(ahei_pctl=85, ahei_cut=71.2919);
%ss_pctl(ahei_pctl=90, ahei_cut=74.3119);
%ss_pctl(ahei_pctl=95, ahei_cut=78.7541);
