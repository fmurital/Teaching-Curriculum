# Module 5 Quiz: Correlation and Regression

8 multiple choice questions, 1 point each, auto-graded in D2L.

**1.** A Pearson correlation of r = -0.85 between two variables means:
A. There is no relationship between the variables
B. There is a strong, negative linear relationship
C. One variable causes the other to decrease
D. The relationship is strong but curved, not linear

Answer: B

**2.** In a simple linear regression Y = b0 + b1(X), the slope b1
represents:
A. The predicted value of Y when X = 0
B. The correlation between X and Y
C. The predicted change in Y for a one-unit increase in X
D. The proportion of variance in Y explained by X

Answer: C

**3.** In a multiple linear regression model, a predictor's
coefficient is interpreted:
A. The same way it would be in a simple linear regression with just
   that predictor
B. Holding all other predictors in the model constant
C. Only if the predictor is categorical
D. Only if R-squared is above .50

Answer: B

**4.** Which of these is used to check for multicollinearity among
predictors in a multiple linear regression model?
A. R-squared
B. The variance inflation factor (VIF)
C. A Q-Q plot
D. Skewness

Answer: B

**5.** A studentized residual of 4.2 for one observation most likely
indicates:
A. A typo in the data entry process
B. That observation may be an outlier worth a closer look
C. The model has too few predictors
D. The residuals are normally distributed

Answer: B

**6.** To add a categorical predictor with 4 levels to a regression
model in R, the standard approach is to:
A. Enter it as a single numeric column (1, 2, 3, 4)
B. Wrap it in `factor()` inside the model formula
C. Run four separate regressions, one per level
D. Leave it out, since categorical variables can't be used in
   regression

Answer: B

**7.** With a 4-level categorical predictor entered as `factor(x)`,
how many dummy-variable coefficients does R estimate for it?
A. 4
B. 3
C. 1
D. 0, since R can't use categorical predictors directly

Answer: B

**8.** Which assumption of multiple linear regression is checked
primarily by the study design itself, rather than by a plot or
statistic computed from the data?
A. Linearity
B. Normality of residuals
C. Independence of residuals
D. Homogeneity of variance

Answer: C
