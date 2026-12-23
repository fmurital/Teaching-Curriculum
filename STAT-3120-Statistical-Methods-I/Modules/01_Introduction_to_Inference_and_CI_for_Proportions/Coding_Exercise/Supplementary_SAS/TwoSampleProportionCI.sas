/************** CONFIDENCE INTERVALS FOR 2 PROPORTIONS ******************/
/************************************************************************/
/* EXAMPLE 1 */
/* Construct a 95% Confidence Interval for 2 proportions with AGGREGATED Data */
/* Knowns: p_hat1=.63, p_hat2=.42, CV=1.96, n1=150, n2=250 */

/* Step 1: Create a dataset using 'datalines' keyword */
DATA wrinkles;
   input p1 p2 CV n1 n2;
   datalines;
.63 .42 1.96 150 250
;
RUN;

/* Step 2: Manual CI formula for aggregated data */
DATA wrinkles1;
	set wrinkles;
		diff = p1 - p2;
		p1SE = SQRT((p1*(1-p1))/n1);
		p2SE = SQRT((p2*(1-p2))/n2);
		SED = SQRT((p1SE*p1SE)+(p2SE*p2SE));
		
		CI95_LB = diff - (CV*SED); 
		CI95_UB = diff + (CV*SED);
RUN;


/************************************************************************************/
/* EXAMPLE 2: 2-Proportion Confidence Interval with a diabetes dataset              */

/*     Clinicians believe that patients with diabetes tend to be more overweight    */
/*     or obese that patients without diabetes . We would like to know              */
/*     whether there is a difference in the proportion of individuals with          */ 
/*     diabetes that are overweight versus the and individuals without diabetes     */
/*     that are overweight.  Construct a 99% confidence interval for the difference */
/*     to answer this question. Before beginning you will need to create a grouping */
/*     variable to categorize the continuous variable of 'BMI'.                     */
/*     Hint: You will need to use a data step with if/then statements.              */ 
/************************************************************************************/  

/* Step 1: Import the dataset and create a permanent user-defined library to store it */
libname LIB3120 'your STAT3120 SAS Studio folder path here';

*Renaming data file. Note: the file must be imported first;
FILENAME diabetes 'your SAS Studio file path the the imported "diabetes" dataset here';

*Importing data to permanent library;
PROC Import datafile=diabetes DBMS=csv OUT=LIB3120.diabetes replace; 
	getnames=yes;
RUN;

/* Check that your data imported properly -- Log, open table, proc means, etc. */
PROC MEANS data=lib3120.diabetes; 
RUN;

/*This code is creating a grouping variable called 'BMI_Cat' where >24.9 is overweight*/
/* and <=24.9 is normal to underweight */
DATA diabetes_2prop;
	set lib3120.diabetes; /*Change this file name to whatever you named the file when imported*/
		if BMI > 24.9 then BMI_cat = 1;
		if BMI <= 24.9 then BMI_cat = 0;
		if Diabetes_012 = 1 then delete; *Removing the prediabetes group from the data;
*this is important to ensure we only have 2 groups and get a risk estimates table fromthe proc freq procedure;
RUN;

/* Test of 2 proportions */
PROC FREQ data=diabetes_2prop;
	table Diabetes_012*BMI_cat / pdiff alpha = .01; 
RUN;


/* From the PROC FREQ output's 'Risk Estimates' table, find the row labeled 'Difference'.             */
/* Remember, it is important to state WHERE the difference lies: which group has the higher percent,   */
/* and where do you find that in the contingency table?                                                 */

/* Interpretation:                                                                                      */
/*     [Write a full 99% CI interpretation here: which two groups are being compared, the CI bounds,    */
/*     and the sample size.]                                                                             */



/****************************************************************************/  
/***************************** IN-CLASS ACTIVITY 1 **************************/
/****************************************************************************/  

/*     Clinicians believe that patients with diabetes tend to have high             */
/*     cholesterol compared to patients without diabetes . We would like to know    */
/*     whether there is a difference in the proportion of diabetic individuals      */ 
/*     with high cholesterol versus the non diabetic individuals with high          */
/*     cholesterol.  Construct a 99% confidence interval for the difference         */
/*     to answer this question. Note: there is already a binary variable            */ 
/*     called "HighChol" therefore there is no need to create this variable using  */ 
/*     if then statements  */ 
/************************************************************************************/  


/* Complete questions 1 through 4 on the In-Class Activity Worksheet    */
/************************************************************************/ 

