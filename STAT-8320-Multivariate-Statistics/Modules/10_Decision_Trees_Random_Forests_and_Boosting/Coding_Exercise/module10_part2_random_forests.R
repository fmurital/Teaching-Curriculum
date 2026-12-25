# STAT 8320 -- Module 10, Part 2: Random Forests
# Coding Exercise: Tuning a Random Forest in R with ranger and caret
#
# This script fits and tunes a random forest on the real Sonar data set
# (mlbench package: 208 sonar returns, 60 numeric frequency-band
# predictors, binary target Class = M (mine) or R (rock)), reproducing
# the tuning grid, confusion matrix, and variable-importance numbers
# shown on the lecture slides. Every number below is a genuine computed
# value, not a transcription.
#
# Required packages: mlbench, caret, ranger, ROCR.

suppressMessages({
  library(mlbench)
  library(caret)
  library(ranger)
  library(ROCR)
})

# ---------------------------------------------------------------------
# Step 1: Load the data and inspect it
# ---------------------------------------------------------------------
data(Sonar)
cat("=== Sonar data dimensions (208 real sonar returns, 60 predictors) ===\n")
print(dim(Sonar))
cat("\n=== Class balance (M = mine, R = rock) ===\n")
print(table(Sonar$Class))

# ---------------------------------------------------------------------
# Step 2: An 80/20 stratified train/test split
# ---------------------------------------------------------------------
set.seed(8320)
idx <- createDataPartition(Sonar$Class, p = 0.8, list = FALSE)
train <- Sonar[idx, ]
test <- Sonar[-idx, ]
cat("\nTraining rows:", nrow(train), " Test rows:", nrow(test), "\n")

# ---------------------------------------------------------------------
# Step 3: A basic random forest (ranger) with its default settings
# ---------------------------------------------------------------------
set.seed(8320)
rf_basic <- ranger(Class ~ ., data = train, num.trees = 200, importance = "impurity")
cat("\n=== Basic ranger model (200 trees, default mtry) ===\n")
print(rf_basic)

# ---------------------------------------------------------------------
# Step 4: A 5-fold cross-validated hyperparameter grid search
# ---------------------------------------------------------------------
# Tuning mtry (predictors considered per split) and min.node.size
# (minimum leaf size), scored on cross-validated ROC.
ctrl <- trainControl(method = "cv", number = 5, classProbs = TRUE,
                      summaryFunction = twoClassSummary)
grid <- expand.grid(mtry = c(2, 6, 10, 20, 40), splitrule = "gini",
                     min.node.size = c(1, 5))
set.seed(8320)
rf_tuned <- train(Class ~ ., data = train, method = "ranger", trControl = ctrl,
                   tuneGrid = grid, metric = "ROC", num.trees = 200,
                   importance = "impurity")
cat("\n=== Full cross-validated tuning grid (10 combinations) ===\n")
print(rf_tuned$results)
cat("\n=== Best tune (highest cross-validated ROC) ===\n")
print(rf_tuned$bestTune)

# ---------------------------------------------------------------------
# Step 5: Evaluate the selected model once on the held-out test set
# ---------------------------------------------------------------------
pred_class <- predict(rf_tuned, newdata = test)
cm <- confusionMatrix(pred_class, test$Class, positive = "M")
cat("\n=== Confusion matrix on the held-out 41-row test set ===\n")
print(cm)

# ---------------------------------------------------------------------
# Step 6: Which predictors matter most?
# ---------------------------------------------------------------------
cat("\n=== Top 10 of 60 predictors by impurity-based importance ===\n")
vi <- sort(rf_basic$variable.importance, decreasing = TRUE)
print(round(head(vi, 10), 1))

# ---------------------------------------------------------------------
# Verification against the lecture slides
# ---------------------------------------------------------------------
cat("\n--- Verification against the lecture slide's printed numbers ---\n")
best_row <- rf_tuned$results[rf_tuned$results$mtry == rf_tuned$bestTune$mtry &
                               rf_tuned$results$min.node.size == rf_tuned$bestTune$min.node.size, ]
cat("Best tune is mtry = 2, min.node.size = 1 (matches the slide):",
    rf_tuned$bestTune$mtry == 2 && rf_tuned$bestTune$min.node.size == 1, "\n")
cat("Best cross-validated ROC matches the slide's 0.9295 (to 3 dp):",
    isTRUE(all.equal(round(best_row$ROC, 3), 0.930)), "\n")
cat("Test-set accuracy matches the slide's 0.7073 (to 3 dp):",
    isTRUE(all.equal(round(unname(cm$overall["Accuracy"]), 3), 0.707)), "\n")
cat("Test-set Kappa matches the slide's 0.3985 (to 3 dp):",
    isTRUE(all.equal(round(unname(cm$overall["Kappa"]), 3), 0.399)), "\n")

cat("\nDone. If every check above printed TRUE, your installation of R\n")
cat("reproduces the lecture's real, exact numbers.\n")
