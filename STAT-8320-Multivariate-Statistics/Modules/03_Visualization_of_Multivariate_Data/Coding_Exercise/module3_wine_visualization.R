# Module 3: Visualizing Multivariate Data
# Part 2 - putting it into practice in R with the UCI Wine dataset
#
# Follows the course's own "Visulaizing Multivariate Data using R.Rmd"
# tutorial (adapted from "A Little Book of R for Multivariate Analysis"):
# reading multivariate data into R, a matrix scatterplot, a labeled/colored
# scatterplot, finding the most highly correlated pairs of variables, and the
# generalized variance / total variance for a multivariate dataset. Run top
# to bottom to see the same numbers and plots shown on the slides. Students
# may use R, Python, SAS, or any language they prefer; this script shows the
# R version.

if (!requireNamespace("car", quietly = TRUE)) {
  install.packages("car", repos = "https://cloud.r-project.org")
}
library(car)

wine <- read.table("http://archive.ics.uci.edu/ml/machine-learning-databases/wine/wine.data",
                    sep = ",")
nrow(wine)   # should be 178
head(wine)

# ---- 1. Matrix scatterplot of the first five chemical concentrations ----
scatterplotMatrix(wine[2:6])

# ---- 2. Labeled / colored scatterplot of V4 vs V5 ----
plot(wine$V4, wine$V5,
     pch = 19,
     col = factor(wine$V1))
legend("topleft",
       legend = levels(factor(wine$V1)),
       pch = 19,
       col = factor(levels(factor(wine$V1))))

# ---- 3. Summary statistics ----
sapply(wine[2:14], mean)
sapply(wine[2:14], sd)

# ---- 4. Covariance and correlation ----
cov(wine[, 2:6])
cor(wine[, 2:6])

cor.test(wine$V2, wine$V3)   # should give r ~ 0.094, p ~ 0.21 (very weak correlation)

# ---- 5. Finding the most highly correlated pairs of variables ----
mosthighlycorrelated <- function(mydataframe, numtoreport) {
  cormatrix <- cor(mydataframe)
  # zero out the diagonal and lower triangle so they are not re-reported
  diag(cormatrix) <- 0
  cormatrix[lower.tri(cormatrix)] <- 0
  fm <- as.data.frame(as.table(cormatrix))
  names(fm) <- c("First.Variable", "Second.Variable", "Correlation")
  head(fm[order(abs(fm$Correlation), decreasing = TRUE), ], n = numtoreport)
}

mosthighlycorrelated(wine[2:14], 10)
# the strongest pair should be V7 and V8 (correlation ~ 0.86)

# ---- 6. Generalized variance and total variance ----
det(cov(wine[, 2:6]))              # generalized sample variance: should be about 62.95
sum(diag(cov(wine[, 2:6])))        # total variance: should be about 217.12
