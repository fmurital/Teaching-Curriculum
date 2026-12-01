# Module 5 Notes: Correlation and Regression

## Correlation

Pearson's r measures the strength and direction of a *linear*
relationship between two quantitative variables, from -1 to 1. It
says nothing about causation, and it can miss a strong, non-linear
relationship entirely, so always look at the scatterplot too.

In R: `cor(x, y)` for the coefficient, `cor.test(x, y)` for a
significance test of H0: rho = 0.

## Simple linear regression

Model: Y = b0 + b1(X) + e. Fit with `lm(y ~ x, data = ...)` and read
the result with `summary()`.

- b1 is the predicted change in Y for a one-unit increase in X.
- The t-test on each coefficient tests H0: that coefficient = 0.
- R-squared is the proportion of variance in Y explained by the model.

## Multiple linear regression

Model: Y = b0 + b1(X1) + b2(X2) + ... + e. Each coefficient is
interpreted "holding all other predictors constant."

## Checking the assumptions (same evidence every time)

1. **Linearity**: residual scatterplots (and bivariate scatterplots,
   keeping in mind those can look different once other predictors are
   added to the model).
2. **Normality of residuals**: histogram, Q-Q plot, boxplot,
   skewness/kurtosis, and a formal test (Shapiro-Wilk,
   Anderson-Darling, Lilliefors), weighed together as a body of
   evidence rather than any one piece alone.
3. **Homogeneity of variance**: residuals-vs-fitted (Scale-Location)
   plot - the spread of residuals shouldn't change across fitted
   values.
4. **Independence**: comes from the study design; a residual plot can
   hint at a problem but can't fully confirm independence on its own.
5. **Multicollinearity (MLR only)**: variance inflation factor (VIF).
   A VIF above roughly 5-10 flags a predictor too correlated with the
   others to interpret cleanly.

In R: studentized residuals come from `rstudent(model)`; an
`abs(resid) >= 3` is generally treated as worth a second look.
`vif(model)` (package `car`) gives the multicollinearity check.

## Adding a categorical predictor

- **2 levels**: include it directly as a 0/1 indicator. Its
  coefficient is the average difference between the two groups,
  holding the other predictors constant.
- **3+ levels**: wrapping it in `factor()` inside `lm()` has R build
  the dummy variables automatically (one reference level, k - 1
  indicators for k groups). Each dummy's coefficient is that group's
  average difference from the reference group, holding everything
  else constant.
