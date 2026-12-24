# Module 4: Multiple Linear Regression Review
# Part 1 - visualizing predictors first (Boston housing), then the
# Bordeaux wine regression walkthrough.
#
# Part A follows the course's own "BostonHousingExample.R" script almost
# exactly (summary stats, boxplot, histograms, a scatterplot matrix, a
# log10 transform of crim, and standardization), continuing Module 3's
# visualization habits into a regression context. Part B follows the
# course's own "multiple-and-multivariate-regression-R-code" tutorial,
# fitting and comparing modWine1/modWine2, computing confidence intervals
# for coefficients, and predicting with both confidence and prediction
# intervals. Run top to bottom to see the same numbers shown on the
# slides. Students may use R, Python, SAS, or any language they prefer;
# this script shows the R version.

## ======================================================================
## Part A: Visualizing the Data First (Boston Housing)
## ======================================================================

library(MASS)
data(Boston)
str(Boston)
head(Boston)
dim(Boston)

Data <- Boston[, c(1, 3, 5, 6)]   # crim, indus, nox, rm

# ---- summary statistics ----
summary(Data)
mean(Data[, 1])
var(Data)
cor(Data)
attach(Data)

# ---- plots ----
boxplot(Data)
par(mfrow = c(2, 2))
hist(crim); hist(indus)
hist(nox); hist(rm)
par(mfrow = c(1, 1))
plot(Data)

# ---- transformation of data ----
# crim is sharply right-skewed (see the boxplot's many high outliers);
# log10 straightens out its relationship with the other variables.
Data <- within(Data, { crim <- log10(crim) })
plot(Data)

# ---- standardization of data ----
# Puts all variables on a common scale: essential before comparing
# covariances or running distance-based multivariate methods.
DataS <- scale(Data)
summary(DataS)
var(DataS)
cor(DataS)
pairs(DataS)

detach(Data)

## ======================================================================
## Part B: The Bordeaux Wine Regression (Motivating Example)
## ======================================================================

if (!requireNamespace("car", quietly = TRUE)) {
  install.packages("car", repos = "https://cloud.r-project.org")
}
library(car)

wine <- read.csv("wine.csv")
nrow(wine)   # should be 27 vintages, 1952-1968
head(wine)

# Year identifies the vintage; it is not itself a predictor (modWine1 below
# never includes it, and it is almost perfectly collinear with Age). Move it
# to the row names so that Price ~ . later picks up only the real predictors.
rownames(wine) <- wine$Year
wine$Year <- NULL

# ---- 1. The full five-predictor model ----
modWine1 <- lm(Price ~ Age + AGST + FrancePop + HarvestRain + WinterRain,
               data = wine)
summary(modWine1)
# Age, FrancePop, and the intercept are not significant: a sign of excess
# predictors. FrancePop and Age are nearly perfectly correlated (France's
# population grew steadily over the same years the vintages aged), so
# FrancePop adds little once Age is in the model.

# ---- 2. Dropping FrancePop ----
modWine2 <- lm(Price ~ . - FrancePop, data = wine)
summary(modWine2)
# All coefficients are now significant. R-squared is nearly identical to
# modWine1, but adjusted R-squared is higher and AIC is lower: modWine2
# explains the same variability with one fewer predictor.

compareCoefs(modWine1, modWine2)

broom::glance(modWine1)$AIC   # ~17.6
broom::glance(modWine2)$AIC   # ~15.6 (lower -- preferred)

# ---- 3. Confidence intervals for coefficients ----
mod <- lm(Price ~ Age + WinterRain, data = wine)
confint(mod)                     # 95% CI (default)
confint(mod, level = 0.90)
confint(mod, level = 0.99)
# The 95% CI for WinterRain's coefficient contains 0 here, so this
# simpler model finds WinterRain non-significant, yet it WAS significant
# in modWine2. Interpretation is model-dependent: never compare a
# coefficient's significance across two different models without caution.

# ---- 4. Prediction, with confidence and prediction intervals ----
modelW <- lm(Price ~ WinterRain + HarvestRain + AGST, data = wine)
summary(modelW)

# Data for which we want a prediction (name the columns after predictors!)
weather <- data.frame(WinterRain = 500, HarvestRain = 123, AGST = 18)

predict(modelW, newdata = weather)                               # point prediction
predict(modelW, newdata = weather, interval = "confidence")      # CI for the mean
predict(modelW, newdata = weather, interval = "prediction")      # PI for a new observation
# The prediction interval is wider than the confidence interval: it must
# account for the extra uncertainty of a single new vintage, not just the
# uncertainty in the estimated mean.
