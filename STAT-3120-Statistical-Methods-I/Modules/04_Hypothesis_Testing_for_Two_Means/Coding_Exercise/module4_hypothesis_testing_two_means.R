# Module 4: Hypothesis Testing for Two Means
# STAT 3120, Statistical Methods I
#
# Code adapted directly from the module's lecture slides and the
# instructor's own R script (Hypothesis Test 2Mean.R). File paths are
# unchanged (all relative); the examples, numbers, and interpretations
# are otherwise unchanged from the source.

library(readxl)
library(moments)
library(nortest)

# ---------------------------------------------------------------
# DEPENDENT (PAIRED) SAMPLES T-TEST
# ---------------------------------------------------------------

## Example: tutoring program, exam scores before/after, n = 226
## H0: mu_diff = 0   Ha: mu_diff != 0, alpha = .05

exam <- read.csv("Exam.csv")  # swap this path for a different dataset

cat("Exam 1 / Exam 2 summary\n")
print(summary(exam[, c("exam1", "exam2")]))
cat("Exam 1 sd:", sd(exam$exam1, na.rm = TRUE), " Exam 2 sd:", sd(exam$exam2, na.rm = TRUE), "\n")

exam$examdiff <- exam$exam2 - exam$exam1  # paired difference; the normality checks below run on this

cat("Exam score differences: normality checks\n")
print(shapiro.test(exam$examdiff))
print(ad.test(exam$examdiff))
print(lillie.test(exam$examdiff))
cat("Skewness:", skewness(exam$examdiff, na.rm = TRUE), " Kurtosis:", kurtosis(exam$examdiff, na.rm = TRUE), "\n")
cat("n =", sum(!is.na(exam$examdiff)), "\n")
cat("Outliers:\n")
print(boxplot.stats(exam$examdiff)$out)

cat("Paired t-test, Exam 2 vs. Exam 1\n")
# paired = TRUE because exam1/exam2 are the same 226 students twice
print(t.test(x = exam$exam2, y = exam$exam1, paired = TRUE, alternative = "two.sided", conf.level = 0.95))

# ---------------------------------------------------------------
# INDEPENDENT SAMPLES T-TEST
# ---------------------------------------------------------------

## Example: cardiovascular exercise program vs. control, resting heart
## rate (posthr), n = 106
## H0: mu_exercise - mu_control = 0   Ha: mu_exercise - mu_control != 0

stest <- read.csv("stresstest.csv")  # swap this path for a different dataset

cat("Post-intervention heart rate, summary by group\n")
print(aggregate(posthr ~ exercise, data = stest, FUN = function(x) c(
  n = length(x), mean = mean(x, na.rm = TRUE), sd = sd(x, na.rm = TRUE),
  min = min(x, na.rm = TRUE), median = median(x, na.rm = TRUE), max = max(x, na.rm = TRUE)
)))

exercise_group <- subset(stest, exercise == 1)
control_group <- subset(stest, exercise == 0)

cat("Normality checks, posthr by group\n")
print(shapiro.test(exercise_group$posthr))
print(shapiro.test(control_group$posthr))
print(ad.test(exercise_group$posthr))
print(ad.test(control_group$posthr))
print(lillie.test(exercise_group$posthr))
print(lillie.test(control_group$posthr))
cat("Skewness/kurtosis, exercise group:", skewness(exercise_group$posthr, na.rm = TRUE), "/", kurtosis(exercise_group$posthr, na.rm = TRUE), "\n")
cat("Skewness/kurtosis, control group:", skewness(control_group$posthr, na.rm = TRUE), "/", kurtosis(control_group$posthr, na.rm = TRUE), "\n")
cat("n, exercise group:", sum(!is.na(exercise_group$posthr)), " n, control group:", sum(!is.na(control_group$posthr)), "\n")
cat("Outliers, exercise group:\n")
print(boxplot.stats(exercise_group$posthr)$out)
cat("Outliers, control group:\n")
print(boxplot.stats(control_group$posthr)$out)

cat("Equality of variance, posthr by group\n")
print(var.test(posthr ~ exercise, data = stest))  # decides which t.test below to trust

cat("Pooled t-test (equal variances), one-sided: exercise < control\n")
print(t.test(posthr ~ exercise, data = stest, var.equal = TRUE, alternative = "greater", conf.level = 0.95))  # use if var.test does not reject equal variances

cat("Satterthwaite t-test (unequal variances), one-sided: exercise < control\n")
print(t.test(posthr ~ exercise, data = stest, var.equal = FALSE, alternative = "greater", conf.level = 0.95))  # use if var.test rejects equal variances

# ---------------------------------------------------------------
# IN-CLASS ACTIVITY SOLUTIONS
# ---------------------------------------------------------------

## Activity 1: paired samples, heart rate before/after, full sample (n = 106)
## H0: mu_diff = 0   Ha: mu_diff != 0, alpha = .05

cat("Heart rate before/after, full sample: normality checks\n")
hr_diff <- stest$posthr - stest$prehr
print(shapiro.test(hr_diff))
cat("Skewness/kurtosis:", skewness(hr_diff, na.rm = TRUE), "/", kurtosis(hr_diff, na.rm = TRUE), "\n")
cat("n =", sum(!is.na(hr_diff)), "\n")
cat("Outliers:\n")
print(boxplot.stats(hr_diff)$out)

cat("Mean pre/post heart rate:", mean(stest$prehr, na.rm = TRUE), "/", mean(stest$posthr, na.rm = TRUE), "\n")
cat("Paired t-test, post vs. pre heart rate, full sample\n")
# paired = TRUE because prehr/posthr are the same people before and after
print(t.test(x = stest$posthr, y = stest$prehr, paired = TRUE, alternative = "two.sided", conf.level = 0.95))

## Activity 2: independent samples, hsb2 math score by school type
## (schtyp: 1 = public, 2 = private), n = 200
## H0: mu_public - mu_private = 0   Ha: mu_public - mu_private != 0, alpha = .05

hsb2 <- read_excel("hsb2.xls")  # swap this path for a different dataset

cat("hsb2 math score, summary by school type\n")
print(by(hsb2$math, hsb2$schtyp, summary))

public_g <- subset(hsb2, schtyp == 1)
private_g <- subset(hsb2, schtyp == 2)

cat("Normality checks, math score by school type\n")
print(shapiro.test(public_g$math))
print(shapiro.test(private_g$math))
cat("n, public:", nrow(public_g), " n, private:", nrow(private_g), "\n")

cat("Equality of variance, math score by school type\n")
print(var.test(math ~ schtyp, data = hsb2))

cat("Pooled t-test (equal variances), math score by school type\n")
print(t.test(math ~ schtyp, data = hsb2, var.equal = TRUE, alternative = "two.sided", conf.level = 0.95))

cat("Satterthwaite t-test (unequal variances), math score by school type\n")
print(t.test(math ~ schtyp, data = hsb2, var.equal = FALSE, alternative = "two.sided", conf.level = 0.95))
