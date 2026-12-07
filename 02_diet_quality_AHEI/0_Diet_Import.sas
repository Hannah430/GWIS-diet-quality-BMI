/**********************************************************************
*   PRODUCT:   SAS
*   VERSION:   SAS 9.4
*   CREATOR:   HH
*   DATE:      20JUN24
*   DESC:      Generated SAS Datastep Code
*   GOAL:      To import UKB Diet dataset while specifying variables formatting
***********************************************************************/



/* This file is %included by other scripts, which define &root. and &codedir. */

data WORK.UKB    ;
%let _EFIERR_ = 0; /* set the ERROR detection macro variable */
infile "&root./AHEI_only_updated.csv" /* full extract; AHEI_only_sample.csv (n=500) was used for testing */ delimiter = ',' MISSOVER DSD lrecl=32767 firstobs=2 ;

informat eid best32. ;
informat "20077-0.0"N best32. ;
informat "20078-0.0"N yymmdd10. ;
informat "20078-1.0"N yymmdd10. ;
informat "20078-2.0"N yymmdd10. ;
informat "20078-3.0"N yymmdd10. ;
informat "20078-4.0"N yymmdd10. ;
informat "20079-0.0"N best32. ;
informat "20079-1.0"N best32. ;
informat "20079-2.0"N best32. ;
informat "20079-3.0"N best32. ;
informat "20079-4.0"N best32. ;
informat "20080-0.0"N best32. ;
informat "20080-1.0"N best32. ;
informat "20080-2.0"N best32. ;
informat "20080-3.0"N best32. ;
informat "20080-4.0"N best32. ;
informat "20081-0.0"N best32. ;
informat "20081-1.0"N best32. ;
informat "20081-2.0"N best32. ;
informat "20081-3.0"N best32. ;
informat "20081-4.0"N best32. ;
informat "20082-0.0"N best32. ;
informat "20082-1.0"N best32. ;
informat "20082-2.0"N best32. ;
informat "20082-3.0"N best32. ;
informat "20082-4.0"N best32. ;
informat "20083-0.0"N best32. ;
informat "20083-1.0"N best32. ;
informat "20083-2.0"N best32. ;
informat "20083-3.0"N best32. ;
informat "20083-4.0"N best32. ;
informat "20088-0.0"N best32. ;
informat "20088-0.1"N best32. ;
informat "20088-0.2"N best32. ;
informat "20088-0.3"N best32. ;
informat "20088-0.4"N best32. ;
informat "20088-0.5"N best32. ;
informat "20088-0.6"N best32. ;
informat "20088-0.7"N best32. ;
informat "20088-0.8"N best32. ;
informat "20088-0.9"N best32. ;
informat "20088-0.10"N best32. ;
informat "20088-0.11"N best32. ;
informat "20088-0.12"N best32. ;
informat "20088-0.13"N best32. ;
informat "20088-0.14"N best32. ;
informat "20088-0.15"N best32. ;
informat "20088-0.16"N best32. ;
informat "20088-1.0"N best32. ;
informat "20088-1.1"N best32. ;
informat "20088-1.2"N best32. ;
informat "20088-1.3"N best32. ;
informat "20088-1.4"N best32. ;
informat "20088-1.5"N best32. ;
informat "20088-1.6"N best32. ;
informat "20088-1.7"N best32. ;
informat "20088-1.8"N best32. ;
informat "20088-1.9"N best32. ;
informat "20088-1.10"N best32. ;
informat "20088-1.11"N best32. ;
informat "20088-1.12"N best32. ;
informat "20088-1.13"N best32. ;
informat "20088-1.14"N best32. ;
informat "20088-1.15"N best32. ;
informat "20088-1.16"N best32. ;
informat "20088-2.0"N best32. ;
informat "20088-2.1"N best32. ;
informat "20088-2.2"N best32. ;
informat "20088-2.3"N best32. ;
informat "20088-2.4"N best32. ;
informat "20088-2.5"N best32. ;
informat "20088-2.6"N best32. ;
informat "20088-2.7"N best32. ;
informat "20088-2.8"N best32. ;
informat "20088-2.9"N best32. ;
informat "20088-2.10"N best32. ;
informat "20088-2.11"N best32. ;
informat "20088-2.12"N best32. ;
informat "20088-2.13"N best32. ;
informat "20088-2.14"N best32. ;
informat "20088-2.15"N best32. ;
informat "20088-2.16"N best32. ;
informat "20088-3.0"N best32. ;
informat "20088-3.1"N best32. ;
informat "20088-3.2"N best32. ;
informat "20088-3.3"N best32. ;
informat "20088-3.4"N best32. ;
informat "20088-3.5"N best32. ;
informat "20088-3.6"N best32. ;
informat "20088-3.7"N best32. ;
informat "20088-3.8"N best32. ;
informat "20088-3.9"N best32. ;
informat "20088-3.10"N best32. ;
informat "20088-3.11"N best32. ;
informat "20088-3.12"N best32. ;
informat "20088-3.13"N best32. ;
informat "20088-3.14"N best32. ;
informat "20088-3.15"N best32. ;
informat "20088-3.16"N best32. ;
informat "20088-4.0"N best32. ;
informat "20088-4.1"N best32. ;
informat "20088-4.2"N best32. ;
informat "20088-4.3"N best32. ;
informat "20088-4.4"N best32. ;
informat "20088-4.5"N best32. ;
informat "20088-4.6"N best32. ;
informat "20088-4.7"N best32. ;
informat "20088-4.8"N best32. ;
informat "20088-4.9"N best32. ;
informat "20088-4.10"N best32. ;
informat "20088-4.11"N best32. ;
informat "20088-4.12"N best32. ;
informat "20088-4.13"N best32. ;
informat "20088-4.14"N best32. ;
informat "20088-4.15"N best32. ;
informat "20088-4.16"N best32. ;
informat "20091-0.0"N best32. ;
informat "20091-0.1"N best32. ;
informat "20091-0.2"N best32. ;
informat "20091-0.3"N best32. ;
informat "20091-0.4"N best32. ;
informat "20091-1.0"N best32. ;
informat "20091-1.1"N best32. ;
informat "20091-1.2"N best32. ;
informat "20091-1.3"N best32. ;
informat "20091-1.4"N best32. ;
informat "20091-2.0"N best32. ;
informat "20091-2.1"N best32. ;
informat "20091-2.2"N best32. ;
informat "20091-2.3"N best32. ;
informat "20091-2.4"N best32. ;
informat "20091-3.0"N best32. ;
informat "20091-3.1"N best32. ;
informat "20091-3.2"N best32. ;
informat "20091-3.3"N best32. ;
informat "20091-3.4"N best32. ;
informat "20091-4.0"N best32. ;
informat "20091-4.1"N best32. ;
informat "20091-4.2"N best32. ;
informat "20091-4.3"N best32. ;
informat "20091-4.4"N best32. ;
informat "20092-0.0"N best32. ;
informat "20092-0.1"N best32. ;
informat "20092-0.2"N best32. ;
informat "20092-0.3"N best32. ;
informat "20092-0.4"N best32. ;
informat "20092-1.0"N best32. ;
informat "20092-1.1"N best32. ;
informat "20092-1.2"N best32. ;
informat "20092-1.3"N best32. ;
informat "20092-1.4"N best32. ;
informat "20092-2.0"N best32. ;
informat "20092-2.1"N best32. ;
informat "20092-2.2"N best32. ;
informat "20092-2.3"N best32. ;
informat "20092-2.4"N best32. ;
informat "20092-3.0"N best32. ;
informat "20092-3.1"N best32. ;
informat "20092-3.2"N best32. ;
informat "20092-3.3"N best32. ;
informat "20092-3.4"N best32. ;
informat "20092-4.0"N best32. ;
informat "20092-4.1"N best32. ;
informat "20092-4.2"N best32. ;
informat "20092-4.3"N best32. ;
informat "20092-4.4"N best32. ;
informat "20093-0.0"N best32. ;
informat "20093-0.1"N best32. ;
informat "20093-0.2"N best32. ;
informat "20093-0.3"N best32. ;
informat "20093-1.0"N best32. ;
informat "20093-1.1"N best32. ;
informat "20093-1.2"N best32. ;
informat "20093-1.3"N best32. ;
informat "20093-2.0"N best32. ;
informat "20093-2.1"N best32. ;
informat "20093-2.2"N best32. ;
informat "20093-2.3"N best32. ;
informat "20093-3.0"N best32. ;
informat "20093-3.1"N best32. ;
informat "20093-3.2"N best32. ;
informat "20093-3.3"N best32. ;
informat "20093-4.0"N best32. ;
informat "20093-4.1"N best32. ;
informat "20093-4.2"N best32. ;
informat "20093-4.3"N best32. ;
informat "20094-0.0"N best32. ;
informat "20094-0.1"N best32. ;
informat "20094-0.2"N best32. ;
informat "20094-0.3"N best32. ;
informat "20094-0.4"N best32. ;
informat "20094-1.0"N best32. ;
informat "20094-1.1"N best32. ;
informat "20094-1.2"N best32. ;
informat "20094-1.3"N best32. ;
informat "20094-1.4"N best32. ;
informat "20094-2.0"N best32. ;
informat "20094-2.1"N best32. ;
informat "20094-2.2"N best32. ;
informat "20094-2.3"N best32. ;
informat "20094-2.4"N best32. ;
informat "20094-3.0"N best32. ;
informat "20094-3.1"N best32. ;
informat "20094-3.2"N best32. ;
informat "20094-3.3"N best32. ;
informat "20094-3.4"N best32. ;
informat "20094-4.0"N best32. ;
informat "20094-4.1"N best32. ;
informat "20094-4.2"N best32. ;
informat "20094-4.3"N best32. ;
informat "20094-4.4"N best32. ;
informat "20095-0.0"N best32. ;
informat "20095-0.1"N best32. ;
informat "20095-0.2"N best32. ;
informat "20095-1.0"N best32. ;
informat "20095-1.1"N best32. ;
informat "20095-1.2"N best32. ;
informat "20095-2.0"N best32. ;
informat "20095-2.1"N best32. ;
informat "20095-2.2"N best32. ;
informat "20095-3.0"N best32. ;
informat "20095-3.1"N best32. ;
informat "20095-3.2"N best32. ;
informat "20095-4.0"N best32. ;
informat "20095-4.1"N best32. ;
informat "20095-4.2"N best32. ;
informat "20096-0.0"N best32. ;
informat "20096-0.1"N best32. ;
informat "20096-1.0"N best32. ;
informat "20096-1.1"N best32. ;
informat "20096-2.0"N best32. ;
informat "20096-2.1"N best32. ;
informat "20096-3.0"N best32. ;
informat "20096-3.1"N best32. ;
informat "20096-4.0"N best32. ;
informat "20096-4.1"N best32. ;
informat "20097-0.0"N best32. ;
informat "20097-0.1"N best32. ;
informat "20097-1.0"N best32. ;
informat "20097-1.1"N best32. ;
informat "20097-2.0"N best32. ;
informat "20097-2.1"N best32. ;
informat "20097-3.0"N best32. ;
informat "20097-3.1"N best32. ;
informat "20097-4.0"N best32. ;
informat "20097-4.1"N best32. ;
informat "100170-0.0"N best32. ;
informat "100170-1.0"N best32. ;
informat "100170-2.0"N best32. ;
informat "100170-3.0"N best32. ;
informat "100170-4.0"N best32. ;
informat "100180-0.0"N best32. ;
informat "100180-1.0"N best32. ;
informat "100180-2.0"N best32. ;
informat "100180-3.0"N best32. ;
informat "100180-4.0"N best32. ;
informat "100190-0.0"N best32. ;
informat "100190-1.0"N best32. ;
informat "100190-2.0"N best32. ;
informat "100190-3.0"N best32. ;
informat "100190-4.0"N best32. ;
informat "100200-0.0"N best32. ;
informat "100200-1.0"N best32. ;
informat "100200-2.0"N best32. ;
informat "100200-3.0"N best32. ;
informat "100200-4.0"N best32. ;
informat "100210-0.0"N best32. ;
informat "100210-1.0"N best32. ;
informat "100210-2.0"N best32. ;
informat "100210-3.0"N best32. ;
informat "100210-4.0"N best32. ;
informat "100220-0.0"N best32. ;
informat "100220-1.0"N best32. ;
informat "100220-2.0"N best32. ;
informat "100220-3.0"N best32. ;
informat "100220-4.0"N best32. ;
informat "100580-0.0"N best32. ;
informat "100580-1.0"N best32. ;
informat "100580-2.0"N best32. ;
informat "100580-3.0"N best32. ;
informat "100580-4.0"N best32. ;
informat "100590-0.0"N best32. ;
informat "100590-1.0"N best32. ;
informat "100590-2.0"N best32. ;
informat "100590-3.0"N best32. ;
informat "100590-4.0"N best32. ;
informat "100630-0.0"N best32. ;
informat "100630-1.0"N best32. ;
informat "100630-2.0"N best32. ;
informat "100630-3.0"N best32. ;
informat "100630-4.0"N best32. ;
informat "100670-0.0"N best32. ;
informat "100670-1.0"N best32. ;
informat "100670-2.0"N best32. ;
informat "100670-3.0"N best32. ;
informat "100670-4.0"N best32. ;
informat "100710-0.0"N best32. ;
informat "100710-1.0"N best32. ;
informat "100710-2.0"N best32. ;
informat "100710-3.0"N best32. ;
informat "100710-4.0"N best32. ;
informat "100720-0.0"N best32. ;
informat "100720-1.0"N best32. ;
informat "100720-2.0"N best32. ;
informat "100720-3.0"N best32. ;
informat "100720-4.0"N best32. ;
informat "100730-0.0"N best32. ;
informat "100730-1.0"N best32. ;
informat "100730-2.0"N best32. ;
informat "100730-3.0"N best32. ;
informat "100730-4.0"N best32. ;
informat "100740-0.0"N best32. ;
informat "100740-1.0"N best32. ;
informat "100740-2.0"N best32. ;
informat "100740-3.0"N best32. ;
informat "100740-4.0"N best32. ;
informat "100760-0.0"N best32. ;
informat "100760-1.0"N best32. ;
informat "100760-2.0"N best32. ;
informat "100760-3.0"N best32. ;
informat "100760-4.0"N best32. ;
informat "100770-0.0"N best32. ;
informat "100770-1.0"N best32. ;
informat "100770-2.0"N best32. ;
informat "100770-3.0"N best32. ;
informat "100770-4.0"N best32. ;
informat "100800-0.0"N best32. ;
informat "100800-1.0"N best32. ;
informat "100800-2.0"N best32. ;
informat "100800-3.0"N best32. ;
informat "100800-4.0"N best32. ;
informat "100810-0.0"N best32. ;
informat "100810-1.0"N best32. ;
informat "100810-2.0"N best32. ;
informat "100810-3.0"N best32. ;
informat "100810-4.0"N best32. ;
informat "100820-0.0"N best32. ;
informat "100820-1.0"N best32. ;
informat "100820-2.0"N best32. ;
informat "100820-3.0"N best32. ;
informat "100820-4.0"N best32. ;
informat "100840-0.0"N best32. ;
informat "100840-1.0"N best32. ;
informat "100840-2.0"N best32. ;
informat "100840-3.0"N best32. ;
informat "100840-4.0"N best32. ;
informat "100850-0.0"N best32. ;
informat "100850-1.0"N best32. ;
informat "100850-2.0"N best32. ;
informat "100850-3.0"N best32. ;
informat "100850-4.0"N best32. ;
informat "100940-0.0"N best32. ;
informat "100940-1.0"N best32. ;
informat "100940-2.0"N best32. ;
informat "100940-3.0"N best32. ;
informat "100940-4.0"N best32. ;
informat "100950-0.0"N best32. ;
informat "100950-1.0"N best32. ;
informat "100950-2.0"N best32. ;
informat "100950-3.0"N best32. ;
informat "100950-4.0"N best32. ;
informat "101020-0.0"N best32. ;
informat "101020-1.0"N best32. ;
informat "101020-2.0"N best32. ;
informat "101020-3.0"N best32. ;
informat "101020-4.0"N best32. ;
informat "101090-0.0"N best32. ;
informat "101090-1.0"N best32. ;
informat "101090-2.0"N best32. ;
informat "101090-3.0"N best32. ;
informat "101090-4.0"N best32. ;
informat "101160-0.0"N best32. ;
informat "101160-1.0"N best32. ;
informat "101160-2.0"N best32. ;
informat "101160-3.0"N best32. ;
informat "101160-4.0"N best32. ;
informat "102410-0.0"N best32. ;
informat "102410-1.0"N best32. ;
informat "102410-2.0"N best32. ;
informat "102410-3.0"N best32. ;
informat "102410-4.0"N best32. ;
informat "102420-0.0"N best32. ;
informat "102420-1.0"N best32. ;
informat "102420-2.0"N best32. ;
informat "102420-3.0"N best32. ;
informat "102420-4.0"N best32. ;
informat "102430-0.0"N best32. ;
informat "102430-1.0"N best32. ;
informat "102430-2.0"N best32. ;
informat "102430-3.0"N best32. ;
informat "102430-4.0"N best32. ;
informat "102440-0.0"N best32. ;
informat "102440-1.0"N best32. ;
informat "102440-2.0"N best32. ;
informat "102440-3.0"N best32. ;
informat "102440-4.0"N best32. ;
informat "102450-0.0"N best32. ;
informat "102450-1.0"N best32. ;
informat "102450-2.0"N best32. ;
informat "102450-3.0"N best32. ;
informat "102450-4.0"N best32. ;
informat "102700-0.0"N best32. ;
informat "102700-1.0"N best32. ;
informat "102700-2.0"N best32. ;
informat "102700-3.0"N best32. ;
informat "102700-4.0"N best32. ;
informat "102720-0.0"N best32. ;
informat "102720-1.0"N best32. ;
informat "102720-2.0"N best32. ;
informat "102720-3.0"N best32. ;
informat "102720-4.0"N best32. ;
informat "102740-0.0"N best32. ;
informat "102740-1.0"N best32. ;
informat "102740-2.0"N best32. ;
informat "102740-3.0"N best32. ;
informat "102740-4.0"N best32. ;
informat "102780-0.0"N best32. ;
informat "102780-1.0"N best32. ;
informat "102780-2.0"N best32. ;
informat "102780-3.0"N best32. ;
informat "102780-4.0"N best32. ;
informat "103000-0.0"N best32. ;
informat "103000-1.0"N best32. ;
informat "103000-2.0"N best32. ;
informat "103000-3.0"N best32. ;
informat "103000-4.0"N best32. ;
informat "103010-0.0"N best32. ;
informat "103010-1.0"N best32. ;
informat "103010-2.0"N best32. ;
informat "103010-3.0"N best32. ;
informat "103010-4.0"N best32. ;
informat "103020-0.0"N best32. ;
informat "103020-1.0"N best32. ;
informat "103020-2.0"N best32. ;
informat "103020-3.0"N best32. ;
informat "103020-4.0"N best32. ;
informat "103030-0.0"N best32. ;
informat "103030-1.0"N best32. ;
informat "103030-2.0"N best32. ;
informat "103030-3.0"N best32. ;
informat "103030-4.0"N best32. ;
informat "103040-0.0"N best32. ;
informat "103040-1.0"N best32. ;
informat "103040-2.0"N best32. ;
informat "103040-3.0"N best32. ;
informat "103040-4.0"N best32. ;
informat "103070-0.0"N best32. ;
informat "103070-1.0"N best32. ;
informat "103070-2.0"N best32. ;
informat "103070-3.0"N best32. ;
informat "103070-4.0"N best32. ;
informat "103080-0.0"N best32. ;
informat "103080-1.0"N best32. ;
informat "103080-2.0"N best32. ;
informat "103080-3.0"N best32. ;
informat "103080-4.0"N best32. ;
informat "103090-0.0"N best32. ;
informat "103090-1.0"N best32. ;
informat "103090-2.0"N best32. ;
informat "103090-3.0"N best32. ;
informat "103090-4.0"N best32. ;
informat "103250-0.0"N best32. ;
informat "103250-1.0"N best32. ;
informat "103250-2.0"N best32. ;
informat "103250-3.0"N best32. ;
informat "103250-4.0"N best32. ;
informat "103260-0.0"N best32. ;
informat "103260-1.0"N best32. ;
informat "103260-2.0"N best32. ;
informat "103260-3.0"N best32. ;
informat "103260-4.0"N best32. ;
informat "103270-0.0"N best32. ;
informat "103270-1.0"N best32. ;
informat "103270-2.0"N best32. ;
informat "103270-3.0"N best32. ;
informat "103270-4.0"N best32. ;
informat "103290-0.0"N best32. ;
informat "103290-1.0"N best32. ;
informat "103290-2.0"N best32. ;
informat "103290-3.0"N best32. ;
informat "103290-4.0"N best32. ;
informat "103310-0.0"N best32. ;
informat "103310-1.0"N best32. ;
informat "103310-2.0"N best32. ;
informat "103310-3.0"N best32. ;
informat "103310-4.0"N best32. ;
informat "103990-0.0"N best32. ;
informat "103990-1.0"N best32. ;
informat "103990-2.0"N best32. ;
informat "103990-3.0"N best32. ;
informat "103990-4.0"N best32. ;
informat "104000-0.0"N best32. ;
informat "104000-1.0"N best32. ;
informat "104000-2.0"N best32. ;
informat "104000-3.0"N best32. ;
informat "104000-4.0"N best32. ;
informat "104010-0.0"N best32. ;
informat "104010-1.0"N best32. ;
informat "104010-2.0"N best32. ;
informat "104010-3.0"N best32. ;
informat "104010-4.0"N best32. ;
informat "104020-0.0"N best32. ;
informat "104020-1.0"N best32. ;
informat "104020-2.0"N best32. ;
informat "104020-3.0"N best32. ;
informat "104020-4.0"N best32. ;
informat "104030-0.0"N best32. ;
informat "104030-1.0"N best32. ;
informat "104030-2.0"N best32. ;
informat "104030-3.0"N best32. ;
informat "104030-4.0"N best32. ;
informat "104040-0.0"N best32. ;
informat "104040-1.0"N best32. ;
informat "104040-2.0"N best32. ;
informat "104040-3.0"N best32. ;
informat "104040-4.0"N best32. ;
informat "104050-0.0"N best32. ;
informat "104050-1.0"N best32. ;
informat "104050-2.0"N best32. ;
informat "104050-3.0"N best32. ;
informat "104050-4.0"N best32. ;
informat "104060-0.0"N best32. ;
informat "104060-1.0"N best32. ;
informat "104060-2.0"N best32. ;
informat "104060-3.0"N best32. ;
informat "104060-4.0"N best32. ;
informat "104070-0.0"N best32. ;
informat "104070-1.0"N best32. ;
informat "104070-2.0"N best32. ;
informat "104070-3.0"N best32. ;
informat "104070-4.0"N best32. ;
informat "104080-0.0"N best32. ;
informat "104080-1.0"N best32. ;
informat "104080-2.0"N best32. ;
informat "104080-3.0"N best32. ;
informat "104080-4.0"N best32. ;
informat "104090-0.0"N best32. ;
informat "104090-1.0"N best32. ;
informat "104090-2.0"N best32. ;
informat "104090-3.0"N best32. ;
informat "104090-4.0"N best32. ;
informat "104100-0.0"N best32. ;
informat "104100-1.0"N best32. ;
informat "104100-2.0"N best32. ;
informat "104100-3.0"N best32. ;
informat "104100-4.0"N best32. ;
informat "104110-0.0"N best32. ;
informat "104110-1.0"N best32. ;
informat "104110-2.0"N best32. ;
informat "104110-3.0"N best32. ;
informat "104110-4.0"N best32. ;
informat "104120-0.0"N best32. ;
informat "104120-1.0"N best32. ;
informat "104120-2.0"N best32. ;
informat "104120-3.0"N best32. ;
informat "104120-4.0"N best32. ;
informat "104130-0.0"N best32. ;
informat "104130-1.0"N best32. ;
informat "104130-2.0"N best32. ;
informat "104130-3.0"N best32. ;
informat "104130-4.0"N best32. ;
informat "104140-0.0"N best32. ;
informat "104140-1.0"N best32. ;
informat "104140-2.0"N best32. ;
informat "104140-3.0"N best32. ;
informat "104140-4.0"N best32. ;
informat "104150-0.0"N best32. ;
informat "104150-1.0"N best32. ;
informat "104150-2.0"N best32. ;
informat "104150-3.0"N best32. ;
informat "104150-4.0"N best32. ;
informat "104160-0.0"N best32. ;
informat "104160-1.0"N best32. ;
informat "104160-2.0"N best32. ;
informat "104160-3.0"N best32. ;
informat "104160-4.0"N best32. ;
informat "104170-0.0"N best32. ;
informat "104170-1.0"N best32. ;
informat "104170-2.0"N best32. ;
informat "104170-3.0"N best32. ;
informat "104170-4.0"N best32. ;
informat "104180-0.0"N best32. ;
informat "104180-1.0"N best32. ;
informat "104180-2.0"N best32. ;
informat "104180-3.0"N best32. ;
informat "104180-4.0"N best32. ;
informat "104190-0.0"N best32. ;
informat "104190-1.0"N best32. ;
informat "104190-2.0"N best32. ;
informat "104190-3.0"N best32. ;
informat "104190-4.0"N best32. ;
informat "104200-0.0"N best32. ;
informat "104200-1.0"N best32. ;
informat "104200-2.0"N best32. ;
informat "104200-3.0"N best32. ;
informat "104200-4.0"N best32. ;
informat "104210-0.0"N best32. ;
informat "104210-1.0"N best32. ;
informat "104210-2.0"N best32. ;
informat "104210-3.0"N best32. ;
informat "104210-4.0"N best32. ;
informat "104220-0.0"N best32. ;
informat "104220-1.0"N best32. ;
informat "104220-2.0"N best32. ;
informat "104220-3.0"N best32. ;
informat "104220-4.0"N best32. ;
informat "104230-0.0"N best32. ;
informat "104230-1.0"N best32. ;
informat "104230-2.0"N best32. ;
informat "104230-3.0"N best32. ;
informat "104230-4.0"N best32. ;
informat "104240-0.0"N best32. ;
informat "104240-1.0"N best32. ;
informat "104240-2.0"N best32. ;
informat "104240-3.0"N best32. ;
informat "104240-4.0"N best32. ;
informat "104250-0.0"N best32. ;
informat "104250-1.0"N best32. ;
informat "104250-2.0"N best32. ;
informat "104250-3.0"N best32. ;
informat "104250-4.0"N best32. ;
informat "104260-0.0"N best32. ;
informat "104260-1.0"N best32. ;
informat "104260-2.0"N best32. ;
informat "104260-3.0"N best32. ;
informat "104260-4.0"N best32. ;
informat "104270-0.0"N best32. ;
informat "104270-1.0"N best32. ;
informat "104270-2.0"N best32. ;
informat "104270-3.0"N best32. ;
informat "104270-4.0"N best32. ;
informat "104280-0.0"N best32. ;
informat "104280-1.0"N best32. ;
informat "104280-2.0"N best32. ;
informat "104280-3.0"N best32. ;
informat "104280-4.0"N best32. ;
informat "104290-0.0"N best32. ;
informat "104290-1.0"N best32. ;
informat "104290-2.0"N best32. ;
informat "104290-3.0"N best32. ;
informat "104290-4.0"N best32. ;
informat "104300-0.0"N best32. ;
informat "104300-1.0"N best32. ;
informat "104300-2.0"N best32. ;
informat "104300-3.0"N best32. ;
informat "104300-4.0"N best32. ;
informat "104310-0.0"N best32. ;
informat "104310-1.0"N best32. ;
informat "104310-2.0"N best32. ;
informat "104310-3.0"N best32. ;
informat "104310-4.0"N best32. ;
informat "104320-0.0"N best32. ;
informat "104320-1.0"N best32. ;
informat "104320-2.0"N best32. ;
informat "104320-3.0"N best32. ;
informat "104320-4.0"N best32. ;
informat "104330-0.0"N best32. ;
informat "104330-1.0"N best32. ;
informat "104330-2.0"N best32. ;
informat "104330-3.0"N best32. ;
informat "104330-4.0"N best32. ;
informat "104340-0.0"N best32. ;
informat "104340-1.0"N best32. ;
informat "104340-2.0"N best32. ;
informat "104340-3.0"N best32. ;
informat "104340-4.0"N best32. ;
informat "104350-0.0"N best32. ;
informat "104350-1.0"N best32. ;
informat "104350-2.0"N best32. ;
informat "104350-3.0"N best32. ;
informat "104350-4.0"N best32. ;
informat "104360-0.0"N best32. ;
informat "104360-1.0"N best32. ;
informat "104360-2.0"N best32. ;
informat "104360-3.0"N best32. ;
informat "104360-4.0"N best32. ;
informat "104370-0.0"N best32. ;
informat "104370-1.0"N best32. ;
informat "104370-2.0"N best32. ;
informat "104370-3.0"N best32. ;
informat "104370-4.0"N best32. ;
informat "104380-0.0"N best32. ;
informat "104380-1.0"N best32. ;
informat "104380-2.0"N best32. ;
informat "104380-3.0"N best32. ;
informat "104380-4.0"N best32. ;
informat "104400-0.0"N best32. ;
informat "104400-1.0"N best32. ;
informat "104400-2.0"N best32. ;
informat "104400-3.0"N best32. ;
informat "104400-4.0"N best32. ;
informat "104410-0.0"N best32. ;
informat "104410-1.0"N best32. ;
informat "104410-2.0"N best32. ;
informat "104410-3.0"N best32. ;
informat "104410-4.0"N best32. ;
informat "104420-0.0"N best32. ;
informat "104420-1.0"N best32. ;
informat "104420-2.0"N best32. ;
informat "104420-3.0"N best32. ;
informat "104420-4.0"N best32. ;
informat "104430-0.0"N best32. ;
informat "104430-1.0"N best32. ;
informat "104430-2.0"N best32. ;
informat "104430-3.0"N best32. ;
informat "104430-4.0"N best32. ;
informat "104440-0.0"N best32. ;
informat "104440-1.0"N best32. ;
informat "104440-2.0"N best32. ;
informat "104440-3.0"N best32. ;
informat "104440-4.0"N best32. ;
informat "104450-0.0"N best32. ;
informat "104450-1.0"N best32. ;
informat "104450-2.0"N best32. ;
informat "104450-3.0"N best32. ;
informat "104450-4.0"N best32. ;
informat "104460-0.0"N best32. ;
informat "104460-1.0"N best32. ;
informat "104460-2.0"N best32. ;
informat "104460-3.0"N best32. ;
informat "104460-4.0"N best32. ;
informat "104470-0.0"N best32. ;
informat "104470-1.0"N best32. ;
informat "104470-2.0"N best32. ;
informat "104470-3.0"N best32. ;
informat "104470-4.0"N best32. ;
informat "104480-0.0"N best32. ;
informat "104480-1.0"N best32. ;
informat "104480-2.0"N best32. ;
informat "104480-3.0"N best32. ;
informat "104480-4.0"N best32. ;
informat "104490-0.0"N best32. ;
informat "104490-1.0"N best32. ;
informat "104490-2.0"N best32. ;
informat "104490-3.0"N best32. ;
informat "104490-4.0"N best32. ;
informat "104500-0.0"N best32. ;
informat "104500-1.0"N best32. ;
informat "104500-2.0"N best32. ;
informat "104500-3.0"N best32. ;
informat "104500-4.0"N best32. ;
informat "104510-0.0"N best32. ;
informat "104510-1.0"N best32. ;
informat "104510-2.0"N best32. ;
informat "104510-3.0"N best32. ;
informat "104510-4.0"N best32. ;
informat "104520-0.0"N best32. ;
informat "104520-1.0"N best32. ;
informat "104520-2.0"N best32. ;
informat "104520-3.0"N best32. ;
informat "104520-4.0"N best32. ;
informat "104530-0.0"N best32. ;
informat "104530-1.0"N best32. ;
informat "104530-2.0"N best32. ;
informat "104530-3.0"N best32. ;
informat "104530-4.0"N best32. ;
informat "104540-0.0"N best32. ;
informat "104540-1.0"N best32. ;
informat "104540-2.0"N best32. ;
informat "104540-3.0"N best32. ;
informat "104540-4.0"N best32. ;
informat "104550-0.0"N best32. ;
informat "104550-1.0"N best32. ;
informat "104550-2.0"N best32. ;
informat "104550-3.0"N best32. ;
informat "104550-4.0"N best32. ;
informat "104560-0.0"N best32. ;
informat "104560-1.0"N best32. ;
informat "104560-2.0"N best32. ;
informat "104560-3.0"N best32. ;
informat "104560-4.0"N best32. ;
informat "104570-0.0"N best32. ;
informat "104570-1.0"N best32. ;
informat "104570-2.0"N best32. ;
informat "104570-3.0"N best32. ;
informat "104570-4.0"N best32. ;
informat "104580-0.0"N best32. ;
informat "104580-1.0"N best32. ;
informat "104580-2.0"N best32. ;
informat "104580-3.0"N best32. ;
informat "104580-4.0"N best32. ;
informat "104590-0.0"N best32. ;
informat "104590-1.0"N best32. ;
informat "104590-2.0"N best32. ;
informat "104590-3.0"N best32. ;
informat "104590-4.0"N best32. ;
informat VAR788 best32. ;
informat "26030-0.0"N best32. ;
informat "26030-1.0"N best32. ;
informat "26030-2.0"N best32. ;
informat "26030-3.0"N best32. ;
informat "26030-4.0"N best32. ;
informat "26002-0.0"N best32. ;
informat "26002-1.0"N best32. ;
informat "26002-2.0"N best32. ;
informat "26002-3.0"N best32. ;
informat "26002-4.0"N best32. ;
informat "26004-0.0"N best32. ;
informat "26004-1.0"N best32. ;
informat "26004-2.0"N best32. ;
informat "26004-3.0"N best32. ;
informat "26004-4.0"N best32. ;
informat "26003-0.0"N best32. ;
informat "26003-1.0"N best32. ;
informat "26003-3.0"N best32. ;
informat "26003-4.0"N best32. ;
informat "26032-0.0"N best32. ;
informat "26032-1.0"N best32. ;
informat "26032-2.0"N best32. ;
informat "26032-3.0"N best32. ;
informat "26032-4.0"N best32. ;
informat "26052-0.0"N best32. ;
informat "26052-1.0"N best32. ;
informat "26052-2.0"N best32. ;
informat "26052-3.0"N best32. ;
informat "26052-4.0"N best32. ;
informat "26000-0.0"N best32. ;
informat "26000-1.0"N best32. ;
informat "26000-2.0"N best32. ;
informat "26000-3.0"N best32. ;
informat "26000-4.0"N best32. ;
informat "26001-0.0"N best32. ;
informat "26001-1.0"N best32. ;
informat "26001-2.0"N best32. ;
informat "26001-3.0"N best32. ;
informat "26001-4.0"N best32. ;
informat "26009-0.0"N best32. ;
informat "26009-1.0"N best32. ;
informat "26009-2.0"N best32. ;
informat "26009-3.0"N best32. ;
informat "26009-4.0"N best32. ;
informat "26015-0.0"N best32. ;
informat "26015-1.0"N best32. ;
informat "26015-2.0"N best32. ;
informat "26015-3.0"N best32. ;
informat "26015-4.0"N best32. ;
informat "26016-0.0"N best32. ;
informat "26016-1.0"N best32. ;
informat "26016-2.0"N best32. ;
informat "26016-3.0"N best32. ;
informat "26016-4.0"N best32. ;
informat VAR843 best32. ;
informat "31-0.0"N best32. ;
informat "22001-0.0"N best32. ;
informat "100010-0.0"N best32. ;
informat "100010-1.0"N best32. ;
informat "100010-2.0"N best32. ;
informat "100010-3.0"N best32. ;
informat "100010-4.0"N best32. ;
informat "26155-0.0"N best32. ;
informat "26155-1.0"N best32. ;
informat "26155-2.0"N best32. ;
informat "26155-3.0"N best32. ;
informat "26155-4.0"N best32. ;
format eid best12. ;
format "20077-0.0"N best12. ;
format "20078-0.0"N yymmdd10. ;
format "20078-1.0"N yymmdd10. ;
format "20078-2.0"N yymmdd10. ;
format "20078-3.0"N yymmdd10. ;
format "20078-4.0"N yymmdd10. ;
format "20079-0.0"N best12. ;
format "20079-1.0"N best12. ;
format "20079-2.0"N best12. ;
format "20079-3.0"N best12. ;
format "20079-4.0"N best12. ;
format "20080-0.0"N best12. ;
format "20080-1.0"N best12. ;
format "20080-2.0"N best12. ;
format "20080-3.0"N best12. ;
format "20080-4.0"N best12. ;
format "20081-0.0"N best12. ;
format "20081-1.0"N best12. ;
format "20081-2.0"N best12. ;
format "20081-3.0"N best12. ;
format "20081-4.0"N best12. ;
format "20082-0.0"N best12. ;
format "20082-1.0"N best12. ;
format "20082-2.0"N best12. ;
format "20082-3.0"N best12. ;
format "20082-4.0"N best12. ;
format "20083-0.0"N best12. ;
format "20083-1.0"N best12. ;
format "20083-2.0"N best12. ;
format "20083-3.0"N best12. ;
format "20083-4.0"N best12. ;
format "20088-0.0"N best12. ;
format "20088-0.1"N best12. ;
format "20088-0.2"N best12. ;
format "20088-0.3"N best12. ;
format "20088-0.4"N best12. ;
format "20088-0.5"N best12. ;
format "20088-0.6"N best12. ;
format "20088-0.7"N best12. ;
format "20088-0.8"N best12. ;
format "20088-0.9"N best12. ;
format "20088-0.10"N best12. ;
format "20088-0.11"N best12. ;
format "20088-0.12"N best12. ;
format "20088-0.13"N best12. ;
format "20088-0.14"N best12. ;
format "20088-0.15"N best12. ;
format "20088-0.16"N best12. ;
format "20088-1.0"N best12. ;
format "20088-1.1"N best12. ;
format "20088-1.2"N best12. ;
format "20088-1.3"N best12. ;
format "20088-1.4"N best12. ;
format "20088-1.5"N best12. ;
format "20088-1.6"N best12. ;
format "20088-1.7"N best12. ;
format "20088-1.8"N best12. ;
format "20088-1.9"N best12. ;
format "20088-1.10"N best12. ;
format "20088-1.11"N best12. ;
format "20088-1.12"N best12. ;
format "20088-1.13"N best12. ;
format "20088-1.14"N best12. ;
format "20088-1.15"N best12. ;
format "20088-1.16"N best12. ;
format "20088-2.0"N best12. ;
format "20088-2.1"N best12. ;
format "20088-2.2"N best12. ;
format "20088-2.3"N best12. ;
format "20088-2.4"N best12. ;
format "20088-2.5"N best12. ;
format "20088-2.6"N best12. ;
format "20088-2.7"N best12. ;
format "20088-2.8"N best12. ;
format "20088-2.9"N best12. ;
format "20088-2.10"N best12. ;
format "20088-2.11"N best12. ;
format "20088-2.12"N best12. ;
format "20088-2.13"N best12. ;
format "20088-2.14"N best12. ;
format "20088-2.15"N best12. ;
format "20088-2.16"N best12. ;
format "20088-3.0"N best12. ;
format "20088-3.1"N best12. ;
format "20088-3.2"N best12. ;
format "20088-3.3"N best12. ;
format "20088-3.4"N best12. ;
format "20088-3.5"N best12. ;
format "20088-3.6"N best12. ;
format "20088-3.7"N best12. ;
format "20088-3.8"N best12. ;
format "20088-3.9"N best12. ;
format "20088-3.10"N best12. ;
format "20088-3.11"N best12. ;
format "20088-3.12"N best12. ;
format "20088-3.13"N best12. ;
format "20088-3.14"N best12. ;
format "20088-3.15"N best12. ;
format "20088-3.16"N best12. ;
format "20088-4.0"N best12. ;
format "20088-4.1"N best12. ;
format "20088-4.2"N best12. ;
format "20088-4.3"N best12. ;
format "20088-4.4"N best12. ;
format "20088-4.5"N best12. ;
format "20088-4.6"N best12. ;
format "20088-4.7"N best12. ;
format "20088-4.8"N best12. ;
format "20088-4.9"N best12. ;
format "20088-4.10"N best12. ;
format "20088-4.11"N best12. ;
format "20088-4.12"N best12. ;
format "20088-4.13"N best12. ;
format "20088-4.14"N best12. ;
format "20088-4.15"N best12. ;
format "20088-4.16"N best12. ;
format "20091-0.0"N best12. ;
format "20091-0.1"N best12. ;
format "20091-0.2"N best12. ;
format "20091-0.3"N best12. ;
format "20091-0.4"N best12. ;
format "20091-1.0"N best12. ;
format "20091-1.1"N best12. ;
format "20091-1.2"N best12. ;
format "20091-1.3"N best12. ;
format "20091-1.4"N best12. ;
format "20091-2.0"N best12. ;
format "20091-2.1"N best12. ;
format "20091-2.2"N best12. ;
format "20091-2.3"N best12. ;
format "20091-2.4"N best12. ;
format "20091-3.0"N best12. ;
format "20091-3.1"N best12. ;
format "20091-3.2"N best12. ;
format "20091-3.3"N best12. ;
format "20091-3.4"N best12. ;
format "20091-4.0"N best12. ;
format "20091-4.1"N best12. ;
format "20091-4.2"N best12. ;
format "20091-4.3"N best12. ;
format "20091-4.4"N best12. ;
format "20092-0.0"N best12. ;
format "20092-0.1"N best12. ;
format "20092-0.2"N best12. ;
format "20092-0.3"N best12. ;
format "20092-0.4"N best12. ;
format "20092-1.0"N best12. ;
format "20092-1.1"N best12. ;
format "20092-1.2"N best12. ;
format "20092-1.3"N best12. ;
format "20092-1.4"N best12. ;
format "20092-2.0"N best12. ;
format "20092-2.1"N best12. ;
format "20092-2.2"N best12. ;
format "20092-2.3"N best12. ;
format "20092-2.4"N best12. ;
format "20092-3.0"N best12. ;
format "20092-3.1"N best12. ;
format "20092-3.2"N best12. ;
format "20092-3.3"N best12. ;
format "20092-3.4"N best12. ;
format "20092-4.0"N best12. ;
format "20092-4.1"N best12. ;
format "20092-4.2"N best12. ;
format "20092-4.3"N best12. ;
format "20092-4.4"N best12. ;
format "20093-0.0"N best12. ;
format "20093-0.1"N best12. ;
format "20093-0.2"N best12. ;
format "20093-0.3"N best12. ;
format "20093-1.0"N best12. ;
format "20093-1.1"N best12. ;
format "20093-1.2"N best12. ;
format "20093-1.3"N best12. ;
format "20093-2.0"N best12. ;
format "20093-2.1"N best12. ;
format "20093-2.2"N best12. ;
format "20093-2.3"N best12. ;
format "20093-3.0"N best12. ;
format "20093-3.1"N best12. ;
format "20093-3.2"N best12. ;
format "20093-3.3"N best12. ;
format "20093-4.0"N best12. ;
format "20093-4.1"N best12. ;
format "20093-4.2"N best12. ;
format "20093-4.3"N best12. ;
format "20094-0.0"N best12. ;
format "20094-0.1"N best12. ;
format "20094-0.2"N best12. ;
format "20094-0.3"N best12. ;
format "20094-0.4"N best12. ;
format "20094-1.0"N best12. ;
format "20094-1.1"N best12. ;
format "20094-1.2"N best12. ;
format "20094-1.3"N best12. ;
format "20094-1.4"N best12. ;
format "20094-2.0"N best12. ;
format "20094-2.1"N best12. ;
format "20094-2.2"N best12. ;
format "20094-2.3"N best12. ;
format "20094-2.4"N best12. ;
format "20094-3.0"N best12. ;
format "20094-3.1"N best12. ;
format "20094-3.2"N best12. ;
format "20094-3.3"N best12. ;
format "20094-3.4"N best12. ;
format "20094-4.0"N best12. ;
format "20094-4.1"N best12. ;
format "20094-4.2"N best12. ;
format "20094-4.3"N best12. ;
format "20094-4.4"N best12. ;
format "20095-0.0"N best12. ;
format "20095-0.1"N best12. ;
format "20095-0.2"N best12. ;
format "20095-1.0"N best12. ;
format "20095-1.1"N best12. ;
format "20095-1.2"N best12. ;
format "20095-2.0"N best12. ;
format "20095-2.1"N best12. ;
format "20095-2.2"N best12. ;
format "20095-3.0"N best12. ;
format "20095-3.1"N best12. ;
format "20095-3.2"N best12. ;
format "20095-4.0"N best12. ;
format "20095-4.1"N best12. ;
format "20095-4.2"N best12. ;
format "20096-0.0"N best12. ;
format "20096-0.1"N best12. ;
format "20096-1.0"N best12. ;
format "20096-1.1"N best12. ;
format "20096-2.0"N best12. ;
format "20096-2.1"N best12. ;
format "20096-3.0"N best12. ;
format "20096-3.1"N best12. ;
format "20096-4.0"N best12. ;
format "20096-4.1"N best12. ;
format "20097-0.0"N best12. ;
format "20097-0.1"N best12. ;
format "20097-1.0"N best12. ;
format "20097-1.1"N best12. ;
format "20097-2.0"N best12. ;
format "20097-2.1"N best12. ;
format "20097-3.0"N best12. ;
format "20097-3.1"N best12. ;
format "20097-4.0"N best12. ;
format "20097-4.1"N best12. ;
format "100170-0.0"N best12. ;
format "100170-1.0"N best12. ;
format "100170-2.0"N best12. ;
format "100170-3.0"N best12. ;
format "100170-4.0"N best12. ;
format "100180-0.0"N best12. ;
format "100180-1.0"N best12. ;
format "100180-2.0"N best12. ;
format "100180-3.0"N best12. ;
format "100180-4.0"N best12. ;
format "100190-0.0"N best12. ;
format "100190-1.0"N best12. ;
format "100190-2.0"N best12. ;
format "100190-3.0"N best12. ;
format "100190-4.0"N best12. ;
format "100200-0.0"N best12. ;
format "100200-1.0"N best12. ;
format "100200-2.0"N best12. ;
format "100200-3.0"N best12. ;
format "100200-4.0"N best12. ;
format "100210-0.0"N best12. ;
format "100210-1.0"N best12. ;
format "100210-2.0"N best12. ;
format "100210-3.0"N best12. ;
format "100210-4.0"N best12. ;
format "100220-0.0"N best12. ;
format "100220-1.0"N best12. ;
format "100220-2.0"N best12. ;
format "100220-3.0"N best12. ;
format "100220-4.0"N best12. ;
format "100580-0.0"N best12. ;
format "100580-1.0"N best12. ;
format "100580-2.0"N best12. ;
format "100580-3.0"N best12. ;
format "100580-4.0"N best12. ;
format "100590-0.0"N best12. ;
format "100590-1.0"N best12. ;
format "100590-2.0"N best12. ;
format "100590-3.0"N best12. ;
format "100590-4.0"N best12. ;
format "100630-0.0"N best12. ;
format "100630-1.0"N best12. ;
format "100630-2.0"N best12. ;
format "100630-3.0"N best12. ;
format "100630-4.0"N best12. ;
format "100670-0.0"N best12. ;
format "100670-1.0"N best12. ;
format "100670-2.0"N best12. ;
format "100670-3.0"N best12. ;
format "100670-4.0"N best12. ;
format "100710-0.0"N best12. ;
format "100710-1.0"N best12. ;
format "100710-2.0"N best12. ;
format "100710-3.0"N best12. ;
format "100710-4.0"N best12. ;
format "100720-0.0"N best12. ;
format "100720-1.0"N best12. ;
format "100720-2.0"N best12. ;
format "100720-3.0"N best12. ;
format "100720-4.0"N best12. ;
format "100730-0.0"N best12. ;
format "100730-1.0"N best12. ;
format "100730-2.0"N best12. ;
format "100730-3.0"N best12. ;
format "100730-4.0"N best12. ;
format "100740-0.0"N best12. ;
format "100740-1.0"N best12. ;
format "100740-2.0"N best12. ;
format "100740-3.0"N best12. ;
format "100740-4.0"N best12. ;
format "100760-0.0"N best12. ;
format "100760-1.0"N best12. ;
format "100760-2.0"N best12. ;
format "100760-3.0"N best12. ;
format "100760-4.0"N best12. ;
format "100770-0.0"N best12. ;
format "100770-1.0"N best12. ;
format "100770-2.0"N best12. ;
format "100770-3.0"N best12. ;
format "100770-4.0"N best12. ;
format "100800-0.0"N best12. ;
format "100800-1.0"N best12. ;
format "100800-2.0"N best12. ;
format "100800-3.0"N best12. ;
format "100800-4.0"N best12. ;
format "100810-0.0"N best12. ;
format "100810-1.0"N best12. ;
format "100810-2.0"N best12. ;
format "100810-3.0"N best12. ;
format "100810-4.0"N best12. ;
format "100820-0.0"N best12. ;
format "100820-1.0"N best12. ;
format "100820-2.0"N best12. ;
format "100820-3.0"N best12. ;
format "100820-4.0"N best12. ;
format "100840-0.0"N best12. ;
format "100840-1.0"N best12. ;
format "100840-2.0"N best12. ;
format "100840-3.0"N best12. ;
format "100840-4.0"N best12. ;
format "100850-0.0"N best12. ;
format "100850-1.0"N best12. ;
format "100850-2.0"N best12. ;
format "100850-3.0"N best12. ;
format "100850-4.0"N best12. ;
format "100940-0.0"N best12. ;
format "100940-1.0"N best12. ;
format "100940-2.0"N best12. ;
format "100940-3.0"N best12. ;
format "100940-4.0"N best12. ;
format "100950-0.0"N best12. ;
format "100950-1.0"N best12. ;
format "100950-2.0"N best12. ;
format "100950-3.0"N best12. ;
format "100950-4.0"N best12. ;
format "101020-0.0"N best12. ;
format "101020-1.0"N best12. ;
format "101020-2.0"N best12. ;
format "101020-3.0"N best12. ;
format "101020-4.0"N best12. ;
format "101090-0.0"N best12. ;
format "101090-1.0"N best12. ;
format "101090-2.0"N best12. ;
format "101090-3.0"N best12. ;
format "101090-4.0"N best12. ;
format "101160-0.0"N best12. ;
format "101160-1.0"N best12. ;
format "101160-2.0"N best12. ;
format "101160-3.0"N best12. ;
format "101160-4.0"N best12. ;
format "102410-0.0"N best12. ;
format "102410-1.0"N best12. ;
format "102410-2.0"N best12. ;
format "102410-3.0"N best12. ;
format "102410-4.0"N best12. ;
format "102420-0.0"N best12. ;
format "102420-1.0"N best12. ;
format "102420-2.0"N best12. ;
format "102420-3.0"N best12. ;
format "102420-4.0"N best12. ;
format "102430-0.0"N best12. ;
format "102430-1.0"N best12. ;
format "102430-2.0"N best12. ;
format "102430-3.0"N best12. ;
format "102430-4.0"N best12. ;
format "102440-0.0"N best12. ;
format "102440-1.0"N best12. ;
format "102440-2.0"N best12. ;
format "102440-3.0"N best12. ;
format "102440-4.0"N best12. ;
format "102450-0.0"N best12. ;
format "102450-1.0"N best12. ;
format "102450-2.0"N best12. ;
format "102450-3.0"N best12. ;
format "102450-4.0"N best12. ;
format "102700-0.0"N best12. ;
format "102700-1.0"N best12. ;
format "102700-2.0"N best12. ;
format "102700-3.0"N best12. ;
format "102700-4.0"N best12. ;
format "102720-0.0"N best12. ;
format "102720-1.0"N best12. ;
format "102720-2.0"N best12. ;
format "102720-3.0"N best12. ;
format "102720-4.0"N best12. ;
format "102740-0.0"N best12. ;
format "102740-1.0"N best12. ;
format "102740-2.0"N best12. ;
format "102740-3.0"N best12. ;
format "102740-4.0"N best12. ;
format "102780-0.0"N best12. ;
format "102780-1.0"N best12. ;
format "102780-2.0"N best12. ;
format "102780-3.0"N best12. ;
format "102780-4.0"N best12. ;
format "103000-0.0"N best12. ;
format "103000-1.0"N best12. ;
format "103000-2.0"N best12. ;
format "103000-3.0"N best12. ;
format "103000-4.0"N best12. ;
format "103010-0.0"N best12. ;
format "103010-1.0"N best12. ;
format "103010-2.0"N best12. ;
format "103010-3.0"N best12. ;
format "103010-4.0"N best12. ;
format "103020-0.0"N best12. ;
format "103020-1.0"N best12. ;
format "103020-2.0"N best12. ;
format "103020-3.0"N best12. ;
format "103020-4.0"N best12. ;
format "103030-0.0"N best12. ;
format "103030-1.0"N best12. ;
format "103030-2.0"N best12. ;
format "103030-3.0"N best12. ;
format "103030-4.0"N best12. ;
format "103040-0.0"N best12. ;
format "103040-1.0"N best12. ;
format "103040-2.0"N best12. ;
format "103040-3.0"N best12. ;
format "103040-4.0"N best12. ;
format "103070-0.0"N best12. ;
format "103070-1.0"N best12. ;
format "103070-2.0"N best12. ;
format "103070-3.0"N best12. ;
format "103070-4.0"N best12. ;
format "103080-0.0"N best12. ;
format "103080-1.0"N best12. ;
format "103080-2.0"N best12. ;
format "103080-3.0"N best12. ;
format "103080-4.0"N best12. ;
format "103090-0.0"N best12. ;
format "103090-1.0"N best12. ;
format "103090-2.0"N best12. ;
format "103090-3.0"N best12. ;
format "103090-4.0"N best12. ;
format "103250-0.0"N best12. ;
format "103250-1.0"N best12. ;
format "103250-2.0"N best12. ;
format "103250-3.0"N best12. ;
format "103250-4.0"N best12. ;
format "103260-0.0"N best12. ;
format "103260-1.0"N best12. ;
format "103260-2.0"N best12. ;
format "103260-3.0"N best12. ;
format "103260-4.0"N best12. ;
format "103270-0.0"N best12. ;
format "103270-1.0"N best12. ;
format "103270-2.0"N best12. ;
format "103270-3.0"N best12. ;
format "103270-4.0"N best12. ;
format "103290-0.0"N best12. ;
format "103290-1.0"N best12. ;
format "103290-2.0"N best12. ;
format "103290-3.0"N best12. ;
format "103290-4.0"N best12. ;
format "103310-0.0"N best12. ;
format "103310-1.0"N best12. ;
format "103310-2.0"N best12. ;
format "103310-3.0"N best12. ;
format "103310-4.0"N best12. ;
format "103990-0.0"N best12. ;
format "103990-1.0"N best12. ;
format "103990-2.0"N best12. ;
format "103990-3.0"N best12. ;
format "103990-4.0"N best12. ;
format "104000-0.0"N best12. ;
format "104000-1.0"N best12. ;
format "104000-2.0"N best12. ;
format "104000-3.0"N best12. ;
format "104000-4.0"N best12. ;
format "104010-0.0"N best12. ;
format "104010-1.0"N best12. ;
format "104010-2.0"N best12. ;
format "104010-3.0"N best12. ;
format "104010-4.0"N best12. ;
format "104020-0.0"N best12. ;
format "104020-1.0"N best12. ;
format "104020-2.0"N best12. ;
format "104020-3.0"N best12. ;
format "104020-4.0"N best12. ;
format "104030-0.0"N best12. ;
format "104030-1.0"N best12. ;
format "104030-2.0"N best12. ;
format "104030-3.0"N best12. ;
format "104030-4.0"N best12. ;
format "104040-0.0"N best12. ;
format "104040-1.0"N best12. ;
format "104040-2.0"N best12. ;
format "104040-3.0"N best12. ;
format "104040-4.0"N best12. ;
format "104050-0.0"N best12. ;
format "104050-1.0"N best12. ;
format "104050-2.0"N best12. ;
format "104050-3.0"N best12. ;
format "104050-4.0"N best12. ;
format "104060-0.0"N best12. ;
format "104060-1.0"N best12. ;
format "104060-2.0"N best12. ;
format "104060-3.0"N best12. ;
format "104060-4.0"N best12. ;
format "104070-0.0"N best12. ;
format "104070-1.0"N best12. ;
format "104070-2.0"N best12. ;
format "104070-3.0"N best12. ;
format "104070-4.0"N best12. ;
format "104080-0.0"N best12. ;
format "104080-1.0"N best12. ;
format "104080-2.0"N best12. ;
format "104080-3.0"N best12. ;
format "104080-4.0"N best12. ;
format "104090-0.0"N best12. ;
format "104090-1.0"N best12. ;
format "104090-2.0"N best12. ;
format "104090-3.0"N best12. ;
format "104090-4.0"N best12. ;
format "104100-0.0"N best12. ;
format "104100-1.0"N best12. ;
format "104100-2.0"N best12. ;
format "104100-3.0"N best12. ;
format "104100-4.0"N best12. ;
format "104110-0.0"N best12. ;
format "104110-1.0"N best12. ;
format "104110-2.0"N best12. ;
format "104110-3.0"N best12. ;
format "104110-4.0"N best12. ;
format "104120-0.0"N best12. ;
format "104120-1.0"N best12. ;
format "104120-2.0"N best12. ;
format "104120-3.0"N best12. ;
format "104120-4.0"N best12. ;
format "104130-0.0"N best12. ;
format "104130-1.0"N best12. ;
format "104130-2.0"N best12. ;
format "104130-3.0"N best12. ;
format "104130-4.0"N best12. ;
format "104140-0.0"N best12. ;
format "104140-1.0"N best12. ;
format "104140-2.0"N best12. ;
format "104140-3.0"N best12. ;
format "104140-4.0"N best12. ;
format "104150-0.0"N best12. ;
format "104150-1.0"N best12. ;
format "104150-2.0"N best12. ;
format "104150-3.0"N best12. ;
format "104150-4.0"N best12. ;
format "104160-0.0"N best12. ;
format "104160-1.0"N best12. ;
format "104160-2.0"N best12. ;
format "104160-3.0"N best12. ;
format "104160-4.0"N best12. ;
format "104170-0.0"N best12. ;
format "104170-1.0"N best12. ;
format "104170-2.0"N best12. ;
format "104170-3.0"N best12. ;
format "104170-4.0"N best12. ;
format "104180-0.0"N best12. ;
format "104180-1.0"N best12. ;
format "104180-2.0"N best12. ;
format "104180-3.0"N best12. ;
format "104180-4.0"N best12. ;
format "104190-0.0"N best12. ;
format "104190-1.0"N best12. ;
format "104190-2.0"N best12. ;
format "104190-3.0"N best12. ;
format "104190-4.0"N best12. ;
format "104200-0.0"N best12. ;
format "104200-1.0"N best12. ;
format "104200-2.0"N best12. ;
format "104200-3.0"N best12. ;
format "104200-4.0"N best12. ;
format "104210-0.0"N best12. ;
format "104210-1.0"N best12. ;
format "104210-2.0"N best12. ;
format "104210-3.0"N best12. ;
format "104210-4.0"N best12. ;
format "104220-0.0"N best12. ;
format "104220-1.0"N best12. ;
format "104220-2.0"N best12. ;
format "104220-3.0"N best12. ;
format "104220-4.0"N best12. ;
format "104230-0.0"N best12. ;
format "104230-1.0"N best12. ;
format "104230-2.0"N best12. ;
format "104230-3.0"N best12. ;
format "104230-4.0"N best12. ;
format "104240-0.0"N best12. ;
format "104240-1.0"N best12. ;
format "104240-2.0"N best12. ;
format "104240-3.0"N best12. ;
format "104240-4.0"N best12. ;
format "104250-0.0"N best12. ;
format "104250-1.0"N best12. ;
format "104250-2.0"N best12. ;
format "104250-3.0"N best12. ;
format "104250-4.0"N best12. ;
format "104260-0.0"N best12. ;
format "104260-1.0"N best12. ;
format "104260-2.0"N best12. ;
format "104260-3.0"N best12. ;
format "104260-4.0"N best12. ;
format "104270-0.0"N best12. ;
format "104270-1.0"N best12. ;
format "104270-2.0"N best12. ;
format "104270-3.0"N best12. ;
format "104270-4.0"N best12. ;
format "104280-0.0"N best12. ;
format "104280-1.0"N best12. ;
format "104280-2.0"N best12. ;
format "104280-3.0"N best12. ;
format "104280-4.0"N best12. ;
format "104290-0.0"N best12. ;
format "104290-1.0"N best12. ;
format "104290-2.0"N best12. ;
format "104290-3.0"N best12. ;
format "104290-4.0"N best12. ;
format "104300-0.0"N best12. ;
format "104300-1.0"N best12. ;
format "104300-2.0"N best12. ;
format "104300-3.0"N best12. ;
format "104300-4.0"N best12. ;
format "104310-0.0"N best12. ;
format "104310-1.0"N best12. ;
format "104310-2.0"N best12. ;
format "104310-3.0"N best12. ;
format "104310-4.0"N best12. ;
format "104320-0.0"N best12. ;
format "104320-1.0"N best12. ;
format "104320-2.0"N best12. ;
format "104320-3.0"N best12. ;
format "104320-4.0"N best12. ;
format "104330-0.0"N best12. ;
format "104330-1.0"N best12. ;
format "104330-2.0"N best12. ;
format "104330-3.0"N best12. ;
format "104330-4.0"N best12. ;
format "104340-0.0"N best12. ;
format "104340-1.0"N best12. ;
format "104340-2.0"N best12. ;
format "104340-3.0"N best12. ;
format "104340-4.0"N best12. ;
format "104350-0.0"N best12. ;
format "104350-1.0"N best12. ;
format "104350-2.0"N best12. ;
format "104350-3.0"N best12. ;
format "104350-4.0"N best12. ;
format "104360-0.0"N best12. ;
format "104360-1.0"N best12. ;
format "104360-2.0"N best12. ;
format "104360-3.0"N best12. ;
format "104360-4.0"N best12. ;
format "104370-0.0"N best12. ;
format "104370-1.0"N best12. ;
format "104370-2.0"N best12. ;
format "104370-3.0"N best12. ;
format "104370-4.0"N best12. ;
format "104380-0.0"N best12. ;
format "104380-1.0"N best12. ;
format "104380-2.0"N best12. ;
format "104380-3.0"N best12. ;
format "104380-4.0"N best12. ;
format "104400-0.0"N best12. ;
format "104400-1.0"N best12. ;
format "104400-2.0"N best12. ;
format "104400-3.0"N best12. ;
format "104400-4.0"N best12. ;
format "104410-0.0"N best12. ;
format "104410-1.0"N best12. ;
format "104410-2.0"N best12. ;
format "104410-3.0"N best12. ;
format "104410-4.0"N best12. ;
format "104420-0.0"N best12. ;
format "104420-1.0"N best12. ;
format "104420-2.0"N best12. ;
format "104420-3.0"N best12. ;
format "104420-4.0"N best12. ;
format "104430-0.0"N best12. ;
format "104430-1.0"N best12. ;
format "104430-2.0"N best12. ;
format "104430-3.0"N best12. ;
format "104430-4.0"N best12. ;
format "104440-0.0"N best12. ;
format "104440-1.0"N best12. ;
format "104440-2.0"N best12. ;
format "104440-3.0"N best12. ;
format "104440-4.0"N best12. ;
format "104450-0.0"N best12. ;
format "104450-1.0"N best12. ;
format "104450-2.0"N best12. ;
format "104450-3.0"N best12. ;
format "104450-4.0"N best12. ;
format "104460-0.0"N best12. ;
format "104460-1.0"N best12. ;
format "104460-2.0"N best12. ;
format "104460-3.0"N best12. ;
format "104460-4.0"N best12. ;
format "104470-0.0"N best12. ;
format "104470-1.0"N best12. ;
format "104470-2.0"N best12. ;
format "104470-3.0"N best12. ;
format "104470-4.0"N best12. ;
format "104480-0.0"N best12. ;
format "104480-1.0"N best12. ;
format "104480-2.0"N best12. ;
format "104480-3.0"N best12. ;
format "104480-4.0"N best12. ;
format "104490-0.0"N best12. ;
format "104490-1.0"N best12. ;
format "104490-2.0"N best12. ;
format "104490-3.0"N best12. ;
format "104490-4.0"N best12. ;
format "104500-0.0"N best12. ;
format "104500-1.0"N best12. ;
format "104500-2.0"N best12. ;
format "104500-3.0"N best12. ;
format "104500-4.0"N best12. ;
format "104510-0.0"N best12. ;
format "104510-1.0"N best12. ;
format "104510-2.0"N best12. ;
format "104510-3.0"N best12. ;
format "104510-4.0"N best12. ;
format "104520-0.0"N best12. ;
format "104520-1.0"N best12. ;
format "104520-2.0"N best12. ;
format "104520-3.0"N best12. ;
format "104520-4.0"N best12. ;
format "104530-0.0"N best12. ;
format "104530-1.0"N best12. ;
format "104530-2.0"N best12. ;
format "104530-3.0"N best12. ;
format "104530-4.0"N best12. ;
format "104540-0.0"N best12. ;
format "104540-1.0"N best12. ;
format "104540-2.0"N best12. ;
format "104540-3.0"N best12. ;
format "104540-4.0"N best12. ;
format "104550-0.0"N best12. ;
format "104550-1.0"N best12. ;
format "104550-2.0"N best12. ;
format "104550-3.0"N best12. ;
format "104550-4.0"N best12. ;
format "104560-0.0"N best12. ;
format "104560-1.0"N best12. ;
format "104560-2.0"N best12. ;
format "104560-3.0"N best12. ;
format "104560-4.0"N best12. ;
format "104570-0.0"N best12. ;
format "104570-1.0"N best12. ;
format "104570-2.0"N best12. ;
format "104570-3.0"N best12. ;
format "104570-4.0"N best12. ;
format "104580-0.0"N best12. ;
format "104580-1.0"N best12. ;
format "104580-2.0"N best12. ;
format "104580-3.0"N best12. ;
format "104580-4.0"N best12. ;
format "104590-0.0"N best12. ;
format "104590-1.0"N best12. ;
format "104590-2.0"N best12. ;
format "104590-3.0"N best12. ;
format "104590-4.0"N best12. ;
format VAR788 best12. ;
format "26030-0.0"N best12. ;
format "26030-1.0"N best12. ;
format "26030-2.0"N best12. ;
format "26030-3.0"N best12. ;
format "26030-4.0"N best12. ;
format "26002-0.0"N best12. ;
format "26002-1.0"N best12. ;
format "26002-2.0"N best12. ;
format "26002-3.0"N best12. ;
format "26002-4.0"N best12. ;
format "26004-0.0"N best12. ;
format "26004-1.0"N best12. ;
format "26004-2.0"N best12. ;
format "26004-3.0"N best12. ;
format "26004-4.0"N best12. ;
format "26003-0.0"N best12. ;
format "26003-1.0"N best12. ;
format "26003-3.0"N best12. ;
format "26003-4.0"N best12. ;
format "26032-0.0"N best12. ;
format "26032-1.0"N best12. ;
format "26032-2.0"N best12. ;
format "26032-3.0"N best12. ;
format "26032-4.0"N best12. ;
format "26052-0.0"N best12. ;
format "26052-1.0"N best12. ;
format "26052-2.0"N best12. ;
format "26052-3.0"N best12. ;
format "26052-4.0"N best12. ;
format "26000-0.0"N best12. ;
format "26000-1.0"N best12. ;
format "26000-2.0"N best12. ;
format "26000-3.0"N best12. ;
format "26000-4.0"N best12. ;
format "26001-0.0"N best12. ;
format "26001-1.0"N best12. ;
format "26001-2.0"N best12. ;
format "26001-3.0"N best12. ;
format "26001-4.0"N best12. ;
format "26009-0.0"N best12. ;
format "26009-1.0"N best12. ;
format "26009-2.0"N best12. ;
format "26009-3.0"N best12. ;
format "26009-4.0"N best12. ;
format "26015-0.0"N best12. ;
format "26015-1.0"N best12. ;
format "26015-2.0"N best12. ;
format "26015-3.0"N best12. ;
format "26015-4.0"N best12. ;
format "26016-0.0"N best12. ;
format "26016-1.0"N best12. ;
format "26016-2.0"N best12. ;
format "26016-3.0"N best12. ;
format "26016-4.0"N best12. ;
format VAR843 best12. ;
format "31-0.0"N best12. ;
format "22001-0.0"N best12. ;
format "100010-0.0"N best12. ;
format "100010-1.0"N best12. ;
format "100010-2.0"N best12. ;
format "100010-3.0"N best12. ;
format "100010-4.0"N best12. ;
format "26155-0.0"N best12. ;
format "26155-1.0"N best12. ;
format "26155-2.0"N best12. ;
format "26155-3.0"N best12. ;
format "26155-4.0"N best12. ;
input
 eid
"20077-0.0"N
"20078-0.0"N
"20078-1.0"N
"20078-2.0"N
"20078-3.0"N
"20078-4.0"N
"20079-0.0"N
"20079-1.0"N
"20079-2.0"N
"20079-3.0"N
"20079-4.0"N
"20080-0.0"N
"20080-1.0"N
"20080-2.0"N
"20080-3.0"N
"20080-4.0"N
"20081-0.0"N
"20081-1.0"N
"20081-2.0"N
"20081-3.0"N
"20081-4.0"N
"20082-0.0"N
"20082-1.0"N
"20082-2.0"N
"20082-3.0"N
"20082-4.0"N
"20083-0.0"N
"20083-1.0"N
"20083-2.0"N
"20083-3.0"N
"20083-4.0"N
"20088-0.0"N
"20088-0.1"N
"20088-0.2"N
"20088-0.3"N
"20088-0.4"N
"20088-0.5"N 
"20088-0.6"N 
"20088-0.7"N 
"20088-0.8"N 
"20088-0.9"N 
"20088-0.10"N 
"20088-0.11"N 
"20088-0.12"N 
"20088-0.13"N 
"20088-0.14"N 
"20088-0.15"N 
"20088-0.16"N 
"20088-1.0"N
"20088-1.1"N
"20088-1.2"N
"20088-1.3"N
"20088-1.4"N
"20088-1.5"N
"20088-1.6"N 
"20088-1.7"N 
"20088-1.8"N 
"20088-1.9"N 
"20088-1.10"N 
"20088-1.11"N 
"20088-1.12"N 
"20088-1.13"N 
"20088-1.14"N 
"20088-1.15"N 
"20088-1.16"N 
"20088-2.0"N
"20088-2.1"N
"20088-2.2"N
"20088-2.3"N
"20088-2.4"N
"20088-2.5"N 
"20088-2.6"N 
"20088-2.7"N 
"20088-2.8"N 
"20088-2.9"N 
"20088-2.10"N 
"20088-2.11"N 
"20088-2.12"N 
"20088-2.13"N 
"20088-2.14"N 
"20088-2.15"N 
"20088-2.16"N 
"20088-3.0"N
"20088-3.1"N
"20088-3.2"N
"20088-3.3"N
"20088-3.4"N
"20088-3.5"N 
"20088-3.6"N 
"20088-3.7"N 
"20088-3.8"N 
"20088-3.9"N 
"20088-3.10"N 
"20088-3.11"N 
"20088-3.12"N 
"20088-3.13"N 
"20088-3.14"N 
"20088-3.15"N 
"20088-3.16"N 
"20088-4.0"N
"20088-4.1"N
"20088-4.2"N
"20088-4.3"N
"20088-4.4"N
"20088-4.5"N 
"20088-4.6"N 
"20088-4.7"N 
"20088-4.8"N 
"20088-4.9"N 
"20088-4.10"N 
"20088-4.11"N 
"20088-4.12"N 
"20088-4.13"N 
"20088-4.14"N 
"20088-4.15"N 
"20088-4.16"N 
"20091-0.0"N
"20091-0.1"N
"20091-0.2"N
"20091-0.3"N 
"20091-0.4"N 
"20091-1.0"N
"20091-1.1"N
"20091-1.2"N
"20091-1.3"N 
"20091-1.4"N 
"20091-2.0"N
"20091-2.1"N
"20091-2.2"N
"20091-2.3"N 
"20091-2.4"N 
"20091-3.0"N
"20091-3.1"N
"20091-3.2"N
"20091-3.3"N 
"20091-3.4"N 
"20091-4.0"N
"20091-4.1"N
"20091-4.2"N
"20091-4.3"N 
"20091-4.4"N 
"20092-0.0"N
"20092-0.1"N
"20092-0.2"N
"20092-0.3"N 
"20092-0.4"N 
"20092-1.0"N
"20092-1.1"N
"20092-1.2"N 
"20092-1.3"N 
"20092-1.4"N 
"20092-2.0"N
"20092-2.1"N 
"20092-2.2"N 
"20092-2.3"N 
"20092-2.4"N 
"20092-3.0"N
"20092-3.1"N 
"20092-3.2"N 
"20092-3.3"N 
"20092-3.4"N 
"20092-4.0"N
"20092-4.1"N
"20092-4.2"N 
"20092-4.3"N 
"20092-4.4"N 
"20093-0.0"N
"20093-0.1"N 
"20093-0.2"N 
"20093-0.3"N 
"20093-1.0"N
"20093-1.1"N
"20093-1.2"N 
"20093-1.3"N 
"20093-2.0"N
"20093-2.1"N 
"20093-2.2"N 
"20093-2.3"N 
"20093-3.0"N
"20093-3.1"N
"20093-3.2"N 
"20093-3.3"N 
"20093-4.0"N
"20093-4.1"N 
"20093-4.2"N 
"20093-4.3"N 
"20094-0.0"N
"20094-0.1"N
"20094-0.2"N 
"20094-0.3"N 
"20094-0.4"N 
"20094-1.0"N
"20094-1.1"N
"20094-1.2"N 
"20094-1.3"N 
"20094-1.4"N 
"20094-2.0"N
"20094-2.1"N
"20094-2.2"N
"20094-2.3"N 
"20094-2.4"N 
"20094-3.0"N
"20094-3.1"N
"20094-3.2"N 
"20094-3.3"N 
"20094-3.4"N 
"20094-4.0"N
"20094-4.1"N
"20094-4.2"N 
"20094-4.3"N 
"20094-4.4"N 
"20095-0.0"N
"20095-0.1"N 
"20095-0.2"N 
"20095-1.0"N
"20095-1.1"N 
"20095-1.2"N 
"20095-2.0"N
"20095-2.1"N 
"20095-2.2"N 
"20095-3.0"N
"20095-3.1"N 
"20095-3.2"N 
"20095-4.0"N
"20095-4.1"N 
"20095-4.2"N 
"20096-0.0"N
"20096-0.1"N 
"20096-1.0"N
"20096-1.1"N
"20096-2.0"N
"20096-2.1"N 
"20096-3.0"N
"20096-3.1"N 
"20096-4.0"N
"20096-4.1"N 
"20097-0.0"N
"20097-0.1"N 
"20097-1.0"N
"20097-1.1"N 
"20097-2.0"N
"20097-2.1"N 
"20097-3.0"N
"20097-3.1"N 
"20097-4.0"N
"20097-4.1"N 
"100170-0.0"N
"100170-1.0"N
"100170-2.0"N
"100170-3.0"N
"100170-4.0"N
"100180-0.0"N
"100180-1.0"N
"100180-2.0"N
"100180-3.0"N
"100180-4.0"N
"100190-0.0"N
"100190-1.0"N
"100190-2.0"N
"100190-3.0"N
"100190-4.0"N
"100200-0.0"N
"100200-1.0"N
"100200-2.0"N
"100200-3.0"N
"100200-4.0"N
"100210-0.0"N
"100210-1.0"N
"100210-2.0"N
"100210-3.0"N
"100210-4.0"N
"100220-0.0"N
"100220-1.0"N
"100220-2.0"N
"100220-3.0"N
"100220-4.0"N
"100580-0.0"N
"100580-1.0"N
"100580-2.0"N
"100580-3.0"N
"100580-4.0"N
"100590-0.0"N
"100590-1.0"N
"100590-2.0"N
"100590-3.0"N
"100590-4.0"N
"100630-0.0"N
"100630-1.0"N
"100630-2.0"N
"100630-3.0"N
"100630-4.0"N
"100670-0.0"N
"100670-1.0"N
"100670-2.0"N
"100670-3.0"N
"100670-4.0"N
"100710-0.0"N
"100710-1.0"N
"100710-2.0"N
"100710-3.0"N
"100710-4.0"N
"100720-0.0"N
"100720-1.0"N
"100720-2.0"N
"100720-3.0"N
"100720-4.0"N
"100730-0.0"N
"100730-1.0"N
"100730-2.0"N
"100730-3.0"N
"100730-4.0"N
"100740-0.0"N
"100740-1.0"N
"100740-2.0"N
"100740-3.0"N
"100740-4.0"N
"100760-0.0"N
"100760-1.0"N
"100760-2.0"N
"100760-3.0"N
"100760-4.0"N
"100770-0.0"N
"100770-1.0"N
"100770-2.0"N
"100770-3.0"N
"100770-4.0"N
"100800-0.0"N
"100800-1.0"N
"100800-2.0"N
"100800-3.0"N
"100800-4.0"N
"100810-0.0"N
"100810-1.0"N
"100810-2.0"N
"100810-3.0"N
"100810-4.0"N
"100820-0.0"N
"100820-1.0"N
"100820-2.0"N
"100820-3.0"N
"100820-4.0"N
"100840-0.0"N
"100840-1.0"N
"100840-2.0"N
"100840-3.0"N
"100840-4.0"N
"100850-0.0"N
"100850-1.0"N
"100850-2.0"N
"100850-3.0"N
"100850-4.0"N
"100940-0.0"N
"100940-1.0"N
"100940-2.0"N
"100940-3.0"N
"100940-4.0"N
"100950-0.0"N
"100950-1.0"N
"100950-2.0"N
"100950-3.0"N
"100950-4.0"N
"101020-0.0"N
"101020-1.0"N
"101020-2.0"N
"101020-3.0"N
"101020-4.0"N
"101090-0.0"N
"101090-1.0"N
"101090-2.0"N
"101090-3.0"N
"101090-4.0"N
"101160-0.0"N
"101160-1.0"N
"101160-2.0"N
"101160-3.0"N
"101160-4.0"N
"102410-0.0"N
"102410-1.0"N
"102410-2.0"N
"102410-3.0"N
"102410-4.0"N
"102420-0.0"N
"102420-1.0"N
"102420-2.0"N
"102420-3.0"N
"102420-4.0"N
"102430-0.0"N
"102430-1.0"N
"102430-2.0"N
"102430-3.0"N
"102430-4.0"N
"102440-0.0"N
"102440-1.0"N
"102440-2.0"N
"102440-3.0"N
"102440-4.0"N
"102450-0.0"N
"102450-1.0"N
"102450-2.0"N
"102450-3.0"N
"102450-4.0"N
"102700-0.0"N
"102700-1.0"N
"102700-2.0"N
"102700-3.0"N
"102700-4.0"N
"102720-0.0"N
"102720-1.0"N
"102720-2.0"N
"102720-3.0"N
"102720-4.0"N
"102740-0.0"N
"102740-1.0"N
"102740-2.0"N
"102740-3.0"N
"102740-4.0"N
"102780-0.0"N 
"102780-1.0"N 
"102780-2.0"N
"102780-3.0"N
"102780-4.0"N
"103000-0.0"N
"103000-1.0"N
"103000-2.0"N
"103000-3.0"N
"103000-4.0"N
"103010-0.0"N
"103010-1.0"N
"103010-2.0"N
"103010-3.0"N
"103010-4.0"N
"103020-0.0"N
"103020-1.0"N
"103020-2.0"N
"103020-3.0"N
"103020-4.0"N
"103030-0.0"N
"103030-1.0"N
"103030-2.0"N
"103030-3.0"N
"103030-4.0"N
"103040-0.0"N
"103040-1.0"N
"103040-2.0"N
"103040-3.0"N
"103040-4.0"N
"103070-0.0"N
"103070-1.0"N
"103070-2.0"N
"103070-3.0"N
"103070-4.0"N
"103080-0.0"N
"103080-1.0"N
"103080-2.0"N
"103080-3.0"N
"103080-4.0"N
"103090-0.0"N
"103090-1.0"N
"103090-2.0"N
"103090-3.0"N
"103090-4.0"N
"103250-0.0"N
"103250-1.0"N
"103250-2.0"N
"103250-3.0"N
"103250-4.0"N
"103260-0.0"N
"103260-1.0"N
"103260-2.0"N 
"103260-3.0"N
"103260-4.0"N
"103270-0.0"N 
"103270-1.0"N
"103270-2.0"N
"103270-3.0"N
"103270-4.0"N
"103290-0.0"N
"103290-1.0"N
"103290-2.0"N
"103290-3.0"N 
"103290-4.0"N
"103310-0.0"N
"103310-1.0"N
"103310-2.0"N
"103310-3.0"N
"103310-4.0"N
"103990-0.0"N
"103990-1.0"N
"103990-2.0"N
"103990-3.0"N
"103990-4.0"N
"104000-0.0"N
"104000-1.0"N
"104000-2.0"N
"104000-3.0"N
"104000-4.0"N
"104010-0.0"N
"104010-1.0"N
"104010-2.0"N
"104010-3.0"N
"104010-4.0"N
"104020-0.0"N
"104020-1.0"N
"104020-2.0"N
"104020-3.0"N
"104020-4.0"N
"104030-0.0"N
"104030-1.0"N
"104030-2.0"N
"104030-3.0"N
"104030-4.0"N
"104040-0.0"N
"104040-1.0"N
"104040-2.0"N
"104040-3.0"N
"104040-4.0"N
"104050-0.0"N
"104050-1.0"N
"104050-2.0"N
"104050-3.0"N
"104050-4.0"N
"104060-0.0"N
"104060-1.0"N
"104060-2.0"N
"104060-3.0"N
"104060-4.0"N
"104070-0.0"N
"104070-1.0"N
"104070-2.0"N
"104070-3.0"N
"104070-4.0"N
"104080-0.0"N
"104080-1.0"N
"104080-2.0"N
"104080-3.0"N
"104080-4.0"N
"104090-0.0"N
"104090-1.0"N
"104090-2.0"N
"104090-3.0"N
"104090-4.0"N
"104100-0.0"N
"104100-1.0"N
"104100-2.0"N
"104100-3.0"N
"104100-4.0"N
"104110-0.0"N
"104110-1.0"N
"104110-2.0"N
"104110-3.0"N
"104110-4.0"N
"104120-0.0"N
"104120-1.0"N
"104120-2.0"N
"104120-3.0"N
"104120-4.0"N
"104130-0.0"N
"104130-1.0"N
"104130-2.0"N
"104130-3.0"N
"104130-4.0"N
"104140-0.0"N
"104140-1.0"N
"104140-2.0"N
"104140-3.0"N
"104140-4.0"N
"104150-0.0"N 
"104150-1.0"N
"104150-2.0"N
"104150-3.0"N
"104150-4.0"N
"104160-0.0"N
"104160-1.0"N
"104160-2.0"N
"104160-3.0"N
"104160-4.0"N
"104170-0.0"N
"104170-1.0"N
"104170-2.0"N
"104170-3.0"N
"104170-4.0"N
"104180-0.0"N
"104180-1.0"N
"104180-2.0"N
"104180-3.0"N
"104180-4.0"N
"104190-0.0"N
"104190-1.0"N
"104190-2.0"N
"104190-3.0"N
"104190-4.0"N
"104200-0.0"N
"104200-1.0"N
"104200-2.0"N
"104200-3.0"N
"104200-4.0"N
"104210-0.0"N
"104210-1.0"N
"104210-2.0"N
"104210-3.0"N
"104210-4.0"N
"104220-0.0"N
"104220-1.0"N
"104220-2.0"N
"104220-3.0"N
"104220-4.0"N
"104230-0.0"N
"104230-1.0"N
"104230-2.0"N
"104230-3.0"N
"104230-4.0"N
"104240-0.0"N
"104240-1.0"N
"104240-2.0"N
"104240-3.0"N
"104240-4.0"N
"104250-0.0"N
"104250-1.0"N
"104250-2.0"N
"104250-3.0"N
"104250-4.0"N
"104260-0.0"N
"104260-1.0"N
"104260-2.0"N
"104260-3.0"N
"104260-4.0"N
"104270-0.0"N
"104270-1.0"N
"104270-2.0"N
"104270-3.0"N
"104270-4.0"N
"104280-0.0"N
"104280-1.0"N
"104280-2.0"N
"104280-3.0"N
"104280-4.0"N
"104290-0.0"N
"104290-1.0"N
"104290-2.0"N
"104290-3.0"N
"104290-4.0"N
"104300-0.0"N
"104300-1.0"N
"104300-2.0"N
"104300-3.0"N
"104300-4.0"N
"104310-0.0"N
"104310-1.0"N
"104310-2.0"N 
"104310-3.0"N
"104310-4.0"N
"104320-0.0"N
"104320-1.0"N
"104320-2.0"N
"104320-3.0"N
"104320-4.0"N
"104330-0.0"N
"104330-1.0"N
"104330-2.0"N
"104330-3.0"N
"104330-4.0"N
"104340-0.0"N
"104340-1.0"N
"104340-2.0"N
"104340-3.0"N
"104340-4.0"N
"104350-0.0"N
"104350-1.0"N
"104350-2.0"N
"104350-3.0"N
"104350-4.0"N
"104360-0.0"N
"104360-1.0"N
"104360-2.0"N
"104360-3.0"N
"104360-4.0"N
"104370-0.0"N
"104370-1.0"N
"104370-2.0"N
"104370-3.0"N
"104370-4.0"N
"104380-0.0"N
"104380-1.0"N
"104380-2.0"N
"104380-3.0"N
"104380-4.0"N
"104400-0.0"N
"104400-1.0"N
"104400-2.0"N
"104400-3.0"N
"104400-4.0"N
"104410-0.0"N
"104410-1.0"N
"104410-2.0"N
"104410-3.0"N
"104410-4.0"N
"104420-0.0"N
"104420-1.0"N
"104420-2.0"N
"104420-3.0"N
"104420-4.0"N
"104430-0.0"N
"104430-1.0"N
"104430-2.0"N
"104430-3.0"N
"104430-4.0"N
"104440-0.0"N
"104440-1.0"N
"104440-2.0"N
"104440-3.0"N
"104440-4.0"N
"104450-0.0"N
"104450-1.0"N
"104450-2.0"N
"104450-3.0"N
"104450-4.0"N
"104460-0.0"N
"104460-1.0"N
"104460-2.0"N
"104460-3.0"N
"104460-4.0"N
"104470-0.0"N
"104470-1.0"N
"104470-2.0"N
"104470-3.0"N
"104470-4.0"N
"104480-0.0"N
"104480-1.0"N
"104480-2.0"N
"104480-3.0"N 
"104480-4.0"N
"104490-0.0"N
"104490-1.0"N
"104490-2.0"N
"104490-3.0"N
"104490-4.0"N
"104500-0.0"N
"104500-1.0"N
"104500-2.0"N
"104500-3.0"N
"104500-4.0"N
"104510-0.0"N
"104510-1.0"N
"104510-2.0"N
"104510-3.0"N
"104510-4.0"N
"104520-0.0"N
"104520-1.0"N
"104520-2.0"N
"104520-3.0"N
"104520-4.0"N
"104530-0.0"N
"104530-1.0"N
"104530-2.0"N
"104530-3.0"N
"104530-4.0"N
"104540-0.0"N
"104540-1.0"N
"104540-2.0"N
"104540-3.0"N
"104540-4.0"N
"104550-0.0"N
"104550-1.0"N
"104550-2.0"N
"104550-3.0"N
"104550-4.0"N
"104560-0.0"N
"104560-1.0"N
"104560-2.0"N
"104560-3.0"N
"104560-4.0"N
"104570-0.0"N
"104570-1.0"N
"104570-2.0"N
"104570-3.0"N
"104570-4.0"N
"104580-0.0"N
"104580-1.0"N
"104580-2.0"N
"104580-3.0"N
"104580-4.0"N
"104590-0.0"N
"104590-1.0"N
"104590-2.0"N
"104590-3.0"N
"104590-4.0"N
VAR788
"26030-0.0"N
"26030-1.0"N
"26030-2.0"N
"26030-3.0"N
"26030-4.0"N
"26002-0.0"N
"26002-1.0"N
"26002-2.0"N
"26002-3.0"N
"26002-4.0"N
"26004-0.0"N
"26004-1.0"N
"26004-2.0"N
"26004-3.0"N
"26004-4.0"N
"26003-0.0"N
"26003-1.0"N
"26003-3.0"N
"26003-4.0"N
"26032-0.0"N
"26032-1.0"N
"26032-2.0"N
"26032-3.0"N
"26032-4.0"N
"26052-0.0"N
"26052-1.0"N
"26052-2.0"N
"26052-3.0"N
"26052-4.0"N
"26000-0.0"N
"26000-1.0"N
"26000-2.0"N
"26000-3.0"N
"26000-4.0"N
"26001-0.0"N
"26001-1.0"N
"26001-2.0"N
"26001-3.0"N
"26001-4.0"N
"26009-0.0"N
"26009-1.0"N
"26009-2.0"N
"26009-3.0"N
"26009-4.0"N
"26015-0.0"N
"26015-1.0"N
"26015-2.0"N
"26015-3.0"N
"26015-4.0"N
"26016-0.0"N
"26016-1.0"N
"26016-2.0"N
"26016-3.0"N
"26016-4.0"N
VAR843
"31-0.0"N
"22001-0.0"N
"100010-0.0"N
"100010-1.0"N
"100010-2.0"N
"100010-3.0"N
"100010-4.0"N
"26155-0.0"N
"26155-1.0"N
"26155-2.0"N
"26155-3.0"N
"26155-4.0"N
 
;
if _ERROR_ then call symputx('_EFIERR_',1);  /* set ERROR detection macro variable */
run;



