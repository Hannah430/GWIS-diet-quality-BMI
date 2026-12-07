/**********************************************************************
*   PRODUCT:     SAS
*   VERSION:     SAS 9.4
*   CREATOR:     HH
*   DATE:        30OCT24
*   MAIN GOAL:   Compute Locke BMI PRS including 97 SNPs in test database
*	DATABASE:    1. Data containing 97 SNP data on TEST database
***********************************************************************/


/* ------------------------------------------------------------------
   PATHS: set these two before running. No data are included in this
   repository; &root. is the folder holding your UK Biobank-derived files.
   ------------------------------------------------------------------ */
%let root    = /path/to/UKB_project;          /* data folder           */
%let codedir = /path/to/GWIS-diet-quality-BMI; /* this repository       */

***********************************************************
***
*** Import UKB data containing SNP data in TEST DATABASE 
***
***********************************************************;

	*************************************************
	*** Import SNP DATA: containing 97 SNPs associated with BMI 
	*************************************************;
		proc import out=test_bmi_snp
		    datafile="&root./PRS/TEST/Locke_BMI_PRS/test_97_BMI_all_chr_allele_flip_noNa.csv"
		    dbms=csv
		    replace;
		    getnames=YES;
		run;
/*   		proc contents data=test_bmi_snp; run;  */

	*************************************************
	*** Include SNP effect size
	*************************************************;
	
		data test_bmi_snp_effect;
		set test_bmi_snp;
		
			es_rs977747_T = 0.0167;
			es_rs657452_A = 0.0227;
			es_rs11583200_C = 0.0177;
			es_rs3101336_C = 0.0334;
			es_rs12566985_G = 0.0242;
			es_rs12401738_A = 0.0211;
			es_rs11165643_T = 0.0218;
			es_rs17024393_C = 0.0658;
			es_rs543874_G = 0.0482;
			es_rs2820292_C = 0.0195;
			es_rs13021737_G = 0.0601;
			es_rs10182181_G = 0.0307;
			es_rs11126666_A = 0.0207;
			es_rs1016287_T = 0.0229;
			es_rs11688816_G = 0.0172;
			es_rs2121279_T = 0.0245;
			es_rs1460676_C = 0.0197;
			es_rs1528435_T = 0.0178;
			es_rs17203016_G = 0.021;
			es_rs7599312_G = 0.022;
			es_rs492400_C = 0.0158;
			es_rs2176040_A = 0.0141;
			es_rs6804842_G = 0.0185;
			es_rs2365389_C = 0.02;
			es_rs3849570_A = 0.0188;
			es_rs13078960_G = 0.0297;
			es_rs16851483_T = 0.0483;
			es_rs1516725_C = 0.0451;
			es_rs10938397_G = 0.0402;
			es_rs17001654_G = 0.0306;
			es_rs13107325_T = 0.0477;
			es_rs11727676_T = 0.0358;
			es_rs2112347_T = 0.0261;
			es_rs7715256_G = 0.0163;
			es_rs205262_G = 0.0221;
			es_rs2033529_G = 0.019;
			es_rs2207139_G = 0.0447;
			es_rs9400239_C = 0.0188;
			es_rs9374842_T = 0.0187;
			es_rs13201877_G = 0.0233;
			es_rs13191362_A = 0.0277;
			es_rs1167827_G = 0.0202;
			es_rs2245368_C = 0.0317;
			es_rs9641123_C = 0.0191;
			es_rs6465468_T = 0.0166;
			es_rs17405819_T = 0.0224;
			es_rs16907751_C = 0.035;
			es_rs2033732_C = 0.0192;
			es_rs4740619_T = 0.0179;
			es_rs10968576_G = 0.0249;
			es_rs6477694_C = 0.0174;
			es_rs1928295_T = 0.0188;
			es_rs10733682_A = 0.0174;
			es_rs7899106_G = 0.0395;
			es_rs17094222_C = 0.0249;
			es_rs11191560_C = 0.0308;
			es_rs7903146_C = 0.0234;
			es_rs4256980_G = 0.0209;
			es_rs11030104_A = 0.0414;
			es_rs2176598_T = 0.0198;
			es_rs3817334_T = 0.0262;
			es_rs12286929_G = 0.0217;
			es_rs7138803_A = 0.0315;
			es_rs11057405_G = 0.0307;
			es_rs9581854_T = 0.0298;
			es_rs12429545_A = 0.0334;
			es_rs9540493_A = 0.0172;
			es_rs1441264_A = 0.0175;
			es_rs10132280_C = 0.023;
			es_rs12885454_C = 0.0207;
			es_rs11847697_T = 0.0492;
			es_rs7141420_T = 0.0235;
			es_rs3736485_A = 0.0176;
			es_rs16951275_T = 0.0311;
			es_rs7164727_T = 0.018;
			es_rs758747_T = 0.0225;
			es_rs12446632_G = 0.0403;
			es_rs2650492_A = 0.0207;
			es_rs3888190_A = 0.0309;
			es_rs4787491_G = 0.0159;
			es_rs9925964_A = 0.0192;
			es_rs2080454_C = 0.0168;
			es_rs1558902_A = 0.0818;
			es_rs9914578_G = 0.0201;
			es_rs1000940_G = 0.0192;
			es_rs12940622_G = 0.0182;
			es_rs1808579_C = 0.0167;
			es_rs7239883_G = 0.0164;
			es_rs7243357_T = 0.0217;
			es_rs6567160_C = 0.0556;
			es_rs17724992_A = 0.0194;
			es_rs29941_G = 0.0182;
			es_rs2075650_A = 0.0258;
			es_rs2287019_C = 0.036;
			es_rs3810291_A = 0.0283;
			es_rs6091540_C = 0.0188;
			es_rs2836754_C = 0.0164;
			
		run;

	*************************************************
	*** Include SNP effect size
	*************************************************;
	
		data test_bmi_snp_effect;
		set test_bmi_snp_effect;
		
			s_rs977747_T =  es_rs977747_T * rs977747_T;
			s_rs657452_A =  es_rs657452_A * rs657452_A;
			s_rs11583200_C =  es_rs11583200_C * rs11583200_C;
			s_rs3101336_C =  es_rs3101336_C * rs3101336_C;
			s_rs12566985_G =  es_rs12566985_G * rs12566985_G;
			s_rs12401738_A =  es_rs12401738_A * rs12401738_A;
			s_rs11165643_T =  es_rs11165643_T * rs11165643_T;
			s_rs17024393_C =  es_rs17024393_C * rs17024393_C;
			s_rs543874_G =  es_rs543874_G * rs543874_G;
			s_rs2820292_C =  es_rs2820292_C * rs2820292_C;
			s_rs13021737_G =  es_rs13021737_G * rs13021737_G;
			s_rs10182181_G =  es_rs10182181_G * rs10182181_G;
			s_rs11126666_A =  es_rs11126666_A * rs11126666_A;
			s_rs1016287_T =  es_rs1016287_T * rs1016287_T;
			s_rs11688816_G =  es_rs11688816_G * rs11688816_G;
			s_rs2121279_T =  es_rs2121279_T * rs2121279_T;
			s_rs1460676_C =  es_rs1460676_C * rs1460676_C;
			s_rs1528435_T =  es_rs1528435_T * rs1528435_T;
			s_rs17203016_G =  es_rs17203016_G * rs17203016_G;
			s_rs7599312_G =  es_rs7599312_G * rs7599312_G;
			s_rs492400_C =  es_rs492400_C * rs492400_C;
			s_rs2176040_A =  es_rs2176040_A * rs2176040_A;
			s_rs6804842_G =  es_rs6804842_G * rs6804842_G;
			s_rs2365389_C =  es_rs2365389_C * rs2365389_C;
			s_rs3849570_A =  es_rs3849570_A * rs3849570_A;
			s_rs13078960_G =  es_rs13078960_G * rs13078960_G;
			s_rs16851483_T =  es_rs16851483_T * rs16851483_T;
			s_rs1516725_C =  es_rs1516725_C * rs1516725_C;
			s_rs10938397_G =  es_rs10938397_G * rs10938397_G;
			s_rs17001654_G =  es_rs17001654_G * rs17001654_G;
			s_rs13107325_T =  es_rs13107325_T * rs13107325_T;
			s_rs11727676_T =  es_rs11727676_T * rs11727676_T;
			s_rs2112347_T =  es_rs2112347_T * rs2112347_T;
			s_rs7715256_G =  es_rs7715256_G * rs7715256_G;
			s_rs205262_G =  es_rs205262_G * rs205262_G;
			s_rs2033529_G =  es_rs2033529_G * rs2033529_G;
			s_rs2207139_G =  es_rs2207139_G * rs2207139_G;
			s_rs9400239_C =  es_rs9400239_C * rs9400239_C;
			s_rs9374842_T =  es_rs9374842_T * rs9374842_T;
			s_rs13201877_G =  es_rs13201877_G * rs13201877_G;
			s_rs13191362_A =  es_rs13191362_A * rs13191362_A;
			s_rs1167827_G =  es_rs1167827_G * rs1167827_G;
			s_rs2245368_C =  es_rs2245368_C * rs2245368_C;
			s_rs9641123_C =  es_rs9641123_C * rs9641123_C;
			s_rs6465468_T =  es_rs6465468_T * rs6465468_T;
			s_rs17405819_T =  es_rs17405819_T * rs17405819_T;
			s_rs16907751_C =  es_rs16907751_C * rs16907751_C;
			s_rs2033732_C =  es_rs2033732_C * rs2033732_C;
			s_rs4740619_T =  es_rs4740619_T * rs4740619_T;
			s_rs10968576_G =  es_rs10968576_G * rs10968576_G;
			s_rs6477694_C =  es_rs6477694_C * rs6477694_C;
			s_rs1928295_T =  es_rs1928295_T * rs1928295_T;
			s_rs10733682_A =  es_rs10733682_A * rs10733682_A;
			s_rs7899106_G =  es_rs7899106_G * rs7899106_G;
			s_rs17094222_C =  es_rs17094222_C * rs17094222_C;
			s_rs11191560_C =  es_rs11191560_C * rs11191560_C;
			s_rs7903146_C =  es_rs7903146_C * rs7903146_C;
			s_rs4256980_G =  es_rs4256980_G * rs4256980_G;
			s_rs11030104_A =  es_rs11030104_A * rs11030104_A;
			s_rs2176598_T =  es_rs2176598_T * rs2176598_T;
			s_rs3817334_T =  es_rs3817334_T * rs3817334_T;
			s_rs12286929_G =  es_rs12286929_G * rs12286929_G;
			s_rs7138803_A =  es_rs7138803_A * rs7138803_A;
			s_rs11057405_G =  es_rs11057405_G * rs11057405_G;
			s_rs9581854_T =  es_rs9581854_T * rs9581854_T;
			s_rs12429545_A =  es_rs12429545_A * rs12429545_A;
			s_rs9540493_A =  es_rs9540493_A * rs9540493_A;
			s_rs1441264_A =  es_rs1441264_A * rs1441264_A;
			s_rs10132280_C =  es_rs10132280_C * rs10132280_C;
			s_rs12885454_C =  es_rs12885454_C * rs12885454_C;
			s_rs11847697_T =  es_rs11847697_T * rs11847697_T;
			s_rs7141420_T =  es_rs7141420_T * rs7141420_T;
			s_rs3736485_A =  es_rs3736485_A * rs3736485_A;
			s_rs16951275_T =  es_rs16951275_T * rs16951275_T;
			s_rs7164727_T =  es_rs7164727_T * rs7164727_T;
			s_rs758747_T =  es_rs758747_T * rs758747_T;
			s_rs12446632_G =  es_rs12446632_G * rs12446632_G;
			s_rs2650492_A =  es_rs2650492_A * rs2650492_A;
			s_rs3888190_A =  es_rs3888190_A * rs3888190_A;
			s_rs4787491_G =  es_rs4787491_G * rs4787491_G;
			s_rs9925964_A =  es_rs9925964_A * rs9925964_A;
			s_rs2080454_C =  es_rs2080454_C * rs2080454_C;
			s_rs1558902_A =  es_rs1558902_A * rs1558902_A;
			s_rs9914578_G =  es_rs9914578_G * rs9914578_G;
			s_rs1000940_G =  es_rs1000940_G * rs1000940_G;
			s_rs12940622_G =  es_rs12940622_G * rs12940622_G;
			s_rs1808579_C =  es_rs1808579_C * rs1808579_C;
			s_rs7239883_G =  es_rs7239883_G * rs7239883_G;
			s_rs7243357_T =  es_rs7243357_T * rs7243357_T;
			s_rs6567160_C =  es_rs6567160_C * rs6567160_C;
			s_rs17724992_A =  es_rs17724992_A * rs17724992_A;
			s_rs29941_G =  es_rs29941_G * rs29941_G;
			s_rs2075650_A =  es_rs2075650_A * rs2075650_A;
			s_rs2287019_C =  es_rs2287019_C * rs2287019_C;
			s_rs3810291_A =  es_rs3810291_A * rs3810291_A;
			s_rs6091540_C =  es_rs6091540_C * rs6091540_C;
			s_rs2836754_C =  es_rs2836754_C * rs2836754_C;
		run;
		
	*************************************************
	*** Compute 97 SNP-BMI
	*************************************************;
	
	%let bmi_snp = s_rs977747_T	s_rs657452_A	s_rs11583200_C	s_rs3101336_C	s_rs12566985_G	s_rs12401738_A	s_rs11165643_T	s_rs17024393_C	
				   s_rs543874_G	s_rs2820292_C	s_rs13021737_G	s_rs10182181_G	s_rs11126666_A	s_rs1016287_T	s_rs11688816_G	s_rs2121279_T	
				   s_rs1460676_C	s_rs1528435_T	s_rs17203016_G	s_rs7599312_G	s_rs492400_C	s_rs2176040_A	s_rs6804842_G	s_rs2365389_C	
				   s_rs3849570_A	s_rs13078960_G	s_rs16851483_T	s_rs1516725_C	s_rs10938397_G	s_rs17001654_G	s_rs13107325_T	s_rs11727676_T	
				   s_rs2112347_T	s_rs7715256_G	s_rs205262_G	s_rs2033529_G	s_rs2207139_G	s_rs9400239_C	s_rs9374842_T	s_rs13201877_G	
				   s_rs13191362_A	s_rs1167827_G	s_rs2245368_C	s_rs9641123_C	s_rs6465468_T	s_rs17405819_T	s_rs16907751_C	s_rs2033732_C	
				   s_rs4740619_T	s_rs10968576_G	s_rs6477694_C	s_rs1928295_T	s_rs10733682_A	s_rs7899106_G	s_rs17094222_C	s_rs11191560_C	
				   s_rs7903146_C	s_rs4256980_G	s_rs11030104_A	s_rs2176598_T	s_rs3817334_T	s_rs12286929_G	s_rs7138803_A	s_rs11057405_G	
				   s_rs9581854_T	s_rs12429545_A	s_rs9540493_A	s_rs1441264_A	s_rs10132280_C	s_rs12885454_C	s_rs11847697_T	s_rs7141420_T	
				   s_rs3736485_A	s_rs16951275_T	s_rs7164727_T	s_rs758747_T	s_rs12446632_G	s_rs2650492_A	s_rs3888190_A	s_rs4787491_G	
				   s_rs9925964_A	s_rs2080454_C	s_rs1558902_A	s_rs9914578_G	s_rs1000940_G	s_rs12940622_G	s_rs1808579_C	s_rs7239883_G	
				   s_rs7243357_T	s_rs6567160_C	s_rs17724992_A	s_rs29941_G	s_rs2075650_A	s_rs2287019_C	s_rs3810291_A	s_rs6091540_C	s_rs2836754_C;
				   
	
		data test_bmi_snp_effect;set test_bmi_snp_effect;

			array bmi_snp_array {*} &bmi_snp.;
			do i=1 to dim(bmi_snp_array);
				prs_bmi_pre = sum(prs_bmi_pre, bmi_snp_array{i});
			end;
			drop i;

			prs_bmi = prs_bmi_pre* (97/2.5603);
		run; 
	
		data test_PRS; set test_bmi_snp_effect;
		drop rs: es_: s_:;
		run;
		
		proc univariate data=test_PRS;
		var prs_bmi;
		histogram /normal;
		run;
	
	*************************************************
	*** save database
	*************************************************;
		libname PRSBMI "&root./PRS/TEST/Locke_BMI_PRS";
		data PRSBMI.test_prs_bmi; set test_PRS; run;
	