# Module 3: Introduction to Hypothesis Testing
# STAT 3120, Statistical Methods I
#
# Code adapted directly from the module's lecture slides and the
# instructor's own R scripts (Hypothesis Testing 1Prop.R, HypoTest
# 1Mean.R). File paths are changed to relative paths so the script
# runs from this folder; the examples, numbers, and interpretations
# are otherwise unchanged from the source.

library(readxl)
library(moments)
library(nortest)

# ---------------------------------------------------------------
# HYPOTHESIS TEST FOR ONE PROPORTION
# ---------------------------------------------------------------

## Example 1: CHEM 1211 fail rate vs. the university-wide claim of 8%
## H0: p = 0.08   Ha: p > 0.08, alpha = .05

x_fails <- 21
n_total <- 240
p_null <- 0.08

cat("CHEM 1211 fail rate, one-sided test against p0 = .08\n")
# alternative = "greater" tests Ha: p > p_null (one-sided, matches the slide);
# use "less" or "two.sided" for a different Ha
print(prop.test(x = x_fails, n = n_total, p = p_null, alternative = "greater", correct = FALSE))

# ---------------------------------------------------------------
# HYPOTHESIS TEST FOR TWO PROPORTIONS
# ---------------------------------------------------------------

## Example 2: defect rate, two machines
## H0: p1 - p2 = 0   Ha: p1 - p2 != 0

defects <- c(32, 24)
samples <- c(700, 300)

cat("Machine defect rates, two-sided test\n")
print(prop.test(x = defects, n = samples, alternative = "two.sided", correct = FALSE))

## Example 3: oat bran vs. wheat bran, triglyceride improvement
## H0: p1 - p2 = 0   Ha: p1 - p2 != 0, alpha = .01

n1 <- 50; x1 <- 30  # oat bran:   n = 50, p = .60
n2 <- 80; x2 <- 20  # wheat bran: n = 80, p = .25

cat("Oat bran vs. wheat bran, two-sided test, alpha = .01\n")
print(prop.test(x = c(x1, x2), n = c(n1, n2), alternative = "two.sided", conf.level = 0.99, correct = FALSE))

## Example 4: DCCT dataset, proportion with BMI12 <= 25.0, by therapy group
## H0: p_STD - p_EXP = 0   Ha: p_STD - p_EXP != 0, alpha = .10

dcct <- read_excel("DCCT.xlsx")  # swap this path for a different dataset
dcct$bmi_cat <- ifelse(dcct$BMI12 <= 25.0, 1, ifelse(dcct$BMI12 > 25.0, 0, NA))  # 1 = at/under 25, 0 = over 25

cat("BMI12 <= 25.0, summary\n")
print(summary(dcct$BMI12))
cat("BMI12 <= 25.0, counts by group\n")
print(table(dcct$GROUP, dcct$bmi_cat, useNA = "ifany"))

successes <- table(dcct$GROUP, dcct$bmi_cat)[, "1"]
totals <- table(dcct$GROUP)

cat("Proportion with BMI12 <= 25.0, by therapy group, two-sided test, alpha = .10\n")
print(prop.test(x = successes, n = totals, alternative = "two.sided", conf.level = 0.90, correct = FALSE))

# ---------------------------------------------------------------
# HYPOTHESIS TEST FOR ONE MEAN
# ---------------------------------------------------------------

## Example 1: SAT scores, aggregated data
## H0: mu = 1060   Ha: mu != 1060

mu <- 1060    # hypothesized (null) mean
xbar <- 1050  # sample mean
s <- 177      # sample standard deviation
n <- 396      # sample size

df <- n - 1
ts <- (xbar - mu) / (s / sqrt(n))     # t test statistic: (sample mean - null mean) / standard error
Pvalue2 <- 2 * (1 - pt(abs(ts), df))  # two-tailed p-value (use for Ha: mu != mu0)
Pvalue1 <- 1 - pt(abs(ts), df)        # one-tailed p-value (use for Ha: mu > mu0 or mu < mu0)

cat("SAT score one-sample t-test (aggregated)\n")
cat("t statistic =", ts, " df =", df, " 2-tailed p =", Pvalue2, " 1-tailed p =", Pvalue1, "\n")

## Example 2: UC Davis undergraduate GPA vs. the national average (3.1)
## H0: mu = 3.1   Ha: mu != 3.1, alpha = .05

ucd <- read.csv("UCDavis2.csv")  # swap this path for a different dataset
gpa <- na.omit(ucd$GPA)  # change the column name to test a different variable

summary_stats <- data.frame(
  N = length(gpa),
  Mean = mean(gpa),
  Std_Deviation = sd(gpa),
  Variance = var(gpa),
  Skewness = skewness(gpa),
  Kurtosis = kurtosis(gpa),
  Std_Error_Mean = sd(gpa) / sqrt(length(gpa))
)
cat("UC Davis GPA, descriptive statistics\n")
print(summary_stats)

cat("UC Davis GPA, normality checks\n")
print(shapiro.test(gpa))
print(lillie.test(gpa))
print(ad.test(gpa))
print(cvm.test(gpa))

cat("UC Davis GPA vs. mu0 = 3.1\n")
# mu = the hypothesized value to test against; alternative/conf.level as above
print(t.test(gpa, mu = 3.10, alternative = "two.sided", conf.level = 0.95))

# ---------------------------------------------------------------
# IN-CLASS ACTIVITY SOLUTIONS
# ---------------------------------------------------------------
# Exercise programs: 1 = walking, 2 = reading, 3 = cycling.
# 'satisfied' = 1 if satisfied with weight loss, 0 otherwise. alpha = .05.

exercise <- readxl::read_excel("exercise.xlsx")

## Q1: one-sample proportion test, program 3 (cycling), H0: p = 0.50

prog3 <- subset(exercise, prog == 3)
n3 <- nrow(prog3)
x3 <- sum(prog3$satisfied == 1)

cat("Program 3 (cycling): n =", n3, " satisfied =", x3, "\n")
cat("One-sample proportion test, program 3, H0: p = .50\n")
print(prop.test(x = x3, n = n3, p = 0.50, alternative = "two.sided", correct = FALSE))

## Q2: two-sample proportion test, program 1 (walking) vs. program 3 (cycling)

prog1 <- subset(exercise, prog == 1)
n1e <- nrow(prog1)
x1e <- sum(prog1$satisfied == 1)

cat("Program 1 (walking): n =", n1e, " satisfied =", x1e, "\n")
cat("Two-sample proportion test, program 1 vs. program 3\n")
print(prop.test(x = c(x1e, x3), n = c(n1e, n3), alternative = "two.sided", correct = FALSE))
