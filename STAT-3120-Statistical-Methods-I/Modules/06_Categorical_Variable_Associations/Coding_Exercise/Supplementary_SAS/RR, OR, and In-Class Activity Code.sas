/* RR and ODDS EXAMPLES FROM PPT SLIDES + In-Class Activity */

/* DIVORCE EXAMPLE */
/* Create aggregated dataset */
data divorce;
input Group $ Separated $ Count;
datalines;
Divorced Yes 42
Divorced No 292
NotDivorced Yes 72
NotDivorced No 1092
;
run;

/* Produce RR and Odds */
proc freq data=divorce order=data;
weight Count;
tables Group*Separated / relrisk alpha=.05;
run;

/* Incorrect*/
proc freq data=divorce order=data;
weight Count;
tables Separated*Group / relrisk alpha=.05;
run;

/* BREAST CANCER EXAMPLE */
/* Create aggregated dataset */
data breastcancer;
input Group $ BC $ Count;
datalines;
Older Yes 31
Older No 1597
Younger Yes 65
Younger No 4475
;

/* Produce RR and Odds */
proc freq data=breastcancer order=data;
weight Count;
tables Group*BC / relrisk alpha=.05;
run;


/* STAT 3120: RR and Odds  */
libname STAT3120 'your SAS Studio file path';

/* Create aggregated dataset */
data allergy;
input Group $ Side_Effect $ Count;
datalines;
Treatment Yes 45
Treatment  No 55
Placebo   Yes 30
Placebo No 70
;

proc freq data=allergy order=data;
weight Count;
tables Group*Side_Effect / relrisk alpha=.05;
run;






/************************************************************************************/
/************************************************************************************/
/************************************************************************************/

/* IN-CLASS ACTIVITY: 
1. Run the first block on code below to create the dataset.
2. Adapt the "EyeColor" code blocks to create descriptive plots then
3. Adapt the "EyeColor" code blocks to perform a Chi Square Test of Independence 
   for smokers and stroke
3. Adapt the "Allergy" code block below to calculate and interpret the RR and OR 
   for smokers who had a stroke
4. Compile graphs, table output, and interpretations/assessment in a single word doc
5. Submit Doc to Assignments folder in D2L with your code
*/

/******************************************/
/* Create aggregated dataset */
data stroke;
input Group $ Stroke $ Count;
datalines;
Smoke Yes 60
Smoke No 40
No_smoke Yes 22
No_smoke No 78
;


/******************************************/
/* Bar Graphs to Visualize Relationship */

title "Eye Color By Hair Color";
proc sgplot data=Eyecolor;
vbar eyes / group = hair response =  count;
run;

proc freq data=Eyecolor order=freq;
tables hair*eyes / plots=freqplot(twoway=stacked scale=grouppct); 
run;

proc sort data = Eyecolor;
by eyes;
run;

proc freq data=Eyecolor noprint;
by eyes;                    /* X categories on BY statement */
tables hair / out=FreqOut;    /* Y (stacked groups) on TABLES statement */
run;

title "100% Stacked Bar Chart";
proc sgplot data=FreqOut;
vbar eyes / response=Percent group=hair groupdisplay=stack;
xaxis discreteorder=data;
yaxis grid values=(0 to 100 by 10) label="Percentage of Total with Group";
run;

/******************************************/
/* Chi-square Test of Independence */
PROC FREQ data=Eyecolor;
tables Hair*Eyes / chisq expected cellchi2;
weight count;
RUN;

/******************************************/
/* Relative Risk and Odds */
proc freq data=allergy order=data;
weight Count;
tables Group*Side_Effect / relrisk alpha=.05;
run;

/************************************************************************************/
/************************************************************************************/
/************************************************************************************/