# STAT 8320 -- Module 6 Coding Exercise, Part B
# In-Class Practice Solution: LDA/QDA on Fisher's Iris Data
#
# Source: the course's own "Linear discriminant analysis in class
# practice" assignment. Prompt: use the built-in iris dataset (150
# flowers, 3 species, 4 measurements) to (1) explore the data, (2)
# decide whether LDA or QDA is more appropriate and justify the choice,
# (3) fit the appropriate model, (4) make predictions, and (5) evaluate
# prediction accuracy.

library(MASS)   # lda(), qda()
library(caret)  # confusionMatrix()

## ---------------------------------------------------------------
## 1. Explore the data
## ---------------------------------------------------------------

summary(iris)
aggregate(cbind(Sepal.Length, Sepal.Width, Petal.Length, Petal.Width) ~ Species,
          data = iris, FUN = mean)

pairs(iris[1:4], col = iris$Species, pch = 16,
      main = "Iris measurements by species")

## ---------------------------------------------------------------
## 2. LDA or QDA? Check the homogeneity-of-covariance assumption with
## Box's M test (same from-scratch implementation used throughout the
## course, equivalent to MVTests::BoxM / Module 5's boxM_stat).
## ---------------------------------------------------------------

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
boxM_stat(iris[, 1:4], iris$Species)
# Box's M strongly rejects equal covariance matrices across the three
# species (as it also did for the Module 5 iris MANOVA example and for
# the wine data above) -- so QDA, which allows each species its own
# covariance matrix, is the theoretically appropriate choice here. LDA
# is fit too, for comparison, since it is still a very common default.

## ---------------------------------------------------------------
## 3. Fit the appropriate model(s)
## ---------------------------------------------------------------

iris.lda <- lda(Species ~ ., data = iris)
iris.lda

iris.qda <- qda(Species ~ ., data = iris)
iris.qda

## ---------------------------------------------------------------
## 4. Make predictions (resubstitution, i.e. classify the same data the
## models were fit on -- a first, optimistic look)
## ---------------------------------------------------------------

lda.pred <- predict(iris.lda)
qda.pred <- predict(iris.qda)

table(true = iris$Species, predicted = lda.pred$class)
table(true = iris$Species, predicted = qda.pred$class)

## ---------------------------------------------------------------
## 5. Evaluate prediction accuracy properly with 10-fold cross-validation
## (resubstitution above is optimistic; cross-validation gives an honest
## estimate of how each model performs on new data)
## ---------------------------------------------------------------

set.seed(1)
iris.lda.cv <- train(Species ~ ., data = iris, method = "lda",
                      trControl = trainControl(method = "cv", number = 10))
iris.qda.cv <- train(Species ~ ., data = iris, method = "qda",
                      trControl = trainControl(method = "cv", number = 10))
iris.lda.cv
iris.qda.cv

confusionMatrix(predict(iris.lda.cv, iris), iris$Species)
confusionMatrix(predict(iris.qda.cv, iris), iris$Species)
