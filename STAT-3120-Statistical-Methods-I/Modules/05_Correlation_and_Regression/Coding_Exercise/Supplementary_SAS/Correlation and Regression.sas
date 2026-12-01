libname LIB3120 '/home/u47554565/STAT3120/Datasets';

*Renaming data file. Note: the file must be imported first;
FILENAME crime '/home/u47554565/STAT3120/Datasets/crime.xlsx';

*Importing data to permanent library;
PROC Import datafile=crime DBMS=xlsx OUT=LIB3120.crime replace; 
	getnames=yes;
RUN;

/********************************************************************************************************************/
/************************************************ Correlation Examples **********************************************/
/********************************************************************************************************************/


/* EXAMPLE 1: CORRELATION BETWEEN COLLEGE TEST SCORES FOR EACH SUBJECT */
PROC CORR data=LIB3120.hsb2 pearson plots=matrix(histogram);
	var math science;
RUN;

PROC CORR data=LIB3120.hsb2 pearson plots(maxpoints=10000)= matrix(histogram);
	var math science write read;
RUN;

/* EXAMPLE 2: CORRELATION BETWEEN HEALTH METRICS OF DIABETES PATIENTS */

PROC CORR data=LIB3120.dcct pearson plots(maxpoints=10000000)= matrix(histogram);
	var BMI00 CHOL00 LDL00 HDL00 TRIG00 SBP00 DBP00 INSULN00 HBA1C00;
run;

PROC CORR data=LIB3120.dcct pearson plots(maxpoints=10000000)= matrix(histogram);
	var BMI00 SBP00 DBP00;
run;


/********************************************************************************************************************/
/********************************************* Simple Linear Regression *********************************************/
/********************************************************************************************************************/


/* RUN DESCRIPTIVES & CHECK ASSUMPTIONS */
PROC MEANS data=LIB3120.hsb2 n mean median min max std var nmiss;
var math science;
title 'Means for Math and Science Scores';
RUN; 
title;

PROC UNIVARIATE data=LIB3120.hsb2 cibasic (alpha=.05) normal plot;
var math science;
RUN;

/* SIMPLE LINEAR REGRESSION - Can use either PROC GLM or PROC REG*/
PROC GLM data = LIB3120.hsb2;
  model math = science;
RUN;
QUIT;

PROC REG data = LIB3120.hsb2;
  model math = science;
RUN;
QUIT;

/* LINEAR REGRESSION WITH 2 PREDICTORS  */
PROC REG data = LIB3120.hsb2;
  model math = science write / vif;
RUN;
QUIT;

/******************** In-Class Activity ********************/
/**************** Simple Linear Regression *****************/

PROC CORR data=LIB3120.crime pearson plots=matrix(histogram);
var crime poverty pctmetro;
RUN;

PROC REG data = LIB3120.crime;
  model crime = poverty;
RUN;
QUIT;

PROC REG data = LIB3120.crime;
  model poverty = pctmetro;
RUN;
QUIT;

PROC REG data = LIB3120.crime;
  model crime = pctmetro;
  output out=stdres_SLR p= predict student=resids;
RUN;
QUIT;

/* Normality test */
proc univariate data=stdres_SLR normal;
var resids;
run;



/********************************************************************************************************************/
/********************************************* Multiple Linear Regression *********************************************/
/********************************************************************************************************************/

/* Descriptive analyses */
PROC MEANS data=LIB3120.crime n mean median std var min max;
var crime pctmetro poverty;
RUN;

/* MLR and produce Studentized residuals - Check Outliers*/
ods graphics on;
PROC REG data=LIB3120.crime;
model crime=pctmetro poverty / stb clb vif;
output out=stdres p= predict student=resids;
RUN;
QUIT;

/* Print only those observations having absolute value of studentized residual greater than 3 sd*/
PROC PRINT data= stdres;
var resids crime pctmetro poverty;
where abs(resids)>=3;
RUN;

/* Normality Tests */
PROC UNIVARIATE data=stdres normal;
var resids;
RUN;

/* Remove obs 51 */
DATA stdres_rem;
set stdres;
if resids < 5.0 then output;
RUN;

ods graphics on;
PROC REG data=stdres_rem;
model crime=pctmetro poverty / stb clb;
output out=stdres p= predict student=resids;
RUN;
QUIT;
