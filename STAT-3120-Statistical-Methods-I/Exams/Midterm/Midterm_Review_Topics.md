# Midterm Review Topics

Covers Chapters 10, 11, 12, and 13 (Modules 1-4).

## Big ideas

Statistical inference, confidence intervals, and hypothesis tests -
and how to pick the right procedure for a given question:

- **Proportions** (z-distribution): one-sample proportion; difference
  in two independent proportions.
- **Means** (z or t-distribution): one population mean; mean of
  paired differences (dependent samples); difference in two
  independent means.

## Steps in hypothesis testing

1. Identify what's known: the population parameter the hypotheses
   are written about, which distribution applies (t vs. z), whether
   there are one or two samples (and if two, whether they're paired
   or independent), the significance level (alpha), whether the test
   is one- or two-tailed, the sample statistic, and the
   population/characteristic of interest.
2. Write the null and alternative hypotheses.
3. Check the assumptions.
4. Find the critical value(s) based on alpha.
5. Compute (or read from R output) the test statistic and p-value.
6. Decide: reject or fail to reject H0, based on alpha.
7. Interpret the decision in a complete sentence with every
   component.

Know the difference between a Type I error (rejecting a true H0) and
a Type II error (failing to reject a false H0).

## Assumptions

Know which assumptions apply to each procedure, and how to assess
each with the full body of evidence (not just one piece):

- Random/representative sample, and what that means for
  generalizability.
- Normality: weigh every piece of evidence together (plots,
  skewness/kurtosis, a formal test).
- Equality of variance (two independent samples only): pooled vs.
  Satterthwaite.
- Be ready to state an overall decision - supported or not supported
  - for each assumption, based on the body of evidence as a whole.

## Writing a complete interpretation

**A confidence interval interpretation has four parts**: the
confidence level, the population of interest, the interval itself
(lower and upper bound), and the sample size. If the interval shows a
significant difference, say which group is higher.

One-sample proportion CI, for example: "We are 95% confident that the
true proportion of KSU students who had a positive general campus
climate experience at KSU this past year is between 69.2% and 72.8%,
in a sample of 3,500 KSU students."

One-sample proportion hypothesis test, for example: "The proportion
of students who fail CHEM 1211 the first time is not significantly
different from the proportion of students who fail physical science
courses in general the first time, z = .43, p = .33."

Two-independent-proportions CI, for example: "We are 99% confident
that the true difference in the proportion of patients with
cholesterol levels greater than 200 in the intensive and standard
therapy cohorts at two-year follow-up is between -0.006 and 0.128, in
a sample of n = 1,130. Since zero is in the confidence interval, this
is not a statistically significant difference." (If zero were not in
the interval, the interpretation would also state which group has the
greater proportion.)

One-sample mean CI, for example: "We are 95% confident that the true
mean baseline BMI for patients with Type I diabetes is between 23.56
and 23.88, in a sample of 1,130 patients."

One-sample mean hypothesis test, for example: "There is no
significant difference between the average SAT score for students in
Georgia and the national average SAT score for students in the United
States, t(395) = -1.12, p = .26."

Two-independent-means CI, for example: "We are 95% confident that the
true mean BMI at 2 years for the Intensive Therapy cohort is between
0.26 and 0.97 kg/m-squared greater than the mean BMI for the Standard
Therapy cohort, in a sample of 1,130 patients with Type I diabetes.
Since zero is not in the confidence interval, there is a statistically
significant difference."

Two-independent-means hypothesis test, for example: "The Intensive
Therapy cohort has a significantly greater mean BMI at 2 years than
the Standard Therapy cohort (95% CI: 0.26, 0.97; t(1104) = 3.39,
p < .001)."

Two-dependent-means (paired) CI, for example: "We are 95% confident
that the true mean difference in cholesterol between baseline and 3
years for patients with Type I diabetes is between 2.06 and 5.40, in a
sample of 1,121. Cholesterol at 3 years was significantly higher than
at baseline."

Two-dependent-means (paired) hypothesis test, for example: "The
average exam score was significantly higher on exam 2 than exam 1,
t(225) = 6.78, p < .001."

## What you don't need

You don't need to memorize R syntax, but you should be comfortable
reading R output and writing a full interpretation from it. A
calculator isn't needed either - every number you'd need to work with
will already be given or computed for you.
