/*******************************************************************************/
/********* EXAMPLES:PAIRED DIFFRENCES (DEPENDENT SAMPLES FOR THE MEAN) *********/
/*******************************************************************************/
/******************************** EXAMPLE 1 ************************************/

/*   EXAMPLE 1: Construct a Confidence Interval for Paired Differences (Dependent Samples) - sigma unknown          */
/*      Is there a significant difference for mean diastolic blood pressure at baseline and at 3 years?             */
/*      Construct a 99% confidence interval and write a full interpretation.                                        */
/*      Is there a difference in diastolic blood pressure at baseline and 3 years for each of the intensive         */
/*      and standard cohorts at 99% confidence?                                                                     */

libname nmc "/home/u47554565/STAT3120Spring2026"; /* need to import data is not in permanent library */

Data nmc.dcct2;
	set nmc.dcct;
	DBPDiff3 = DBP12-DBP00;
run;


PROC SORT data=nmc.dcct2;
by group;
RUN;


title '99% CI for the Difference in Diastolic Blood Pressure n = 1130';
PROC TTEST data=nmc.dcct2 alpha=.01;
paired DBP00*DBP12;
RUN; 
title;

title '99% CI for the Difference in Diastolic Blood Pressure n = 1130';
PROC TTEST data=nmc.dcct2 alpha=.01;
paired DBP00*DBP12;
by group;
RUN; 
title;

PROC UNIVARIATE data=nmc.dcct2 cibasic (alpha=.01) normal plot;
   var DBP00 DBP12 DBPDiff3;
RUN;

                                                                 


/*   ANSWER 1:  I am 99% confident that the true mean difference in diastolic blood pressure at baseline        */
/*              and at 3 years for patients with Type I diabetes is between -1.09 and 0.39 in a sample of 1120. */
/*              This difference is not significant.                                                             */
/*              For the Standard Therapy Group (STD) there is no significant difference in baseline and 3       */
/*              years for diastolic blood pressure (99%CI: -1.12, 0.95], t(565) = -0.21, p = 0.836).            */
/*              For the Intensive Therapy Group (EXP) there is no significant difference in baseline and 3      */
/*              years for diastolic blood pressure (99%CI: -1.68, 0.44, t(553) = -1.51, p = 0.131).            */

/******************************* EXAMPLE 2a ************************************/
/*  EXAMPLE 2a: Construct a Confidence Interval for Paired Differences and Check Normality                      */
/*     Construct a Confidence Interval for Paired Differences (Dependent Samples) - sigma unknown               */
/*     We believe that the true mean difference for cholesterol at baseline and at 3 years, for                 */
/*     patients with Type I diabetes is 10 points. Construct a 95% confidence interval                          */
/*     and write a full interpretation. Is this a significant finding?                                          */

Data nmc.dcct2;
	set nmc.dcct2;
	CHOLDiff3 = CHOL12-CHOL00;
run;


/* Check your means so you can better understand how to interpret the results */
PROC MEANS data=nmc.dcct2 n mean median min max std var;
	var CHOL00 CHOL12 CHOLDiff3;
RUN;

PROC UNIVARIATE data=nmc.dcct2 cibasic (alpha=.05) normal plot;
   var CHOL00 CHOL12 CHOLDiff3;
RUN;

title '95% CI for the Difference in Cholesterol';
PROC TTEST data=nmc.dcct2 alpha=.05;
paired CHOL12*CHOL00;
RUN; 
title;

/******************************* EXAMPLE 2b **********************************/ 
/*  EXAMPLE 2b: Construct a Confidence Interval for Paired Differences By Group and Check Normality             */ 
/*     Is there a difference in cholesterol at baseline and 3 years for each of the intensive and standard      */
/*     cohorts at 95% confidence?                                                                               */
PROC SORT data=nmc.dcct2;
	by group;
RUN;

/* Check your means so you can better understand how to interpret the results */
PROC MEANS data=nmc.dcct2 n mean median min max std var;
var CHOL00 CHOL12 CHOLDiff3;
by group;
RUN;

/* Check normality, skewness, kurtosis -- do not use for inferential results */
/* Use the body of results, not just a single test or piece of evidence */
PROC UNIVARIATE data=nmc.dcct2 cibasic (alpha=.05) normal plot;
   var CHOL00 CHOL12 CHOLDiff3;
   by group;
RUN;


/* Dependent samples t-test (paired differences) */
title '95% CI for the Difference in Diastolic Blood Pressure for Each Cohort';
PROC TTEST data=nmc.dcct2 alpha=.05;
paired CHOL12*CHOL00;
by group;
RUN; 
title;


/*   ANSWER 2b: These interpretations mean the EXACT same thing. Just different ways to state it.       */
/* 1. Confidence Interval Interpretation:                                                               */
/*         We are 95% confident that the true mean difference in cholesterol values at baseline and 3   */
/*         years for the Standard Therapy Group (STD) is between 3.47 and 8.12 in a sample of 566,      */
/*         which represents a significantly higher cholesterol level at 3 years as compared to baseline.*/
/*         We are 95% confident that the true mean difference in cholesterol values at baseline and 3   */
/*         years for Intensive Therapy Group (EXP) is between -.78 and 4.01 which represents no         */
/*         significant difference in cholesterol level.                                                 */
/* 2. Hypothesis Interpretation:                                                                        */
/*         For the Standard Therapy Group (STD) there is a significant difference in baseline and 3     */
/*         years for cholesterol (95%CI: 3.47, 8.12, t(565) = 4.90, p < 0.001).                      */
/*         For the Intensive Therapy Group (EXP) there is no significant difference in baseline and 3   */
/*         years for cholesterol (95%CI: -.78, 4.01, t(554) = 1.33, p = 0.186).                      */



/*********************************************************************************************/
     These are great plotting techniques for inference procedures with independent samples 
                      and exploratory data analysis in general
/*********************************************************************************************/

/* Produces individual plots for each time measurement - very useful for independent samples */
/* Scatterplot */
PROC SGPANEL data=nmc.dcct2;
panelby group;
scatter y=CHOL00 x=CHOL12;
label CHOL00 = 'Baseline Cholesterol';
label CHOL12 = '3 Year Cholesterol';
title 'Cholesterol Levels at Baseline and 3 Years';
RUN;
QUIT; 
title;


/* Boxplots */
PROC SGPLOT data=nmc.dcct2;
	hbox CHOL00;
	label CHOL00 = 'Baseline Cholesterol Levels';
	title 'Cholesterol Levels at Baseline';
PROC SGPLOT data=nmc.dcct2;
	hbox CHOL12;
    label CHOL12 = '3 Year Cholesterol Levels';
	title 'Cholesterol Levels at 3 Years';
RUN;
title;

/* Histogram - change binwidth to see what it does to the histogram - Different rules, 3.49*sn^-1/3; 2(IQR)n^-1/3*; (cube root of n)*(2) */
PROC SGPLOT data=nmc.dcct2;
	histogram CHOL12 / binwidth=10;
	density CHOL12;
    label CHOL12 = '3 Year Cholesterol Levels';
	title 'Cholesterol Levels at 3 Years';
RUN;
title;


/* Overlaying 2 histograms */
title 'Distribution of Cholesterol at Baseline and 3 Years';
PROC SGPLOT data=nmc.dcct2 nocycleattrs;
  histogram CHOL00 / fillattrs=graphdata1 name='Baseline' binstart=50 binwidth=5 transparency=0.5;
  density CHOL00 / lineattrs=graphdata1;
  label CHOL00 = 'Baseline';
  histogram CHOL12 / fillattrs=graphdata2 name='3 Years' binstart=50 binwidth=5 transparency=0.5;
  density CHOL12 / lineattrs=graphdata2;
  label CHOL12 = '3 Years';
  keylegend 'Baseline' '3 Years' / location=inside position=topright across=1 noborder;
  yaxis offsetmin=0;
  xaxis label='Cholesterol';
RUN;
title;




/*:::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::/
/***************************** IN-CLASS ACTIVITY: DEPENDENT SAMPLES PART 2 ******************************/
/*:::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::/
/* PROBLEM 1: 
/*    Is there a significant difference in HBA1c levels at baseline and 3 years for patients            */
/*    with Type I diabetes, 32 and younger in the intensive therapy cohort at 99% confidence?           */
/*    Make sure to first inspect the data for the conditions we have discussed in class.                */
/*    Is the dependent varaible normally distributed? Why or why not? Use the body of evidence          */
/*    to justify your response. Be sure to produce all pieces of evidence in the form of         */
/*    statistics or plots and describe how each one either supports or does not support the            */
/*    assumption of normality.                                                                          */
/* PROBLEM 2: 
/* What if we looked at differences in HBA1C at baseline and 3 years for all ages of patients in the Intensive cohort? */

/*subsetting the data to only include patients 32 years and younger. Creating the HBA1cDiff3 variable. Saving as a new dataset*/
Data nmc.dcctU32;
	set nmc.dcct2;
	if age > 32 then delete;
	HBA1cDiff3 = HBA1c12-HBA1c00;
run;

/*checking univariate statistics on age to verify correct subset*/
proc univariate data = nmc.dcctU32;
	var age;
run;

/* Check normality, skewness, kurtosis -- do not use for inferential results */
/* Use the body of results, not just a single test or piece of evidence */
proc univariate data = nmc.dcctU32 cibasic (alpha=.01) normal plot;
	var HBA1c00 HBA1c12 HBA1cDiff3;
	where group = "EXP";
run;

/* Dependent samples t-test (paired differences) */
title '95% CI for the Difference in Diastolic Blood Pressure for Each Cohort';
PROC TTEST data=nmc.dcctU32  alpha=.05;
paired HBA1c12*HBA1c00;
by group;
RUN; 
title;
