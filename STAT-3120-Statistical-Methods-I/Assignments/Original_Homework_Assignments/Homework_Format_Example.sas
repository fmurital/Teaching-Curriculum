/* First_name Last_name */
/* STAT 3120: Homework 1 */

/****************** QUESTION 10.100 *****************/

/* SAS CODE USED */

/* Importing dataset */
libname stat3120 'C:\Users\mathe\STAT 3120 Datasets';
RUN;

options validvarname=v7;
PROC IMPORT datafile='C:\Users\mathe\STAT 3120 Datasets\DCCT.xlsx'
dbms=xlsx
out=Stat3120.diabetesCCT
replace;
sheet=dcct;
getnames=yes;
RUN;

/*Creating a grouping variable called 'CHOL08_cat'*/
DATA dcct_2prop;
set Stat3120.diabetes1; /*Change this file name to whatever you named the file when imported*/
if CHOL08 > 200 then CHOL08_cat = 1;
if CHOL08 <= 200 then CHOL08_cat = 0;
RUN;

/* Checking work */
PROC FREQ data=dcct_2prop;
tables CHOL08_cat group;
RUN;

/* Test of 2 proportions */
PROC FREQ data=dcct_2prop;
table CHOL08_cat*group / pdiff;
RUN;

/* ANSWER 10.100a */
/* 95%CI (.0138, 0.1468)

/* ANSWER 10.100b */
/* Interpretation:
/*     We are 95% confident that the true difference in the proportion of patients    */
/*     with cholesterol levels greater than 200 in the intensive and standard therapy */
/*     cohorts at two years follow-up is between 0.0138 and 0.1468 based on a sample */
/*     of n=1130.  



 
