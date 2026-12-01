# Module 5: Correlation and Regression
# STAT 3120, Statistical Methods I
#
# Code adapted directly from the module's lecture slides and the
# instructor's own R/Rmd scripts (Correlation Examples.R, Regression
# Examples.Rmd, MLR with Cat variables.Rmd). File paths are relative so
# the script runs from this folder; the examples, numbers, and
# interpretations are otherwise unchanged from the source.

library(readxl)
library(dplyr)
library(moments)
library(nortest)
library(car)

# ---------------------------------------------------------------
# CORRELATION
# ---------------------------------------------------------------

hsb2 <- read_excel("hsb2.xls")  # swap this path for a different dataset
dcct <- read_excel("DCCT.xlsx")

cat("Correlation between Math and Science\n")
print(cor(hsb2[, c("math", "science")], use = "complete.obs", method = "pearson"))

cat("Correlation test between Math and Science\n")
print(cor.test(hsb2$math, hsb2$science, method = "pearson"))

cat("Correlation matrix: Math, Science, Writing, Reading\n")
print(cor(hsb2[, c("math", "science", "write", "read")], use = "complete.obs", method = "pearson"))

diabetes_vars <- dcct[, c("BMI00", "CHOL00", "LDL00", "HDL00", "TRIG00", "SBP00", "DBP00", "INSULN00", "HBA1C00")]
cat("Correlation matrix: baseline diabetes variables\n")
print(cor(diabetes_vars, use = "complete.obs", method = "pearson"))

cat("Correlation matrix: BMI, SBP, DBP\n")
print(cor(dcct[, c("BMI00", "SBP00", "DBP00")], use = "complete.obs", method = "pearson"))

# ---------------------------------------------------------------
# SIMPLE LINEAR REGRESSION: hsb2, math ~ science
# ---------------------------------------------------------------

model_slr <- lm(math ~ science, data = hsb2)  # DV ~ IV; swap variable names to fit a different SLR
cat("SLR: math ~ science\n")
print(summary(model_slr))

cat("95% CI for SLR coefficients\n")
print(confint(model_slr, level = 0.95))

# ---------------------------------------------------------------
# LINEAR REGRESSION WITH TWO PREDICTORS: math ~ science + write
# ---------------------------------------------------------------

model_two <- lm(math ~ science + write, data = hsb2)  # DV ~ IV1 + IV2
cat("Regression with two predictors: math ~ science + write\n")
print(summary(model_two))

cat("Variance inflation factors\n")
print(vif(model_two))  # VIF above 10 (some use 5) flags a multicollinearity problem

# ---------------------------------------------------------------
# CRIME DATASET
# ---------------------------------------------------------------

crime <- read_excel("crime.xlsx")  # swap this path for a different dataset

cat("Correlation: crime, poverty, pctmetro\n")
print(cor(crime[, c("crime", "poverty", "pctmetro")], use = "complete.obs", method = "pearson"))

cat("Correlation tests\n")
print(cor.test(crime$crime, crime$poverty, method = "pearson"))
print(cor.test(crime$crime, crime$pctmetro, method = "pearson"))
print(cor.test(crime$poverty, crime$pctmetro, method = "pearson"))

cat("Regression 1: crime ~ poverty\n")
print(summary(lm(crime ~ poverty, data = crime)))

cat("Regression 2: poverty ~ pctmetro\n")
print(summary(lm(poverty ~ pctmetro, data = crime)))

cat("Regression 3: crime ~ pctmetro\n")
model_crime_pctmetro <- lm(crime ~ pctmetro, data = crime)
print(summary(model_crime_pctmetro))

# rstudent() gives studentized deleted residuals, used below to check
# normality and (in the MLR section) to flag outliers
stdres_SLR <- crime %>%
  mutate(predict = predict(model_crime_pctmetro), resids = rstudent(model_crime_pctmetro))

cat("Normality of studentized residuals (crime ~ pctmetro)\n")
print(shapiro.test(stdres_SLR$resids))
print(ad.test(stdres_SLR$resids))
print(lillie.test(stdres_SLR$resids))

# ---------------------------------------------------------------
# MULTIPLE LINEAR REGRESSION: crime ~ pctmetro + poverty
# ---------------------------------------------------------------

crime_summary <- data.frame(
  Variable = c("Crime", "Percent Metropolitan", "Poverty"),
  N = c(sum(!is.na(crime$crime)), sum(!is.na(crime$pctmetro)), sum(!is.na(crime$poverty))),
  Mean = c(mean(crime$crime, na.rm = TRUE), mean(crime$pctmetro, na.rm = TRUE), mean(crime$poverty, na.rm = TRUE)),
  Median = c(median(crime$crime, na.rm = TRUE), median(crime$pctmetro, na.rm = TRUE), median(crime$poverty, na.rm = TRUE)),
  SD = c(sd(crime$crime, na.rm = TRUE), sd(crime$pctmetro, na.rm = TRUE), sd(crime$poverty, na.rm = TRUE)),
  Minimum = c(min(crime$crime, na.rm = TRUE), min(crime$pctmetro, na.rm = TRUE), min(crime$poverty, na.rm = TRUE)),
  Maximum = c(max(crime$crime, na.rm = TRUE), max(crime$pctmetro, na.rm = TRUE), max(crime$poverty, na.rm = TRUE))
)
cat("Descriptive statistics: crime, pctmetro, poverty\n")
print(crime_summary)

model_mlr <- lm(crime ~ pctmetro + poverty, data = crime)
cat("MLR: crime ~ pctmetro + poverty\n")
print(summary(model_mlr))

cat("95% CI for MLR coefficients\n")
print(confint(model_mlr, level = 0.95))

model_mlr_standardized <- lm(scale(crime) ~ scale(pctmetro) + scale(poverty), data = crime)  # scale() standardizes each variable so coefficients are comparable across predictors
cat("Standardized MLR coefficients\n")
print(summary(model_mlr_standardized))

cat("Variance inflation factors (MLR)\n")
print(vif(model_mlr))

stdres <- crime %>%
  mutate(predict = predict(model_mlr), resids = rstudent(model_mlr))

cat("Outliers: |studentized residual| >= 3\n")  # the usual outlier cutoff; change the 3 below to try a different threshold
outliers <- stdres %>% filter(abs(resids) >= 3) %>% select(sid, crime, pctmetro, poverty, resids)
print(outliers)

cat("Normality of residuals (MLR)\n")
print(shapiro.test(stdres$resids))
print(ad.test(stdres$resids))
print(lillie.test(stdres$resids))
cat("Skewness:", skewness(stdres$resids, na.rm = TRUE), " Kurtosis:", kurtosis(stdres$resids, na.rm = TRUE), "\n")

cat("Rerun MLR after removing observation 51\n")
stdres_rem <- stdres %>% filter(abs(resids) < 3.0)
model_mlr_rem <- lm(crime ~ pctmetro + poverty, data = stdres_rem)
print(summary(model_mlr_rem))
print(confint(model_mlr_rem, level = 0.95))

stdres_rem <- stdres_rem %>%
  mutate(predict = predict(model_mlr_rem), resids = rstudent(model_mlr_rem))

cat("Normality of residuals after removing observation 51\n")
print(shapiro.test(stdres_rem$resids))
print(ad.test(stdres_rem$resids))
print(lillie.test(stdres_rem$resids))
cat("Skewness:", skewness(stdres_rem$resids, na.rm = TRUE), " Kurtosis:", kurtosis(stdres_rem$resids, na.rm = TRUE), "\n")

# ---------------------------------------------------------------
# MLR WITH A CATEGORICAL PREDICTOR: bodyfat
# ---------------------------------------------------------------

bodyfat <- read_excel("Bodyfat.xlsx")

cat("MLR: BODYFAT ~ ABDOMEN + above38\n")
mlr_bf <- lm(BODYFAT ~ ABDOMEN + above38, data = bodyfat)
print(summary(mlr_bf))

cat("Test of H0: above38 coefficient = 0\n")
# tests whether this one coefficient is significantly different from 0;
# edit the string to test a different coefficient or a different value
print(linearHypothesis(mlr_bf, c("above38 = 0")))

cat("MLR: BODYFAT ~ ABDOMEN + above38 + factor(EDUCATION)\n")
mlr_bf_edu <- lm(BODYFAT ~ ABDOMEN + above38 + factor(EDUCATION), data = bodyfat)
print(summary(mlr_bf_edu))

# ---------------------------------------------------------------
# MLR WITH A CATEGORICAL PREDICTOR (3+ LEVELS, DUMMY CODING): hsb2 prog
# ---------------------------------------------------------------

# prog has 3 levels, so it takes 2 dummy variables (prog == 1 is the reference level)
hsb2$dummy1 <- ifelse(hsb2$prog == 2, 1, 0)
hsb2$dummy2 <- ifelse(hsb2$prog == 3, 1, 0)
cat("First rows: id, prog, dummy1, dummy2\n")
print(head(as.data.frame(hsb2[, c("id", "prog", "dummy1", "dummy2")])))

cat("MLR: math ~ read + factor(prog)\n")
mlr_dummy <- lm(math ~ read + factor(prog), data = hsb2)
print(summary(mlr_dummy))

# ---------------------------------------------------------------
# IN-CLASS ACTIVITY SOLUTIONS: Red wine dataset, MLR
# ---------------------------------------------------------------
# DV: pH. IVs: fixed_acidity, density, alcohol, citric_acid, sulphates,
# residual_sugar, chlorides, free_sulfur_dioxide. alpha = .05.

red <- read.csv("red.csv")  # swap this path for a different dataset

cat("Descriptive statistics: red wine variables\n")
print(summary(red[, c("pH", "fixed_acidity", "volatile_acidity", "citric_acid",
                       "residual_sugar", "chlorides", "free_sulfur_dioxide",
                       "total_sulfur_dioxide", "density", "sulphates", "alcohol")]))

cat("Correlation matrix (descriptive): pH, fixed_acidity, density\n")
print(cor(red[, c("pH", "fixed_acidity", "density")], use = "complete.obs"))

cat("Correlation matrix (descriptive): pH, density, sulphates, alcohol, quality\n")
print(cor(red[, c("pH", "density", "sulphates", "alcohol", "quality")], use = "complete.obs"))

model_red <- lm(pH ~ fixed_acidity + density + alcohol + citric_acid + sulphates +
                   residual_sugar + chlorides + free_sulfur_dioxide, data = red)
cat("MLR: pH ~ fixed_acidity + density + alcohol + citric_acid + sulphates + residual_sugar + chlorides + free_sulfur_dioxide\n")
print(summary(model_red))

cat("Variance inflation factors (red wine MLR)\n")
print(vif(model_red))

stdres_red <- red %>%
  mutate(predict = predict(model_red), resids = rstudent(model_red))

cat("Outliers: |studentized residual| >= 3\n")  # the usual cutoff
print(nrow(stdres_red %>% filter(abs(resids) >= 3)))
cat("Outliers: |studentized residual| >= 5\n")  # a stricter cutoff, used below to decide what to remove and rerun
print(stdres_red %>% filter(abs(resids) >= 5) %>% select(id, pH, resids))

cat("Normality of residuals (red wine MLR)\n")
print(shapiro.test(stdres_red$resids))
print(ad.test(stdres_red$resids))
print(lillie.test(stdres_red$resids))
cat("Skewness:", skewness(stdres_red$resids, na.rm = TRUE), " Kurtosis:", kurtosis(stdres_red$resids, na.rm = TRUE), "\n")

cat("Rerun after removing the largest outlier (|studentized residual| >= 5)\n")
red_rem <- stdres_red %>% filter(abs(resids) < 5)
model_red_rem <- lm(pH ~ fixed_acidity + density + alcohol + citric_acid + sulphates +
                       residual_sugar + chlorides + free_sulfur_dioxide, data = red_rem)
print(summary(model_red_rem))
print(vif(model_red_rem))
