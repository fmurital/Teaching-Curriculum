# Module 5 In-Class Activity: Multiple Linear Regression

Dataset: `red.csv` (physicochemical measurements of red wine
samples). Dependent variable: `pH`. Predictors: `fixed_acidity`,
`density`, `alcohol`, `citric_acid`, `sulphates`, `residual_sugar`,
`chlorides`, `free_sulfur_dioxide`. alpha = .05.

Fit the model in R (see `Coding_Exercise/module5_correlation_and_regression.R`
for the full code) and answer:

**1.** Check each assumption for multiple linear regression below.
For each one, say what evidence you used and whether it's violated.

   a. Linearity (residual scatterplot; you can also look at the
      bivariate relationship between the DV and each IV, keeping in
      mind that relationship can look different once the other
      predictors are in the model - why might that happen?)

   b. Residuals are normally distributed (use the whole body of
      evidence: residual scatterplot, histogram, Q-Q plot, boxplot,
      skewness, kurtosis, a formal normality test, outliers, and
      sample size)

   c. Homogeneity of variance for the residuals (residual scatterplot,
      or the Scale-Location plot)

   d. Residuals are independent (comes from the study design; a
      residual scatterplot can hint at a problem, but with caution -
      why with caution?)

   e. Multicollinearity (VIF)

**2.** Overall, based on the body of evidence, which assumptions are
supported and which are violated?

**3.** General model interpretation.

   a. Is the overall multiple linear regression model significant?
      What does that mean?

   b. Interpret the omnibus F-test and R-squared.

**4.** Interpret each predictor's coefficient (direction, size, and
significance), holding the other predictors constant.
