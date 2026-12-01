# Module 2: Confidence Intervals for Means
# STAT 3120, Statistical Methods I
#
# Code adapted directly from the module's lecture slides and the
# instructor's own R scripts (One Mean CI.R, Paired Differences CI.R,
# Independent Samples CI.R, In-Class Paired Diff.R). File paths are
# changed to relative paths so the script runs from this folder, and
# random subsampling is seeded for a reproducible run; the examples,
# numbers, and interpretations are otherwise unchanged from the source.

library(readxl)
library(dplyr)
library(moments)
library(nortest)

# ---------------------------------------------------------------
# ONE POPULATION MEAN
# ---------------------------------------------------------------

## Example 1: CI for a mean using aggregated data, sigma known
## SAT prep course: n = 160, mean = 455, sigma = 100

CI_SAT <- data.frame(n = 160, mean = 455, sigma = 100, z = 1.96)

CI_SAT <- within(CI_SAT, {
  se <- sigma / sqrt(n)
  lower <- mean - z * se
  upper <- mean + z * se
})

print(CI_SAT)

## Example 2: CI for a mean using aggregated data, sigma unknown (t-dist)
## Depression inventory score: n = 30, mean = 65, s = 5.5, alpha = .01

depression <- data.frame(n = 30, mean = 65, s = 5.5, alpha = 0.01)

depression <- within(depression, {
  df <- n - 1
  se <- s / sqrt(n)
  tcrit <- qt(1 - alpha / 2, df)
  lower <- mean - tcrit * se
  upper <- mean + tcrit * se
})

print(depression)

## Example 3: CI for a mean using the DCCT dataset, sigma unknown
## Diastolic blood pressure at baseline (DBP00), full sample and subsamples

dcct <- read_excel("DCCT.xlsx")

cat("98% CI for Diastolic Blood Pressure, n = 1130\n")
print(t.test(dcct$DBP00, conf.level = 0.98))

set.seed(3120)  # fixed seed so slice_sample() draws the same rows every run; change n below for a different sample size
dcctSRS22 <- dcct %>% slice_sample(n = 22)
cat("98% CI for Diastolic Blood Pressure, n = 22\n")
print(t.test(dcctSRS22$DBP00, conf.level = 0.98))

set.seed(3120)
dcctSRS197 <- dcct %>% slice_sample(n = 197)
cat("98% CI for Diastolic Blood Pressure, n = 197\n")
print(t.test(dcctSRS197$DBP00, conf.level = 0.98))

set.seed(3120)
dcctSRS524 <- dcct %>% slice_sample(n = 524)
cat("98% CI for Diastolic Blood Pressure, n = 524\n")
print(t.test(dcctSRS524$DBP00, conf.level = 0.98))

# ---------------------------------------------------------------
# PAIRED DIFFERENCES (DEPENDENT SAMPLES)
# ---------------------------------------------------------------

## Example 1: diastolic blood pressure at baseline vs. 3 years

cat("99% CI for the Difference in Diastolic Blood Pressure, n = 1130\n")
print(t.test(x = dcct$DBP00, y = dcct$DBP12, paired = TRUE, conf.level = 0.99))

dcct_sorted <- dcct[order(dcct$GROUP), ]

cat("99% CI for the Difference in Diastolic Blood Pressure, by group\n")
print(by(
  data = dcct_sorted,
  INDICES = dcct_sorted$GROUP,
  FUN = function(subset) {
    t.test(x = subset$DBP00, y = subset$DBP12, paired = TRUE, conf.level = 0.99)
  }
))

## Example 2a: cholesterol at baseline vs. 3 years

cat("Cholesterol summary (baseline, 3 years)\n")
print(summary(dcct[c("CHOL00", "CHOL12")]))

cat("95% CI for the Difference in Cholesterol\n")
print(t.test(x = dcct$CHOL12, y = dcct$CHOL00, paired = TRUE, conf.level = 0.95))

## Example 2b: cholesterol paired difference, by group, with normality checks

cat("Cholesterol summary by group\n")
print(by(data = dcct_sorted[c("CHOL00", "CHOL12")], INDICES = dcct_sorted$GROUP, FUN = summary))

cat("CHOL00 skewness/kurtosis:", skewness(dcct$CHOL00, na.rm = TRUE), "/", kurtosis(dcct$CHOL00, na.rm = TRUE), "\n")
cat("CHOL12 skewness/kurtosis:", skewness(dcct$CHOL12, na.rm = TRUE), "/", kurtosis(dcct$CHOL12, na.rm = TRUE), "\n")

cat("95% CI for the Difference in Cholesterol, by group\n")
print(by(
  data = dcct_sorted,
  INDICES = dcct_sorted$GROUP,
  FUN = function(subset) {
    t.test(x = subset$CHOL12, y = subset$CHOL00, paired = TRUE, conf.level = 0.95)
  }
))

# ---------------------------------------------------------------
# INDEPENDENT SAMPLES (2 INDEPENDENT MEANS)
# ---------------------------------------------------------------

## Example: BMI at 2 years (BMI08), intensive vs. standard therapy

dcct_sorted <- dcct[order(dcct$GROUP), ]

cat("BMI08 summary by group\n")
print(by(data = dcct_sorted$BMI08, INDICES = dcct_sorted$GROUP, FUN = summary))
cat("BMI08 Shapiro-Wilk normality test by group\n")
print(by(data = dcct_sorted$BMI08, INDICES = dcct_sorted$GROUP, FUN = function(x) shapiro.test(x)))

cat("Equality of variance test, BMI08 by group\n")
print(var.test(BMI08 ~ GROUP, data = dcct_sorted))  # decides which t.test below to trust

cat("95% CI for the difference in mean BMI08, unequal variance (Satterthwaite)\n")
print(t.test(BMI08 ~ GROUP, data = dcct_sorted, conf.level = 0.95, var.equal = FALSE))  # use if var.test rejects equal variances

cat("95% CI for the difference in mean BMI08, pooled variance\n")
print(t.test(BMI08 ~ GROUP, data = dcct_sorted, conf.level = 0.95, var.equal = TRUE))  # use if var.test does not reject

# ---------------------------------------------------------------
# IN-CLASS ACTIVITY SOLUTIONS
# ---------------------------------------------------------------

## Activity 1, Part 1: Chevrolet Aveo days-on-lot, sigma known
## n = 50, mean = 54, sigma = 6.0

aveo <- data.frame(n = 50, mean = 54, sigma = 6.0, z = 1.96)
aveo <- within(aveo, {
  se <- sigma / sqrt(n)
  lower <- mean - z * se
  upper <- mean + z * se
})
cat("Chevrolet Aveo 95% CI\n")
print(aveo)

## Activity 1, Part 2: DCCT BMI00, claim mean = 25.0, sigma unknown

cat("BMI00 95% CI, n = 1130\n")
print(t.test(dcct$BMI00, mu = 25.0, conf.level = 0.95))

set.seed(3120)
bmi17 <- dcct %>% slice_sample(n = 17)
cat("BMI00 95% CI, n = 17\n")
print(t.test(bmi17$BMI00, mu = 25.0, conf.level = 0.95))

set.seed(3120)
bmi50 <- dcct %>% slice_sample(n = 50)
cat("BMI00 95% CI, n = 50\n")
print(t.test(bmi50$BMI00, mu = 25.0, conf.level = 0.95))

## Activity 2: HBA1c paired differences, age <= 32, EXP and STD cohorts

data_exp <- subset(dcct, AGE <= 32 & GROUP == "EXP")
data_exp$diff <- data_exp$HBA1C12 - data_exp$HBA1C00

data_std <- subset(dcct, AGE <= 32 & GROUP == "STD")
data_std$diff <- data_std$HBA1C12 - data_std$HBA1C00

cat("EXP cohort (age <= 32): n =", sum(!is.na(data_exp$diff)),
    " skewness =", skewness(data_exp$diff, na.rm = TRUE),
    " kurtosis =", kurtosis(data_exp$diff, na.rm = TRUE), "\n")
print(shapiro.test(data_exp$diff))
print(ad.test(data_exp$diff))
print(lillie.test(data_exp$diff))
cat("EXP outliers:\n")
print(boxplot.stats(data_exp$diff)$out)
cat("EXP mean HBA1c baseline / 3yr:", mean(data_exp$HBA1C00, na.rm = TRUE),
    "/", mean(data_exp$HBA1C12, na.rm = TRUE), "\n")
cat("EXP 99% paired CI (HBA1c, 3yr vs. baseline)\n")
print(t.test(x = data_exp$HBA1C12, y = data_exp$HBA1C00, paired = TRUE, conf.level = 0.99))

cat("STD cohort (age <= 32): n =", sum(!is.na(data_std$diff)),
    " skewness =", skewness(data_std$diff, na.rm = TRUE),
    " kurtosis =", kurtosis(data_std$diff, na.rm = TRUE), "\n")
print(shapiro.test(data_std$diff))
print(ad.test(data_std$diff))
print(lillie.test(data_std$diff))
cat("STD outliers:\n")
print(boxplot.stats(data_std$diff)$out)
cat("STD mean HBA1c baseline / 3yr:", mean(data_std$HBA1C00, na.rm = TRUE),
    "/", mean(data_std$HBA1C12, na.rm = TRUE), "\n")
cat("STD 99% paired CI (HBA1c, 3yr vs. baseline)\n")
print(t.test(x = data_std$HBA1C12, y = data_std$HBA1C00, paired = TRUE, conf.level = 0.99))

cat("Mean improvement, EXP vs. STD (age <= 32):",
    mean(data_exp$diff, na.rm = TRUE), "vs.", mean(data_std$diff, na.rm = TRUE), "\n")

## Activity 3: systolic blood pressure at baseline (SBP00), independent samples

cat("SBP00 summary by group\n")
print(by(data = dcct_sorted$SBP00, INDICES = dcct_sorted$GROUP, FUN = summary))
cat("SBP00 Shapiro-Wilk normality test by group\n")
print(by(data = dcct_sorted$SBP00, INDICES = dcct_sorted$GROUP, FUN = function(x) shapiro.test(x)))

cat("Equality of variance test, SBP00 by group\n")
print(var.test(SBP00 ~ GROUP, data = dcct_sorted))

cat("95% CI for the difference in mean SBP00, unequal variance (Satterthwaite)\n")
print(t.test(SBP00 ~ GROUP, data = dcct_sorted, conf.level = 0.95, var.equal = FALSE))

cat("95% CI for the difference in mean SBP00, pooled variance\n")
print(t.test(SBP00 ~ GROUP, data = dcct_sorted, conf.level = 0.95, var.equal = TRUE))
