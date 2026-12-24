# Module 4: Multiple Linear Regression Review and Multivariate Regression

Week 4. Johnson & Wichern, Ch. 7 (Multivariate Linear Regression Models).

Reviews the multiple linear regression model (matrix form, inference on
individual coefficients, ANOVA decomposition, R-squared/adjusted
R-squared/AIC/BIC, prediction, and the problems of stepwise model
selection) using the Bordeaux wine price regression as a running example,
then extends the model to multivariate multiple regression: several
response variables sharing one set of predictors. Covers the SSCP (sums
of squares and crossproducts) matrices, the four MANOVA-style test
statistics used to decide whether a predictor matters jointly across
responses (Wilks' lambda, Pillai's trace, Hotelling-Lawley trace, Roy's
greatest root), comparing nested multivariate models, and prediction with
a joint confidence ellipse when two responses are correlated.

- `Lecture_Slides/`: built directly against the course's own native
  `Lecture 4 Multiple Linear regression review and Multivariate
  regression.pptx`, reusing its real figures (a 3D regression-plane
  illustration and the multivariate-regression title illustration) and
  its two worked examples (the Bordeaux wine regression, and the mtcars
  multivariate regression `mvmod <- lm(cbind(mpg,disp,hp,wt) ~
  cyl+am+carb)`). Expanded with a Boston-housing visualization bridge, a
  full worked wine-regression walkthrough, a plain-language explanation
  of the MANOVA test statistics, and a complete worked solution to the
  course's own "Multiple and Multivariate in class practice" assignment
  (mpg/hp regressed jointly on cyl, gear, and carb). Every worked number
  was independently verified by computation and then reproduced live in R.
  See `Curriculum_Resources/References/README.md` for full course credit.
- `Coding_Exercise/`: `module4_regression_review.R` (the Boston housing
  visualization bridge, plus the full Bordeaux wine regression: fitting
  and comparing modWine1/modWine2, confidence intervals for coefficients,
  and prediction with both confidence and prediction intervals) and
  `module4_multivariate_regression.R` (the mtcars multivariate regression,
  SSCP matrices, MANOVA via `car::Anova()`, comparing nested multivariate
  models, and the full worked in-class-practice solution including the
  joint Wilks test for `gear` and the 95% prediction confidence ellipse).
  Both were run end to end in RStudio and confirmed to reproduce the
  numbers shown on the slides. `wine.csv` is included for the first
  script; mtcars and the Boston housing data are built into base R and
  the MASS package and need no separate file. Students may use R, Python,
  SAS, or any language they prefer; these scripts show the R version.
