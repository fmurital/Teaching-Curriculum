# Module 1: Descriptive Statistics worked example
#
# Reproduces the height/weight example from the Module 1 lecture slides
# (Arrays -> Descriptive Statistics: sample means, variances, covariances,
# correlations). Run this script top to bottom to see the same numbers
# shown on the slides. Students may use R, Python, or SAS for this kind
# of calculation; this script shows the R version.

# Raw data: n = 4 individuals, p = 2 variables (height in cm, weight in lb)
height <- c(161, 182, 175, 167)
weight <- c(120, 210, 195, 164)

# Arrays: the n x p data matrix X
X <- cbind(height, weight)
X

# Sample means (mean vector, x-bar)
xbar <- colMeans(X)
xbar

# Sample variances and covariances (variance-covariance matrix S_n).
# R's cov() divides by (n - 1) by default (the unbiased estimator); the
# lecture slides use the divide-by-n version (S_n), so we rescale here.
n <- nrow(X)
S_n <- cov(X) * (n - 1) / n
S_n

# Sample correlations (correlation matrix R). Correlation does not depend
# on which divisor is used for the covariance, so cor() matches directly.
R <- cor(X)
R
