# STAT 8320 -- Module 6 Coding Exercise, Part A
# Linear and Quadratic Discriminant Analysis
#
# Source: the course's own "Linear-discriminant-analysis.docx" R tutorial.
# Two real datasets are used:
#
#  1. hilo: the same seed yield/weight fertilizer data used as the
#     one-way MANOVA example in Module 5 (8 pots, high/low fertilizer,
#     2 response variables), reused here to show that the SAME two
#     variables that gave a significant one-way MANOVA in Module 5 also
#     give a perfectly-separating linear discriminant in this module --
#     MANOVA and discriminant analysis are two sides of the same coin.
#  2. wine: the real UCI Wine dataset (178 wines, 3 cultivars, 13
#     chemical measurements), fetched directly from its original UCI URL
#     as the course's own tutorial does.
#
# Students may use R, Python, SAS, or any language they prefer for their
# own coding exercise; this script demonstrates the R approach.

library(MASS)    # lda(), qda()
library(car)     # scatterplotMatrix()
library(caret)   # train(), confusionMatrix()
library(klaR)    # partimat()

## ---------------------------------------------------------------
## Part 1: hilo fertilizer data -- linear discriminant analysis
## ---------------------------------------------------------------

hilo <- data.frame(
  fertilizer = c(rep("low", 4), rep("high", 4)),
  yield = c(34, 29, 35, 32, 33, 38, 34, 35),
  weight = c(10, 14, 11, 13, 14, 12, 13, 14)
)

# Basic discriminant analysis: predict fertilizer group from yield + weight
hilo.1 <- lda(fertilizer ~ yield + weight, data = hilo)
hilo.1

# How many linear discriminants? min(# variables, # groups - 1) = min(2,1) = 1
# Get the LD1 score for every observation
hilo.pred <- predict(hilo.1)
d <- cbind(hilo, hilo.pred$x)
d[order(-d$LD1), ]

# Posterior probabilities: how clear-cut was each classification decision?
pp <- round(hilo.pred$posterior, 4)
cbind(hilo, hilo.pred$x, pp)

# Predicted vs actual group -- perfect classification expected
table(obs = hilo$fertilizer, pred = hilo.pred$class)

## ---------------------------------------------------------------
## Part 2: UCI wine data -- linear and quadratic discriminant analysis
## ---------------------------------------------------------------

wine <- read.table("http://archive.ics.uci.edu/ml/machine-learning-databases/wine/wine.data", sep = ",")
colnames(wine) <- c("type", "Alcohol", "Malicacid", "Ash", "Alcalinity",
                     "Magnesium", "phenolsT", "Flavanoids", "Nonflavanoidphenols",
                     "Proanthocyanins", "color", "Hue", "OD280/OD315", "Proline")
str(wine)

# Visual check of a few predictors
scatterplotMatrix(wine[2:6])

# Box's M test for homogeneity of the 3 cultivars' covariance matrices.
# (A from-scratch implementation, equivalent to MVTests::BoxM, matching
# the one used in Module 5.)
boxM_stat <- function(X, group) {
  groups <- split(as.data.frame(X), group)
  k <- length(groups)
  ns <- sapply(groups, nrow)
  p <- ncol(X)
  covs <- lapply(groups, cov)
  pooled <- Reduce("+", Map(function(S, n) (n - 1) * S, covs, ns)) / (sum(ns) - k)
  M <- (sum(ns) - k) * log(det(pooled)) - sum((ns - 1) * sapply(covs, function(S) log(det(S))))
  c1 <- (sum(1 / (ns - 1)) - 1 / (sum(ns) - k)) * (2 * p^2 + 3 * p - 1) / (6 * (p + 1) * (k - 1))
  chi_sq <- (1 - c1) * M
  df <- (k - 1) * p * (p + 1) / 2
  p_value <- 1 - pchisq(chi_sq, df)
  list(chi_sq = chi_sq, df = df, p_value = p_value)
}
boxM_stat(wine[, 2:14], wine$type)
# Strongly rejects equal covariance matrices (large chi-sq, tiny p) -- a
# textbook case where QDA is the theoretically more appropriate choice,
# even though LDA still performs extremely well in practice below.

# Linear discriminant analysis using all 13 chemical predictors
wine.lda <- lda(type ~ ., data = wine)
wine.lda

# The LD1/LD2 scores for every wine, plotted
wine$type <- as.factor(wine$type)
wine.lda.values <- predict(wine.lda)
plot(wine.lda.values$x[, 1], wine.lda.values$x[, 2],
     col = wine$type, pch = 16,
     xlab = "LD1", ylab = "LD2", main = "Wine cultivars on the first two discriminants")
legend("topright", legend = levels(wine$type), col = 1:3, pch = 16)

# Stacked histograms of LD1 and LD2 by cultivar
ldahist(wine.lda.values$x[, 1], g = wine$type)
ldahist(wine.lda.values$x[, 2], g = wine$type)

# Resubstitution confusion matrix (fit and classify on the same data)
confusionMatrix(wine$type, predict(wine.lda, wine)$class)

# 70/30 train/test split, honestly out-of-sample
set.seed(1)
sample_idx <- sample(c(TRUE, FALSE), nrow(wine), replace = TRUE, prob = c(0.7, 0.3))
train <- wine[sample_idx, ]
test <- wine[!sample_idx, ]

wine.lda.train <- train(type ~ ., data = train, method = "lda",
                         trControl = trainControl(method = "cv"))
wine.lda.train
pred.wine <- predict(wine.lda.train, test)
table(pred.wine, test$type)

# Quadratic discriminant analysis on the same split, for comparison
wine.qda.train <- train(type ~ ., data = train, method = "qda",
                         trControl = trainControl(method = "cv"))
pred.wine.qda <- predict(wine.qda.train, test)
table(pred.wine.qda, test$type)

# Partition plots: 2-predictor decision regions and apparent error rates
partimat(type ~ Alcohol + Alcalinity, data = wine, method = "lda")
