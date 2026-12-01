# Module 1 In-Class Activities

Graded for completion. Solutions are posted after class.

## Activity 1: Campus Climate Survey (1-Sample Proportion)

In Fall 2022, KSU surveyed a random sample of 3,500 students out of
43,268 total. 2,485 of them reported a positive general campus climate
experience.

1. What is the population of interest?
2. What is the population parameter of interest (notation and what it
   measures)?
3. What is the sample used in this study?
4. What is the value of the sample statistic?
5. Construct a 95% confidence interval for the true proportion of
   students with a positive experience. Then construct 90% and 99%
   intervals.
6. Give a full interpretation of the 95% interval.
7. An administrator claims the true proportion is 73%. Is that a
   reasonable claim, based on your interval?
8. A student doubts these results hold for historically underrepresented
   groups (students with a disability, non-binary students, students
   from an underrepresented minority, etc.) and believes the true
   proportion is lower for these groups. Is that a fair concern? How
   could the study be redesigned to check it?
9. State the 90% interval and its full interpretation.
10. State the 95% interval and its full interpretation.
11. State the 99% interval and its full interpretation.
12. What happens to the interval as the confidence level increases? Why?

## Activity 2: hsb2 Dataset (1-Sample Proportion)

Using the `hsb2` dataset and a 95%, 90%, and 99% confidence level, test
whether 55% of female students score 52 or higher on the science exam.
Subset to female students first (`subset()`), then build the interval
the same way as Example 2 in the slides.

## Activity 3: Diabetes Dataset (2-Sample Proportions)

Clinicians believe patients with diabetes tend to have higher
cholesterol than patients without diabetes. Using the `diabetes.csv`
dataset's `HighChol` variable and a diabetic/non-diabetic grouping,
construct a 99% confidence interval for the difference in proportions.

1. Give a full interpretation using all 4 components of a CI.
2. Rebuild the interval at the 95% and 90% confidence levels.
3. What happens to the interval as the confidence level increases?
4. Is 0 in the interval? What does that mean for whether there is a
   significant difference between the two groups?
