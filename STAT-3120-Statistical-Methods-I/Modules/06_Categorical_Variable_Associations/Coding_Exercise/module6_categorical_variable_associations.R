# Module 6: Categorical Variable Associations
# STAT 3120, Statistical Methods I
#
# Code adapted directly from the module's lecture slides and the
# instructor's own R/Rmd scripts (Chisquare test.Rmd, Cat variables RR
# OR.Rmd) and SAS class code (divorce and breast cancer RR/OR
# examples). File paths are relative so the script runs from this
# folder; the examples, numbers, and interpretations are otherwise
# unchanged from the source.

library(readxl)
library(dplyr)
library(epiR)

# ---------------------------------------------------------------
# CHI-SQUARE TEST OF INDEPENDENCE: Eye color by hair color
# ---------------------------------------------------------------

EyeColor <- data.frame(
  Region = c(1,1,1,1, 1,1,1,1, 1,1,1,1,1, 2,2,2,2, 2,2,2,2,2, 2,2,2,2,2),
  Eyes = c("blue","blue","blue","blue",
           "green","green","green","green",
           "brown","brown","brown","brown","brown",
           "blue","blue","blue","blue","blue",
           "green","green","green","green",
           "brown","brown","brown","brown","brown"),
  Hair = c("fair","red","medium","dark",
           "fair","red","medium","dark",
           "fair","red","medium","dark","black",
           "fair","red","medium","dark","black",
           "fair","red","medium","dark",
           "fair","red","medium","dark","black"),
  Count = c(23,7,24,11, 19,7,18,14, 34,5,41,40,3,
            46,21,44,40,6, 50,31,37,23, 56,42,53,54,13)
)

eye_table <- xtabs(Count ~ Hair + Eyes, data = EyeColor)  # builds the contingency table from the raw counts above
eye_chisq <- chisq.test(eye_table)

cat("Chi-square test of independence: Hair color by Eye color\n")
print(eye_chisq)
cat("Observed counts\n")
print(eye_chisq$observed)
cat("Expected counts\n")
print(eye_chisq$expected)
cat("Cell chi-square contributions\n")
print((eye_chisq$observed - eye_chisq$expected)^2 / eye_chisq$expected)

# ---------------------------------------------------------------
# CHI-SQUARE TEST OF INDEPENDENCE: student2 dataset
# ---------------------------------------------------------------

student2 <- read_excel("student2.xlsx")  # swap this path for a different dataset

cat("Chi-square test: Gender by StatsMajor\n")
gender_statsmajor <- table(student2$gender, student2$StatsMajor)
gender_statsmajor_test <- chisq.test(gender_statsmajor)
print(gender_statsmajor_test)
cat("Expected counts\n")
print(gender_statsmajor_test$expected)

cat("Chi-square test: StatsMajor by Fail\n")
statsmajor_fail <- table(student2$StatsMajor, student2$Fail)
statsmajor_fail_test <- chisq.test(statsmajor_fail)
print(statsmajor_fail_test)
cat("Expected counts\n")
print(statsmajor_fail_test$expected)
cat("Two expected counts are below 5 - cross-check with Fisher's exact test\n")
print(fisher.test(statsmajor_fail))

cat("Chi-square test: class (Freshman vs. Senior) by StatsMajor\n")
statmajor <- student2 %>% filter(class != "Junior", class != "Sophomor")
class_statsmajor <- table(statmajor$class, statmajor$StatsMajor)
class_statsmajor_test <- chisq.test(class_statsmajor)
print(class_statsmajor_test)
cat("n =", sum(class_statsmajor), "\n")
cat("Expected counts\n")
print(class_statsmajor_test$expected)

# ---------------------------------------------------------------
# CHI-SQUARE GOODNESS-OF-FIT TEST: favorite color
# ---------------------------------------------------------------

favecolors <- data.frame(
  favecolor = c("blue","green","yellow","orange","red","purple","black","white","brown","pink"),
  count = c(34,12,22,21,18,15,56,36,14,6)
)

cat("Chi-square goodness-of-fit: favorite color, equal proportions (.10 each)\n")
# p = the hypothesized proportion for each category, in the same order as
# the counts; it must have one value per category and sum to 1
print(chisq.test(x = favecolors$count, p = rep(0.1, 10)))

# ---------------------------------------------------------------
# CHI-SQUARE GOODNESS-OF-FIT TEST: student store use by year
# ---------------------------------------------------------------

stustore <- read_excel("StudentStore.xlsx")
year_counts <- table(stustore$YEAR)

cat("Student store use by year: observed counts\n")
print(year_counts)

cat("Chi-square goodness-of-fit: equal proportions (.25 each)\n")
print(chisq.test(x = year_counts, p = c(.25, .25, .25, .25)))

cat("Chi-square goodness-of-fit: unequal hypothesized proportions (.25/.35/.10/.30)\n")
# change the p= values above and here to test a different hypothesized split
print(chisq.test(x = year_counts, p = c(.25, .35, .10, .30)))

# ---------------------------------------------------------------
# RELATIVE RISK AND ODDS RATIO: worked lecture examples
# ---------------------------------------------------------------

## Divorce example: is a wife's parents' divorce associated with the
## couple's own separation?

divorce <- data.frame(
  Group = factor(c("Divorced", "Divorced", "NotDivorced", "NotDivorced"),
                  levels = c("Divorced", "NotDivorced")),
  Separated = factor(c("Yes", "No", "Yes", "No"), levels = c("Yes", "No")),
  Count = c(42, 292, 72, 1092)
)
divorce_table <- xtabs(Count ~ Group + Separated, data = divorce)

cat("Divorce example: 2x2 table\n")
print(divorce_table)
cat("Relative risk and odds ratio\n")
# outcome = "as.columns" means the outcome (exposed/not) is the column variable
# in the table above; change conf.level for a different confidence level,
# and units if you want risk expressed per some other population size than 1
print(epi.2by2(divorce_table, method = "cohort.count", outcome = "as.columns", conf.level = 0.95, units = 1))

## Breast cancer example: age at first child and breast cancer risk

breastcancer <- data.frame(
  Group = factor(c("Older", "Older", "Younger", "Younger"), levels = c("Older", "Younger")),
  BC = factor(c("Yes", "No", "Yes", "No"), levels = c("Yes", "No")),
  Count = c(31, 1597, 65, 4475)
)
breastcancer_table <- xtabs(Count ~ Group + BC, data = breastcancer)

cat("Breast cancer example: 2x2 table\n")
print(breastcancer_table)
cat("Relative risk and odds ratio\n")
print(epi.2by2(breastcancer_table, method = "cohort.count", outcome = "as.columns", conf.level = 0.95, units = 1))

## Allergy example: treatment vs. placebo, side effect

allergy <- data.frame(
  Group = factor(c("Treatment", "Treatment", "Placebo", "Placebo"), levels = c("Treatment", "Placebo")),
  Side_Effect = factor(c("Yes", "No", "Yes", "No"), levels = c("Yes", "No")),
  Count = c(45, 55, 30, 70)
)
allergy_table <- xtabs(Count ~ Group + Side_Effect, data = allergy)

cat("Allergy example: 2x2 table\n")
print(allergy_table)
cat("Relative risk and odds ratio\n")
print(epi.2by2(allergy_table, method = "cohort.count", outcome = "as.columns", conf.level = 0.95, units = 1))

## Supplementary example: smoking by sex (UCDavis2 survey data)

ucdavis2 <- read.csv("UCDavis2.csv")  # swap this path for a different dataset
ucdavis2 <- ucdavis2[ucdavis2$Smoke %in% c("Yes", "No"), ]  # drops a blank Smoke value that would otherwise make a 2x3 table instead of 2x2
sex_smoke <- table(ucdavis2$Sex, ucdavis2$Smoke)

cat("Smoking by sex (UCDavis2): 2x2 table\n")
print(sex_smoke)
cat("Relative risk and odds ratio\n")
print(epi.2by2(sex_smoke, method = "cohort.count", outcome = "as.columns", conf.level = 0.95, units = 1))

# ---------------------------------------------------------------
# IN-CLASS ACTIVITY SOLUTIONS
# ---------------------------------------------------------------

## Question 1: Group and Gender bar charts, DCCT dataset (descriptive
## only; see the lecture slides for the chart types - frequency,
## clustered, stacked, and 100% stacked bar charts).

dcct <- read_excel("DCCT.xlsx")
cat("DCCT: Group by Gender, counts\n")
print(table(dcct$GROUP, dcct$GENDER))

## Question 2: Smoking and stroke

stroke <- data.frame(
  Group = factor(c("Smoke", "Smoke", "No_smoke", "No_smoke"), levels = c("Smoke", "No_smoke")),
  Stroke = factor(c("Yes", "No", "Yes", "No"), levels = c("Yes", "No")),
  Count = c(60, 40, 22, 78)
)
stroke_table <- xtabs(Count ~ Group + Stroke, data = stroke)

cat("Smoking and stroke: 2x2 table\n")
print(stroke_table)

## Manual risk, RR, odds, and OR calculations (matching the worksheet's
## step-by-step questions)

risk_smoker <- 60 / (60 + 40)        # P(stroke | smoker) = stroke cases / all smokers
risk_nonsmoker <- 22 / (22 + 78)     # P(stroke | non-smoker)
RR <- risk_smoker / risk_nonsmoker   # relative risk = ratio of the two risks

odds_smoker <- 60 / 40               # odds = stroke cases / non-stroke cases, smokers
odds_nonsmoker <- 22 / 78            # odds, non-smokers
OR <- odds_smoker / odds_nonsmoker   # odds ratio = ratio of the two odds

cat("Risk of stroke among smokers:", risk_smoker, "\n")
cat("Risk of stroke among non-smokers:", risk_nonsmoker, "\n")
cat("Relative risk (RR):", RR, "\n")
cat("Odds of stroke among smokers:", odds_smoker, "\n")
cat("Odds of stroke among non-smokers:", odds_nonsmoker, "\n")
cat("Odds ratio (OR):", OR, "\n")

cat("Cross-check with epi.2by2\n")
print(epi.2by2(stroke_table, method = "cohort.count", outcome = "as.columns", conf.level = 0.95, units = 1))
