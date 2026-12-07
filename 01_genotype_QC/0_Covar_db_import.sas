/**********************************************************************
*   PRODUCT:   SAS
*   VERSION:   SAS 9.4
*   CREATOR:   HH
*   DATE:      16JUL24
*   DESC:      Generated SAS Datastep Code
*   GOAL:      To import UKB Covariate dataset while specifying variables formatting
***********************************************************************/


/* This file is %included by other scripts, which define &root. and &codedir. */

* SAS csv import ; 
/* options symbolgen; */
/* proc import datafile="&root./Covar/covariate_22020_22021_22027.csv" */
/*         out=a */
/*         dbms=csv */
/*         replace; */
/*  */
/* run; */

data WORK.UKB_Covar    ;
%let _EFIERR_ = 0; /* set the ERROR detection macro variable */
infile "&root./Covar/covariate_22020_22021_22027.csv" delimiter = ',' MISSOVER DSD lrecl=32767 firstobs=2 ;
informat eid best32.;
informat "31-0.0"N best32.;
informat "34-0.0"N best32.;
informat "48-0.0"N best32.;
informat "48-1.0"N best32.;
informat "48-2.0"N best32.;
informat "48-3.0"N best32.;
informat "50-0.0"N best32.;
informat "50-1.0"N best32.;
informat "50-2.0"N best32.;
informat "50-3.0"N best32.;
informat "52-0.0"N best32.;
informat "54-0.0"N best32.;
informat "54-1.0"N best32.;
informat "54-2.0"N best32.;
informat "54-3.0"N best32.;
informat "738-0.0"N best32.;
informat "738-1.0"N best32.;
informat "738-2.0"N best32.;
informat "864-0.0"N best32.;
informat "864-1.0"N best32.;
informat "864-2.0"N best32.;
informat "864-3.0"N best32.;
informat "874-0.0"N best32.;
informat "874-1.0"N best32.;
informat "874-2.0"N best32.;
informat "874-3.0"N best32.;
informat "884-0.0"N best32.;
informat "884-1.0"N best32.;
informat "884-2.0"N best32.;
informat "884-3.0"N best32.;
informat "894-0.0"N best32.;
informat "894-1.0"N best32.;
informat "894-2.0"N best32.;
informat "894-3.0"N best32.;
informat "904-0.0"N best32.;
informat "904-1.0"N best32.;
informat "904-2.0"N best32.;
informat "904-3.0"N best32.;
informat "914-0.0"N best32.;
informat "914-1.0"N best32.;
informat "914-2.0"N best32.;
informat "914-3.0"N best32.;
informat "924-0.0"N best32.;
informat "924-1.0"N best32.;
informat "924-2.0"N best32.;
informat "924-3.0"N best32.;
informat "1160-0.0"N best32.;
informat "1160-1.0"N best32.;
informat "1160-2.0"N best32.;
informat "2443-0.0"N best32.;
informat "2443-1.0"N best32.;
informat "2443-2.0"N best32.;
informat "2443-3.0"N best32.;
informat "2453-0.0"N best32.;
informat "2453-1.0"N best32.;
informat "2453-2.0"N best32.;
informat "2453-3.0"N best32.;
informat "2814-0.0"N best32.;
informat "2814-1.0"N best32.;
informat "2814-2.0"N best32.;
informat "2814-3.0"N best32.;
informat "6138-0.0"N best32.;
informat "6138-0.1"N best32.;
informat "6138-0.2"N best32.;
informat "6138-0.3"N best32.;
informat "6138-0.4"N best32.;
informat "6138-0.5"N best32.;
informat "6138-1.0"N best32.;
informat "6138-1.1"N best32.;
informat "6138-1.2"N best32.;
informat "6138-1.3"N best32.;
informat "6138-1.4"N best32.;
informat "6138-1.5"N best32.;
informat "6138-2.0"N best32.;
informat "6138-2.1"N best32.;
informat "6138-2.2"N best32.;
informat "6138-2.3"N best32.;
informat "6138-2.4"N best32.;
informat "6138-2.5"N best32.;
informat "6138-3.0"N best32.;
informat "6138-3.1"N best32.;
informat "6138-3.2"N best32.;
informat "6138-3.3"N best32.;
informat "6138-3.4"N best32.;
informat "6138-3.5"N best32.;
informat "6142-0.0"N best32.;
informat "6142-0.1"N best32.;
informat "6142-0.2"N best32.;
informat "6142-0.3"N best32.;
informat "6142-0.4"N best32.;
informat "6142-0.5"N best32.;
informat "6142-0.6"N best32.;
informat "6142-1.0"N best32.;
informat "6142-1.1"N best32.;
informat "6142-1.2"N best32.;
informat "6142-1.3"N best32.;
informat "6142-1.4"N best32.;
informat "6142-1.5"N best32.;
informat "6142-1.6"N best32.;
informat "6142-2.0"N best32.;
informat "6142-2.1"N best32.;
informat "6142-2.2"N best32.;
informat "6142-2.3"N best32.;
informat "6142-2.4"N best32.;
informat "6142-2.5"N best32.;
informat "6142-2.6"N best32.;
informat "6142-3.0"N best32.;
informat "6142-3.1"N best32.;
informat "6142-3.2"N best32.;
informat "6142-3.3"N best32.;
informat "6142-3.4"N best32.;
informat "6142-3.5"N best32.;
informat "6142-3.6"N best32.;
informat "6150-0.0"N best32.;
informat "6150-0.1"N best32.;
informat "6150-0.2"N best32.;
informat "6150-0.3"N best32.;
informat "6150-1.0"N best32.;
informat "6150-1.1"N best32.;
informat "6150-1.2"N best32.;
informat "6150-1.3"N best32.;
informat "6150-2.0"N best32.;
informat "6150-2.1"N best32.;
informat "6150-2.2"N best32.;
informat "6150-2.3"N best32.;
informat "20107-0.0"N best32.;
informat "20107-0.1"N best32.;
informat "20107-0.2"N best32.;
informat "20107-0.3"N best32.;
informat "20107-0.4"N best32.;
informat "20107-0.5"N best32.;
informat "20107-0.6"N best32.;
informat "20107-0.7"N best32.;
informat "20107-0.8"N best32.;
informat "20107-0.9"N best32.;
informat "20107-1.0"N best32.;
informat "20107-1.1"N best32.;
informat "20107-1.2"N best32.;
informat "20107-1.3"N best32.;
informat "20107-1.4"N best32.;
informat "20107-1.5"N best32.;
informat "20107-1.6"N best32.;
informat "20107-1.7"N best32.;
informat "20107-1.8"N best32.;
informat "20107-1.9"N best32.;
informat "20107-2.0"N best32.;
informat "20107-2.1"N best32.;
informat "20107-2.2"N best32.;
informat "20107-2.3"N best32.;
informat "20107-2.4"N best32.;
informat "20107-2.5"N best32.;
informat "20107-2.6"N best32.;
informat "20107-2.7"N best32.;
informat "20107-2.8"N best32.;
informat "20107-2.9"N best32.;
informat "20107-3.0"N best32.;
informat "20107-3.1"N best32.;
informat "20107-3.2"N best32.;
informat "20107-3.3"N best32.;
informat "20107-3.4"N best32.;
informat "20107-3.5"N best32.;
informat "20107-3.6"N best32.;
informat "20107-3.7"N best32.;
informat "20107-3.8"N best32.;
informat "20107-3.9"N best32.;
informat "20110-0.0"N best32.;
informat "20110-0.1"N best32.;
informat "20110-0.2"N best32.;
informat "20110-0.3"N best32.;
informat "20110-0.4"N best32.;
informat "20110-0.5"N best32.;
informat "20110-0.6"N best32.;
informat "20110-0.7"N best32.;
informat "20110-0.8"N best32.;
informat "20110-0.9"N best32.;
informat "20110-0.10"N best32.;
informat "20110-1.0"N best32.;
informat "20110-1.1"N best32.;
informat "20110-1.2"N best32.;
informat "20110-1.3"N best32.;
informat "20110-1.4"N best32.;
informat "20110-1.5"N best32.;
informat "20110-1.6"N best32.;
informat "20110-1.7"N best32.;
informat "20110-1.8"N best32.;
informat "20110-1.9"N best32.;
informat "20110-1.10"N best32.;
informat "20110-2.0"N best32.;
informat "20110-2.1"N best32.;
informat "20110-2.2"N best32.;
informat "20110-2.3"N best32.;
informat "20110-2.4"N best32.;
informat "20110-2.5"N best32.;
informat "20110-2.6"N best32.;
informat "20110-2.7"N best32.;
informat "20110-2.8"N best32.;
informat "20110-2.9"N best32.;
informat "20110-2.10"N best32.;
informat "20110-3.0"N best32.;
informat "20110-3.1"N best32.;
informat "20110-3.2"N best32.;
informat "20110-3.3"N best32.;
informat "20110-3.4"N best32.;
informat "20110-3.5"N best32.;
informat "20110-3.6"N best32.;
informat "20110-3.7"N best32.;
informat "20110-3.8"N best32.;
informat "20110-3.9"N best32.;
informat "20110-3.10"N best32.;
informat "20116-0.0"N best32.;
informat "20116-1.0"N best32.;
informat "20116-2.0"N best32.;
informat "20116-3.0"N best32.;
informat "20117-0.0"N best32.;
informat "20117-1.0"N best32.;
informat "20117-2.0"N best32.;
informat "20117-3.0"N best32.;
informat "20119-0.0"N best32.;
informat "21000-0.0"N best32.;
informat "21000-1.0"N best32.;
informat "21000-2.0"N best32.;
informat "21000-3.0"N best32.;
informat "21001-0.0"N best32.;
informat "21001-1.0"N best32.;
informat "21001-2.0"N best32.;
informat "21001-3.0"N best32.;
informat "21002-0.0"N best32.;
informat "21002-1.0"N best32.;
informat "21002-2.0"N best32.;
informat "21002-3.0"N best32.;
informat "21003-0.0"N best32.;
informat "21003-1.0"N best32.;
informat "21003-2.0"N best32.;
informat "21003-3.0"N best32.;
informat "22000-0.0"N best32.;
informat "22001-0.0"N best32.;
informat "22003-0.0"N best32.;
informat "22004-0.0"N best32.;
informat "22005-0.0"N best32.;
informat "22006-0.0"N best32.;
informat "22007-0.0"N $15. ;
informat "22008-0.0"N $15. ;
informat "22009-0.1"N best32.;
informat "22009-0.2"N best32.;
informat "22009-0.3"N best32.;
informat "22009-0.4"N best32.;
informat "22009-0.5"N best32.;
informat "22009-0.6"N best32.;
informat "22009-0.7"N best32.;
informat "22009-0.8"N best32.;
informat "22009-0.9"N best32.;
informat "22009-0.10"N best32.;
informat "22009-0.11"N best32.;
informat "22009-0.12"N best32.;
informat "22009-0.13"N best32.;
informat "22009-0.14"N best32.;
informat "22009-0.15"N best32.;
informat "22009-0.16"N best32.;
informat "22009-0.17"N best32.;
informat "22009-0.18"N best32.;
informat "22009-0.19"N best32.;
informat "22009-0.20"N best32.;
informat "22009-0.21"N best32.;
informat "22009-0.22"N best32.;
informat "22009-0.23"N best32.;
informat "22009-0.24"N best32.;
informat "22009-0.25"N best32.;
informat "22009-0.26"N best32.;
informat "22009-0.27"N best32.;
informat "22009-0.28"N best32.;
informat "22009-0.29"N best32.;
informat "22009-0.30"N best32.;
informat "22009-0.31"N best32.;
informat "22009-0.32"N best32.;
informat "22009-0.33"N best32.;
informat "22009-0.34"N best32.;
informat "22009-0.35"N best32.;
informat "22009-0.36"N best32.;
informat "22009-0.37"N best32.;
informat "22009-0.38"N best32.;
informat "22009-0.39"N best32.;
informat "22009-0.40"N best32.;
informat "22010-0.0"N best32.;
informat "22011-0.0"N best32.;
informat "22011-0.1"N best32.;
informat "22011-0.2"N best32.;
informat "22011-0.3"N best32.;
informat "22011-0.4"N best32.;
informat "22012-0.0"N best32.;
informat "22012-0.1"N best32.;
informat "22012-0.2"N best32.;
informat "22012-0.3"N best32.;
informat "22012-0.4"N best32.;
informat "22013-0.0"N best32.;
informat "22013-0.1"N best32.;
informat "22013-0.2"N best32.;
informat "22013-0.3"N best32.;
informat "22013-0.4"N best32.;
informat "22018-0.0"N best32.;
informat "22019-0.0"N best32.;
informat "22032-0.0"N best32.;
informat "22032-1.0"N best32.;
informat "22032-2.0"N best32.;
informat "22032-3.0"N best32.;
informat "22033-0.0"N best32.;
informat "22033-1.0"N best32.;
informat "22033-2.0"N best32.;
informat "22033-3.0"N best32.;
informat "22034-0.0"N best32.;
informat "22034-1.0"N best32.;
informat "22034-2.0"N best32.;
informat "22034-3.0"N best32.;
informat "22037-0.0"N best32.;
informat "22037-1.0"N best32.;
informat "22037-2.0"N best32.;
informat "22037-3.0"N best32.;
informat "22038-0.0"N best32.;
informat "22038-1.0"N best32.;
informat "22038-2.0"N best32.;
informat "22038-3.0"N best32.;
informat "22039-0.0"N best32.;
informat "22039-1.0"N best32.;
informat "22039-2.0"N best32.;
informat "22039-3.0"N best32.;
informat "22040-0.0"N best32.;
informat "22040-1.0"N best32.;
informat "22040-2.0"N best32.;
informat "22040-3.0"N best32.;
informat "23098-0.0"N best32.;
informat "23098-1.0"N best32.;
informat "23098-2.0"N best32.;
informat "23098-3.0"N best32.;
informat "23099-0.0"N best32.;
informat "23099-1.0"N best32.;
informat "23099-2.0"N best32.;
informat "23099-3.0"N best32.;
informat "23100-0.0"N best32.;
informat "23100-1.0"N best32.;
informat "23100-2.0"N best32.;
informat "23100-3.0"N best32.;
informat "23101-0.0"N best32.;
informat "23101-1.0"N best32.;
informat "23101-2.0"N best32.;
informat "23101-3.0"N best32.;
informat "23102-0.0"N best32.;
informat "23102-1.0"N best32.;
informat "23102-2.0"N best32.;
informat "23102-3.0"N best32.;
informat "23104-0.0"N best32.;
informat "23104-1.0"N best32.;
informat "23104-2.0"N best32.;
informat "23104-3.0"N best32.;
informat "23105-0.0"N best32.;
informat "23105-1.0"N best32.;
informat "23105-2.0"N best32.;
informat "23105-3.0"N best32.;
informat "105010-0.0"N anydtdtm40. ;
informat "105010-1.0"N anydtdtm40. ;
informat "105010-2.0"N anydtdtm40. ;
informat "105010-3.0"N anydtdtm40. ;
informat "105010-4.0"N anydtdtm40. ;
informat VAR363 best32.;
informat "22189-0.0"N best32.;
informat VAR365 best32.;
informat "20077-0.0"N best32.;
informat "22020-0.0"N best32.;
informat "22021-0.0"N best32.;
informat VAR369 best32. ;
informat "22027-0.0"N best32.;
format eid best12. ;
format "31-0.0"N best12. ;
format "34-0.0"N best12. ;
format "48-0.0"N best12. ;
format "48-1.0"N best12. ;
format "48-2.0"N best12. ;
format "48-3.0"N best12. ;
format "50-0.0"N best12. ;
format "50-1.0"N best12. ;
format "50-2.0"N best12. ;
format "50-3.0"N best12. ;
format "52-0.0"N best12. ;
format "54-0.0"N best12. ;
format "54-1.0"N best12. ;
format "54-2.0"N best12. ;
format "54-3.0"N best12. ;
format "738-0.0"N best12. ;
format "738-1.0"N best12. ;
format "738-2.0"N best12. ;
format "864-0.0"N best12. ;
format "864-1.0"N best12. ;
format "864-2.0"N best12. ;
format "864-3.0"N best12. ;
format "874-0.0"N best12. ;
format "874-1.0"N best12. ;
format "874-2.0"N best12. ;
format "874-3.0"N best12. ;
format "884-0.0"N best12. ;
format "884-1.0"N best12. ;
format "884-2.0"N best12. ;
format "884-3.0"N best12. ;
format "894-0.0"N best12. ;
format "894-1.0"N best12. ;
format "894-2.0"N best12. ;
format "894-3.0"N best12. ;
format "904-0.0"N best12. ;
format "904-1.0"N best12. ;
format "904-2.0"N best12. ;
format "904-3.0"N best12. ;
format "914-0.0"N best12. ;
format "914-1.0"N best12. ;
format "914-2.0"N best12. ;
format "914-3.0"N best12. ;
format "924-0.0"N best12. ;
format "924-1.0"N best12. ;
format "924-2.0"N best12. ;
format "924-3.0"N best12. ;
format "1160-0.0"N best12. ;
format "1160-1.0"N best12. ;
format "1160-2.0"N best12. ;
format "2443-0.0"N best12. ;
format "2443-1.0"N best12. ;
format "2443-2.0"N best12. ;
format "2443-3.0"N best12. ;
format "2453-0.0"N best12. ;
format "2453-1.0"N best12. ;
format "2453-2.0"N best12. ;
format "2453-3.0"N best12. ;
format "2814-0.0"N best12. ;
format "2814-1.0"N best12. ;
format "2814-2.0"N best12. ;
format "2814-3.0"N best12. ;
format "6138-0.0"N best12. ;
format "6138-0.1"N best12. ;
format "6138-0.2"N best12. ;
format "6138-0.3"N best12. ;
format "6138-0.4"N best12. ;
format "6138-0.5"N best12. ;
format "6138-1.0"N best12. ;
format "6138-1.1"N best12. ;
format "6138-1.2"N best12. ;
format "6138-1.3"N best12. ;
format "6138-1.4"N best12. ;
format "6138-1.5"N best12. ;
format "6138-2.0"N best12. ;
format "6138-2.1"N best12. ;
format "6138-2.2"N best12. ;
format "6138-2.3"N best12. ;
format "6138-2.4"N best12. ;
format "6138-2.5"N best12. ;
format "6138-3.0"N best12. ;
format "6138-3.1"N best12. ;
format "6138-3.2"N best12. ;
format "6138-3.3"N best12. ;
format "6138-3.4"N best12. ;
format "6138-3.5"N best12. ;
format "6142-0.0"N best12. ;
format "6142-0.1"N best12. ;
format "6142-0.2"N best12. ;
format "6142-0.3"N best12. ;
format "6142-0.4"N best12. ;
format "6142-0.5"N best12. ;
format "6142-0.6"N best12. ;
format "6142-1.0"N best12. ;
format "6142-1.1"N best12. ;
format "6142-1.2"N best12. ;
format "6142-1.3"N best12. ;
format "6142-1.4"N best12. ;
format "6142-1.5"N best12. ;
format "6142-1.6"N best12. ;
format "6142-2.0"N best12. ;
format "6142-2.1"N best12. ;
format "6142-2.2"N best12. ;
format "6142-2.3"N best12. ;
format "6142-2.4"N best12. ;
format "6142-2.5"N best12. ;
format "6142-2.6"N best12. ;
format "6142-3.0"N best12. ;
format "6142-3.1"N best12. ;
format "6142-3.2"N best12. ;
format "6142-3.3"N best12. ;
format "6142-3.4"N best12. ;
format "6142-3.5"N best12. ;
format "6142-3.6"N best12. ;
format "6150-0.0"N best12. ;
format "6150-0.1"N best12. ;
format "6150-0.2"N best12. ;
format "6150-0.3"N best12. ;
format "6150-1.0"N best12. ;
format "6150-1.1"N best12. ;
format "6150-1.2"N best12. ;
format "6150-1.3"N best12. ;
format "6150-2.0"N best12. ;
format "6150-2.1"N best12. ;
format "6150-2.2"N best12. ;
format "6150-2.3"N best12. ;
format "20107-0.0"N best12. ;
format "20107-0.1"N best12. ;
format "20107-0.2"N best12. ;
format "20107-0.3"N best12. ;
format "20107-0.4"N best12. ;
format "20107-0.5"N best12. ;
format "20107-0.6"N best12. ;
format "20107-0.7"N best12. ;
format "20107-0.8"N best12. ;
format "20107-0.9"N best12. ;
format "20107-1.0"N best12. ;
format "20107-1.1"N best12. ;
format "20107-1.2"N best12. ;
format "20107-1.3"N best12. ;
format "20107-1.4"N best12. ;
format "20107-1.5"N best12. ;
format "20107-1.6"N best12. ;
format "20107-1.7"N best12. ;
format "20107-1.8"N best12. ;
format "20107-1.9"N best12. ;
format "20107-2.0"N best12. ;
format "20107-2.1"N best12. ;
format "20107-2.2"N best12. ;
format "20107-2.3"N best12. ;
format "20107-2.4"N best12. ;
format "20107-2.5"N best12. ;
format "20107-2.6"N best12. ;
format "20107-2.7"N best12. ;
format "20107-2.8"N best12. ;
format "20107-2.9"N best12. ;
format "20107-3.0"N best12. ;
format "20107-3.1"N best12. ;
format "20107-3.2"N best12. ;
format "20107-3.3"N best12. ;
format "20107-3.4"N best12. ;
format "20107-3.5"N best12. ;
format "20107-3.6"N best12. ;
format "20107-3.7"N best12. ;
format "20107-3.8"N best12. ;
format "20107-3.9"N best12. ;
format "20110-0.0"N best12. ;
format "20110-0.1"N best12. ;
format "20110-0.2"N best12. ;
format "20110-0.3"N best12. ;
format "20110-0.4"N best12. ;
format "20110-0.5"N best12. ;
format "20110-0.6"N best12. ;
format "20110-0.7"N best12. ;
format "20110-0.8"N best12. ;
format "20110-0.9"N best12. ;
format "20110-0.10"N best12. ;
format "20110-1.0"N best12. ;
format "20110-1.1"N best12. ;
format "20110-1.2"N best12. ;
format "20110-1.3"N best12. ;
format "20110-1.4"N best12. ;
format "20110-1.5"N best12. ;
format "20110-1.6"N best12. ;
format "20110-1.7"N best12. ;
format "20110-1.8"N best12. ;
format "20110-1.9"N best12. ;
format "20110-1.10"N best12. ;
format "20110-2.0"N best12. ;
format "20110-2.1"N best12. ;
format "20110-2.2"N best12. ;
format "20110-2.3"N best12. ;
format "20110-2.4"N best12. ;
format "20110-2.5"N best12. ;
format "20110-2.6"N best12. ;
format "20110-2.7"N best12. ;
format "20110-2.8"N best12. ;
format "20110-2.9"N best12. ;
format "20110-2.10"N best12. ;
format "20110-3.0"N best12. ;
format "20110-3.1"N best12. ;
format "20110-3.2"N best12. ;
format "20110-3.3"N best12. ;
format "20110-3.4"N best12. ;
format "20110-3.5"N best12. ;
format "20110-3.6"N best12. ;
format "20110-3.7"N best12. ;
format "20110-3.8"N best12. ;
format "20110-3.9"N best12. ;
format "20110-3.10"N best12. ;
format "20116-0.0"N best12. ;
format "20116-1.0"N best12. ;
format "20116-2.0"N best12. ;
format "20116-3.0"N best12. ;
format "20117-0.0"N best12. ;
format "20117-1.0"N best12. ;
format "20117-2.0"N best12. ;
format "20117-3.0"N best12. ;
format "20119-0.0"N best12. ;
format "21000-0.0"N best12. ;
format "21000-1.0"N best12. ;
format "21000-2.0"N best12. ;
format "21000-3.0"N best12. ;
format "21001-0.0"N best12. ;
format "21001-1.0"N best12. ;
format "21001-2.0"N best12. ;
format "21001-3.0"N best12. ;
format "21002-0.0"N best12. ;
format "21002-1.0"N best12. ;
format "21002-2.0"N best12. ;
format "21002-3.0"N best12. ;
format "21003-0.0"N best12. ;
format "21003-1.0"N best12. ;
format "21003-2.0"N best12. ;
format "21003-3.0"N best12. ;
format "22000-0.0"N best12. ;
format "22001-0.0"N best12. ;
format "22003-0.0"N best12. ;
format "22004-0.0"N best12. ;
format "22005-0.0"N best12. ;
format "22006-0.0"N best12. ;
format "22007-0.0"N $15. ;
format "22008-0.0"N $15. ;
format "22009-0.1"N best12. ;
format "22009-0.2"N best12. ;
format "22009-0.3"N best12. ;
format "22009-0.4"N best12. ;
format "22009-0.5"N best12. ;
format "22009-0.6"N best12. ;
format "22009-0.7"N best12. ;
format "22009-0.8"N best12. ;
format "22009-0.9"N best12. ;
format "22009-0.10"N best12. ;
format "22009-0.11"N best12. ;
format "22009-0.12"N best12. ;
format "22009-0.13"N best12. ;
format "22009-0.14"N best12. ;
format "22009-0.15"N best12. ;
format "22009-0.16"N best12. ;
format "22009-0.17"N best12. ;
format "22009-0.18"N best12. ;
format "22009-0.19"N best12. ;
format "22009-0.20"N best12. ;
format "22009-0.21"N best12. ;
format "22009-0.22"N best12. ;
format "22009-0.23"N best12. ;
format "22009-0.24"N best12. ;
format "22009-0.25"N best12. ;
format "22009-0.26"N best12. ;
format "22009-0.27"N best12. ;
format "22009-0.28"N best12. ;
format "22009-0.29"N best12. ;
format "22009-0.30"N best12. ;
format "22009-0.31"N best12. ;
format "22009-0.32"N best12. ;
format "22009-0.33"N best12. ;
format "22009-0.34"N best12. ;
format "22009-0.35"N best12. ;
format "22009-0.36"N best12. ;
format "22009-0.37"N best12. ;
format "22009-0.38"N best12. ;
format "22009-0.39"N best12. ;
format "22009-0.40"N best12. ;
format "22010-0.0"N best12. ;
format "22011-0.0"N best12. ;
format "22011-0.1"N best12. ;
format "22011-0.2"N best12. ;
format "22011-0.3"N best12. ;
format "22011-0.4"N best12. ;
format "22012-0.0"N best12. ;
format "22012-0.1"N best12. ;
format "22012-0.2"N best12. ;
format "22012-0.3"N best12. ;
format "22012-0.4"N best12. ;
format "22013-0.0"N best12. ;
format "22013-0.1"N best12. ;
format "22013-0.2"N best12. ;
format "22013-0.3"N best12. ;
format "22013-0.4"N best12. ;
format "22018-0.0"N best12. ;
format "22019-0.0"N best12. ;
format "22032-0.0"N best12. ;
format "22032-1.0"N best12. ;
format "22032-2.0"N best12. ;
format "22032-3.0"N best12. ;
format "22033-0.0"N best12. ;
format "22033-1.0"N best12. ;
format "22033-2.0"N best12. ;
format "22033-3.0"N best12. ;
format "22034-0.0"N best12. ;
format "22034-1.0"N best12. ;
format "22034-2.0"N best12. ;
format "22034-3.0"N best12. ;
format "22037-0.0"N best12. ;
format "22037-1.0"N best12. ;
format "22037-2.0"N best12. ;
format "22037-3.0"N best12. ;
format "22038-0.0"N best12. ;
format "22038-1.0"N best12. ;
format "22038-2.0"N best12. ;
format "22038-3.0"N best12. ;
format "22039-0.0"N best12. ;
format "22039-1.0"N best12. ;
format "22039-2.0"N best12. ;
format "22039-3.0"N best12. ;
format "22040-0.0"N best12. ;
format "22040-1.0"N best12. ;
format "22040-2.0"N best12. ;
format "22040-3.0"N best12. ;
format "23098-0.0"N best12. ;
format "23098-1.0"N best12. ;
format "23098-2.0"N best12. ;
format "23098-3.0"N best12. ;
format "23099-0.0"N best12. ;
format "23099-1.0"N best12. ;
format "23099-2.0"N best12. ;
format "23099-3.0"N best12. ;
format "23100-0.0"N best12. ;
format "23100-1.0"N best12. ;
format "23100-2.0"N best12. ;
format "23100-3.0"N best12. ;
format "23101-0.0"N best12. ;
format "23101-1.0"N best12. ;
format "23101-2.0"N best12. ;
format "23101-3.0"N best12. ;
format "23102-0.0"N best12. ;
format "23102-1.0"N best12. ;
format "23102-2.0"N best12. ;
format "23102-3.0"N best12. ;
format "23104-0.0"N best12. ;
format "23104-1.0"N best12. ;
format "23104-2.0"N best12. ;
format "23104-3.0"N best12. ;
format "23105-0.0"N best12. ;
format "23105-1.0"N best12. ;
format "23105-2.0"N best12. ;
format "23105-3.0"N best12. ;
format "105010-0.0"N datetime. ;
format "105010-1.0"N datetime. ;
format "105010-2.0"N datetime. ;
format "105010-3.0"N datetime. ;
format "105010-4.0"N datetime. ;
format VAR363 best12. ;
format "22189-0.0"N best12. ;
format VAR365 best12. ;
format "20077-0.0"N best12. ;
format "22020-0.0"N best12. ;
format "22021-0.0"N best12. ;
informat VAR369 best23. ;
informat "22027-0.0"N best23.;
input
eid
"31-0.0"N
"34-0.0"N
"48-0.0"N
"48-1.0"N
"48-2.0"N
"48-3.0"N 
"50-0.0"N
"50-1.0"N
"50-2.0"N
"50-3.0"N 
"52-0.0"N
"54-0.0"N
"54-1.0"N
"54-2.0"N
"54-3.0"N 
"738-0.0"N
"738-1.0"N
"738-2.0"N
"864-0.0"N
"864-1.0"N
"864-2.0"N
"864-3.0"N 
"874-0.0"N
"874-1.0"N
"874-2.0"N
"874-3.0"N 
"884-0.0"N
"884-1.0"N
"884-2.0"N
"884-3.0"N 
"894-0.0"N
"894-1.0"N
"894-2.0"N
"894-3.0"N 
"904-0.0"N
"904-1.0"N
"904-2.0"N
"904-3.0"N 
"914-0.0"N
"914-1.0"N
"914-2.0"N
"914-3.0"N 
"924-0.0"N
"924-1.0"N
"924-2.0"N
"924-3.0"N 
"1160-0.0"N
"1160-1.0"N
"1160-2.0"N
"2443-0.0"N
"2443-1.0"N
"2443-2.0"N
"2443-3.0"N 
"2453-0.0"N
"2453-1.0"N
"2453-2.0"N
"2453-3.0"N 
"2814-0.0"N
"2814-1.0"N 
"2814-2.0"N
"2814-3.0"N 
"6138-0.0"N
"6138-0.1"N
"6138-0.2"N
"6138-0.3"N
"6138-0.4"N
"6138-0.5"N
"6138-1.0"N
"6138-1.1"N
"6138-1.2"N
"6138-1.3"N
"6138-1.4"N 
"6138-1.5"N 
"6138-2.0"N
"6138-2.1"N
"6138-2.2"N
"6138-2.3"N
"6138-2.4"N 
"6138-2.5"N 
"6138-3.0"N 
"6138-3.1"N 
"6138-3.2"N 
"6138-3.3"N 
"6138-3.4"N 
"6138-3.5"N 
"6142-0.0"N
"6142-0.1"N
"6142-0.2"N 
"6142-0.3"N 
"6142-0.4"N 
"6142-0.5"N 
"6142-0.6"N 
"6142-1.0"N
"6142-1.1"N 
"6142-1.2"N 
"6142-1.3"N 
"6142-1.4"N 
"6142-1.5"N 
"6142-1.6"N 
"6142-2.0"N
"6142-2.1"N 
"6142-2.2"N 
"6142-2.3"N 
"6142-2.4"N 
"6142-2.5"N 
"6142-2.6"N 
"6142-3.0"N 
"6142-3.1"N 
"6142-3.2"N 
"6142-3.3"N 
"6142-3.4"N 
"6142-3.5"N 
"6142-3.6"N 
"6150-0.0"N
"6150-0.1"N
"6150-0.2"N 
"6150-0.3"N 
"6150-1.0"N
"6150-1.1"N 
"6150-1.2"N 
"6150-1.3"N 
"6150-2.0"N
"6150-2.1"N 
"6150-2.2"N 
"6150-2.3"N 
"20107-0.0"N
"20107-0.1"N
"20107-0.2"N
"20107-0.3"N 
"20107-0.4"N 
"20107-0.5"N 
"20107-0.6"N 
"20107-0.7"N 
"20107-0.8"N 
"20107-0.9"N 
"20107-1.0"N
"20107-1.1"N
"20107-1.2"N
"20107-1.3"N 
"20107-1.4"N 
"20107-1.5"N 
"20107-1.6"N 
"20107-1.7"N 
"20107-1.8"N 
"20107-1.9"N 
"20107-2.0"N
"20107-2.1"N
"20107-2.2"N
"20107-2.3"N 
"20107-2.4"N 
"20107-2.5"N 
"20107-2.6"N 
"20107-2.7"N 
"20107-2.8"N 
"20107-2.9"N 
"20107-3.0"N 
"20107-3.1"N 
"20107-3.2"N 
"20107-3.3"N 
"20107-3.4"N 
"20107-3.5"N 
"20107-3.6"N 
"20107-3.7"N 
"20107-3.8"N 
"20107-3.9"N 
"20110-0.0"N
"20110-0.1"N
"20110-0.2"N
"20110-0.3"N
"20110-0.4"N 
"20110-0.5"N 
"20110-0.6"N 
"20110-0.7"N 
"20110-0.8"N 
"20110-0.9"N 
"20110-0.10"N 
"20110-1.0"N
"20110-1.1"N
"20110-1.2"N 
"20110-1.3"N 
"20110-1.4"N 
"20110-1.5"N 
"20110-1.6"N 
"20110-1.7"N 
"20110-1.8"N 
"20110-1.9"N 
"20110-1.10"N 
"20110-2.0"N
"20110-2.1"N
"20110-2.2"N 
"20110-2.3"N 
"20110-2.4"N 
"20110-2.5"N 
"20110-2.6"N 
"20110-2.7"N 
"20110-2.8"N 
"20110-2.9"N 
"20110-2.10"N 
"20110-3.0"N 
"20110-3.1"N 
"20110-3.2"N 
"20110-3.3"N 
"20110-3.4"N 
"20110-3.5"N 
"20110-3.6"N 
"20110-3.7"N 
"20110-3.8"N 
"20110-3.9"N 
"20110-3.10"N 
"20116-0.0"N
"20116-1.0"N
"20116-2.0"N
"20116-3.0"N 
"20117-0.0"N
"20117-1.0"N
"20117-2.0"N
"20117-3.0"N 
"20119-0.0"N 
"21000-0.0"N
"21000-1.0"N
"21000-2.0"N
"21000-3.0"N 
"21001-0.0"N
"21001-1.0"N
"21001-2.0"N
"21001-3.0"N 
"21002-0.0"N
"21002-1.0"N
"21002-2.0"N
"21002-3.0"N 
"21003-0.0"N
"21003-1.0"N
"21003-2.0"N
"21003-3.0"N 
"22000-0.0"N
"22001-0.0"N
"22003-0.0"N
"22004-0.0"N
"22005-0.0"N
"22006-0.0"N
"22007-0.0"N $
"22008-0.0"N $
"22009-0.1"N
"22009-0.2"N
"22009-0.3"N
"22009-0.4"N
"22009-0.5"N
"22009-0.6"N
"22009-0.7"N
"22009-0.8"N
"22009-0.9"N
"22009-0.10"N
"22009-0.11"N
"22009-0.12"N
"22009-0.13"N
"22009-0.14"N
"22009-0.15"N
"22009-0.16"N
"22009-0.17"N
"22009-0.18"N
"22009-0.19"N
"22009-0.20"N
"22009-0.21"N
"22009-0.22"N
"22009-0.23"N
"22009-0.24"N
"22009-0.25"N
"22009-0.26"N
"22009-0.27"N
"22009-0.28"N
"22009-0.29"N
"22009-0.30"N
"22009-0.31"N
"22009-0.32"N
"22009-0.33"N
"22009-0.34"N
"22009-0.35"N
"22009-0.36"N
"22009-0.37"N
"22009-0.38"N
"22009-0.39"N
"22009-0.40"N
"22010-0.0"N 
"22011-0.0"N 
"22011-0.1"N 
"22011-0.2"N 
"22011-0.3"N 
"22011-0.4"N 
"22012-0.0"N 
"22012-0.1"N 
"22012-0.2"N 
"22012-0.3"N 
"22012-0.4"N 
"22013-0.0"N 
"22013-0.1"N 
"22013-0.2"N 
"22013-0.3"N 
"22013-0.4"N 
"22018-0.0"N 
"22019-0.0"N 
"22032-0.0"N
"22032-1.0"N
"22032-2.0"N
"22032-3.0"N 
"22033-0.0"N
"22033-1.0"N
"22033-2.0"N
"22033-3.0"N 
"22034-0.0"N
"22034-1.0"N
"22034-2.0"N
"22034-3.0"N 
"22037-0.0"N
"22037-1.0"N
"22037-2.0"N
"22037-3.0"N 
"22038-0.0"N
"22038-1.0"N
"22038-2.0"N
"22038-3.0"N 
"22039-0.0"N
"22039-1.0"N
"22039-2.0"N
"22039-3.0"N 
"22040-0.0"N
"22040-1.0"N
"22040-2.0"N
"22040-3.0"N 
"23098-0.0"N
"23098-1.0"N
"23098-2.0"N
"23098-3.0"N 
"23099-0.0"N
"23099-1.0"N
"23099-2.0"N
"23099-3.0"N 
"23100-0.0"N
"23100-1.0"N
"23100-2.0"N
"23100-3.0"N 
"23101-0.0"N
"23101-1.0"N
"23101-2.0"N
"23101-3.0"N 
"23102-0.0"N
"23102-1.0"N
"23102-2.0"N
"23102-3.0"N 
"23104-0.0"N
"23104-1.0"N
"23104-2.0"N
"23104-3.0"N 
"23105-0.0"N
"23105-1.0"N
"23105-2.0"N
"23105-3.0"N 
"105010-0.0"N
"105010-1.0"N
"105010-2.0"N
"105010-3.0"N
"105010-4.0"N
VAR363
"22189-0.0"N
VAR365
"20077-0.0"N
"22020-0.0"N
"22021-0.0"N
VAR369
"22027-0.0"N
;
if _ERROR_ then call symputx('_EFIERR_',1);  /* set ERROR detection macro variable */
run;