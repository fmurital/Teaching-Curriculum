**[SAS CODE (COPY, PASTE, and UPDATE in SAS STUDIO)]{.underline}**

/\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

/\* EXAMPLE 2: 2-Proportion Confidence Interval with a diabetes dataset
\*/

/\* Clinicians believe that patients with diabetes tend to be more
overweight \*/

/\* or obese that patients without diabetes . We would like to know \*/

/\* whether there is a difference in the proportion of individuals with
\*/

/\* diabetes that are overweight versus the and individuals without
diabetes \*/

/\* that are overweight. Construct a 99% confidence interval for the
difference \*/

/\* to answer this question. Before beginning you will need to create a
grouping \*/

/\* variable to categorize the continuous variable of \'BMI\'. \*/

/\* Hint: You will need to use a data step with if/then statements. \*/

/\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

/\* Step 1: Import the dataset and create a permanent user-defined
library to store it \*/

libname LIB3120 \'your STAT3120 SAS Studio folder path here\';

\*Renaming data file. Note: the file must be imported first;

FILENAME diabetes \'your SAS Studio file path the the imported
\"diabetes\" dataset here\';

\*Importing data to permanent library;

PROC Import datafile=diabetes DBMS=csv OUT=LIB3120.diabetes replace;

getnames=yes;

RUN;

/\* Check that your data imported properly \-- Log, open table, proc
means, etc. \*/

PROC MEANS data=lib3120.diabetes;

RUN;

/\*This code is creating a grouping variable called \'BMI_Cat\' where
\>24.9 is overweight\*/

/\* and \<=24.9 is normal to underweight \*/

DATA diabetes_2prop;

set lib3120.diabetes; /\*Change this file name to whatever you named the
file when imported\*/

if BMI \> 24.9 then BMI_cat = 1;

if BMI \<= 24.9 then BMI_cat = 0;

if Diabetes_012 = 1 then delete; \*Removing the prediabetes group from
the data;

\*this is important to ensure we only have 2 groups and get a risk
estimates table fromthe proc freq procedure;

RUN;

/\* Test of 2 proportions \*/

PROC FREQ data=diabetes_2prop;

table Diabetes_012\*BMI_cat / pdiff alpha = .01;

RUN;

/\* 68.52% - 88.41% = -19.89% \-\--\> where the absolute value is 19.89%

/\* This is the % of individuals in the the non diabetes group that are
overweight

minus the % of individuals in the diabetes group that are overweight

OR

31.48% - 11.58% = 19.89%

/\* This is the % of individuals in the the non diabetes group that are
normal weight

minus the % of individuals in the diabetes group that are normal weight

/\* Since these are proportions, we arrive at the same conclusion

with the same absolute %, regardless of which group we put first.

/\* This 19.89% is refected in the \'Risk Estimates\' table output in
the row labeled \'Difference\'.

Depending on which column (1 vs 2) you may see .1989 or -.1989. This is
interpreted

as the absolute difference in the proportion/percent of individuals in
the diabetes group

that are overweight compared to the non diabetes group that are
overweight.

/\* Remember, it is important to state WHERE the difference lies. Which
group has the higher percent?

Where do we find this information? \--\> The contingency table. Here it
is the diabetes group with 88.41%.

/\* You could also interpret this as the non diabetes group having a
significantly lower percentage of people

who are overweight. It really depends on how you want to \'tell your
story\' with the data. \*/

/\* Interpretation:

/\* We are 99% confident that the true difference in the proportion of
diabetic \*/

/\* individuals who are overweight (BMI \> 24.9) compared to non
diabetic individuals \*/

/\* that are overweight is between 0.1938 and 0.0.2039 based on a sample
of n=249049; \*/

/\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

/\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\* IN-CLASS
ACTIVITY 1 \*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

/\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

/\* Clinicians believe that patients with diabetes tend to have high \*/

/\* cholesterol compared to patients without diabetes . We would like to
know \*/

/\* whether there is a difference in the proportion of diabetic
individuals \*/

/\* with high cholesterol versus the non diabetic individuals with high
\*/

/\* cholesterol. Construct a 99% confidence interval for the difference
\*/

/\* to answer this question. Note: there is already a binary variable
\*/

/\* called \"HighChol\" therefore there is no need to create this
variable using \*/

/\* if then statements \*/

/\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

/\* Complete questions 1 through 4 on the In-Class Activity Worksheet
\*/

/\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*\*/

**[SAS OUTPUT]{.underline}**

![A screenshot of a computer screen AI-generated content may be
incorrect.](media/image1.png){width="4.649772528433946in"
height="6.938331146106736in"}

**[CODE SCREEN SHOTS]{.underline}**

![A screenshot of a computer screen AI-generated content may be
incorrect.](media/image2.png){width="6.4917104111986in"
height="4.161907261592301in"}![A screenshot of a computer program
AI-generated content may be incorrect.](media/image3.png){width="7.5in"
height="2.095833333333333in"}![A close-up of a text AI-generated content
may be incorrect.](media/image4.png){width="6.763953412073491in"
height="1.8876443569553807in"}

![A close-up of a white page AI-generated content may be
incorrect.](media/image5.png){width="7.5in"
height="2.9833333333333334in"}
