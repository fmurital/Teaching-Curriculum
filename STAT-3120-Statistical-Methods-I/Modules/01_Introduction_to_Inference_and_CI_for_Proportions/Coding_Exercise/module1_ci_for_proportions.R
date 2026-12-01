# Module 1: Confidence Intervals for Proportions
# STAT 3120, Statistical Methods I
#
# Code adapted directly from the module's lecture slides (Confidence
# Interval for 1-Sample Proportions.pptx and Confidence Interval for
# Differnce in 2-Sample Proportions.pptx). File paths below are changed
# to relative paths so the script runs from this folder; the examples,
# numbers, and interpretations are unchanged from the slides.

library(readxl)

# ---------------------------------------------------------------
# 1-SAMPLE PROPORTION
# ---------------------------------------------------------------

## R Example 1: CI for a proportion using aggregated data
## Underage drinking rate among freshmen: n = 500, p_hat = .35

drink <- data.frame(
  p_hat = 0.35,
  CV = 1.96,
  n = 500
)

# CV * SE is the margin of error; SE = sqrt(p_hat*(1-p_hat)/n).
# Swap CV for a different confidence level (1.645 = 90%, 2.576 = 99%).
drink1 <- transform(
  drink,
  CI95_LB = p_hat - (CV * sqrt((p_hat * (1 - p_hat)) / n)),
  CI95_UB = p_hat + (CV * sqrt((p_hat * (1 - p_hat)) / n))
)

print(drink1)

## R Example 2: CI for a proportion using the hsb2 dataset
## Claim: 50% of students score 60+ on their math midterm (out of 80)

hsb2 <- read_excel("hsb2.xls")  # swap this path for a different dataset
summary(hsb2)

hsb2$mathscore <- ifelse(hsb2$math >= 60, 1, 0)  # 1 = success (score >= 60), 0 = failure

successes <- sum(hsb2$mathscore == 1)
n <- nrow(hsb2)

cat("Math Scores 60 or Greater: 95% CI\n")
# exact (Clopper-Pearson) CI for one proportion; p = the claimed/null
# proportion to test against, conf.level = the confidence level
binom.test(x = successes, n = n, p = 0.5, conf.level = 0.95)

# ---------------------------------------------------------------
# 2-SAMPLE PROPORTIONS (DIFFERENCE)
# ---------------------------------------------------------------

## R Example 1: CI for a difference in 2 proportions, aggregated data
## Wrinkled skin around the eyes: smokers vs. non-smokers

wrinkles <- data.frame(
  p1 = 0.63, p2 = 0.42, CV = 1.96, n1 = 150, n2 = 250
)

wrinkles1 <- within(wrinkles, {
  diff <- p1 - p2            # point estimate of the difference
  p1SE <- sqrt((p1 * (1 - p1)) / n1)
  p2SE <- sqrt((p2 * (1 - p2)) / n2)
  SED <- sqrt((p1SE ^ 2) + (p2SE ^ 2))  # standard error of the difference

  CI95_LB <- diff - (CV * SED)
  CI95_UB <- diff + (CV * SED)
})

print(wrinkles1)

## R Example 2: CI for a difference in 2 proportions using a real dataset
## Diabetic vs. non-diabetic individuals: proportion with high cholesterol
## (diabetes.csv; "diabetic" = Diabetes_012 > 0, pre-diabetes or diabetes)

diabetes <- read.csv("diabetes.csv")  # swap this path for a different dataset
diabetes$diabetic <- ifelse(diabetes$Diabetes_012 > 0, 1, 0)  # 1 = pre-diabetic or diabetic, 0 = not

contingency_table <- table(diabetes$diabetic, diabetes$HighChol)
print(contingency_table)

successes <- contingency_table[, 2]
totals <- rowSums(contingency_table)
# correct = FALSE matches the no-continuity-correction formula from the
# slides; conf.level is the only thing that changes across the 3 calls below
prop.test(x = successes, n = totals, conf.level = 0.99, correct = FALSE)
prop.test(x = successes, n = totals, conf.level = 0.95, correct = FALSE)
prop.test(x = successes, n = totals, conf.level = 0.90, correct = FALSE)

# ---------------------------------------------------------------
# IN-CLASS ACTIVITY SOLUTIONS
# ---------------------------------------------------------------

## Activity 1: Campus Climate Survey (1-sample proportion)
## Fall 2022 KSU survey: n = 3,500, 2,485 reported a positive experience

p_hat <- 2485 / 3500
n <- 3500
for (cl in c(0.90, 0.95, 0.99)) {
  cv <- qnorm(1 - (1 - cl) / 2)  # two-sided critical value for this confidence level
  se <- sqrt(p_hat * (1 - p_hat) / n)
  cat(sprintf(
    "Campus climate CL=%.2f: (%.4f, %.4f)\n",
    cl, p_hat - cv * se, p_hat + cv * se
  ))
}

## Activity 2: hsb2, female students, science score >= 52, claim p = .55

female <- subset(hsb2, female == 1)
female$sci52 <- ifelse(female$science >= 52, 1, 0)
succ <- sum(female$sci52 == 1)
n <- nrow(female)
cat("Female science >= 52: n =", n, "successes =", succ, "\n")
for (cl in c(0.90, 0.95, 0.99)) {
  print(binom.test(x = succ, n = n, p = 0.55, conf.level = cl)$conf.int)
}
