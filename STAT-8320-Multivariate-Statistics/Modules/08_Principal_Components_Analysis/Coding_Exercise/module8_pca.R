# STAT 8320 -- Module 8: Principal Component Analysis
# Coding Exercise: Principal Components in R
#
# This script uses two real, fully-specified data sets so every number you
# see below can be checked by hand against the lecture slides:
#
#   Part 1: test12 -- 2 test scores for 8 students (raw data available,
#           so we get component SCORES as well as loadings)
#   Part 2: a 3x3 correlation matrix (no raw data available, so we can
#           still run PCA directly from the matrix but we do NOT get
#           component scores)
#
# You may run this with base R, or with R, Python, or SAS per the course
# policy; this script uses only base R functions (read.table, princomp,
# cor) so it runs with no extra packages required.

# ---------------------------------------------------------------------
# Part 1: PCA on raw data (test12)
# ---------------------------------------------------------------------

# The 8 students' two test scores, typed in directly (this is the exact
# small data set used in the course's own R walkthrough).
test12 <- data.frame(
  id     = c("A", "B", "C", "D", "E", "F", "G", "H"),
  first  = c(2, 16, 8, 18, 10, 4, 10, 12),
  second = c(9, 40, 17, 43, 25, 10, 27, 30)
)
print(test12)

# Grab just the numeric columns (PCA operates on the test scores, not
# the id labels).
test12_numbers <- test12[, c("first", "second")]

# The two tests are strongly correlated, so the data is nearly
# one-dimensional. This correlation is exactly the r referenced in the
# lecture's 2x2 worked example.
cat("\nCorrelation between first and second test scores:\n")
print(cor(test12_numbers))

# Run PCA. cor = TRUE tells princomp() to standardize both variables
# first (divide by their standard deviations), which is what you want
# whenever variables are not already on a common scale. This is the
# "PCA from a correlation matrix" case worked out symbolically in
# lecture: for a 2x2 correlation matrix with correlation r, the
# eigenvalues are exactly 1 + r and 1 - r.
test12.pc <- princomp(test12_numbers, cor = TRUE)
cat("\nsummary(test12.pc):\n")
print(summary(test12.pc))

cat("\nComponent loadings (the eigenvectors):\n")
print(test12.pc$loadings)

cat("\nComponent scores for all 8 students:\n")
scores_df <- data.frame(test12, test12.pc$scores)
print(scores_df, digits = 10)

# --- Sanity checks against the real, known values from the course's
#     own R walkthrough and from the lecture slides. These should all
#     print TRUE. This demonstrates the no-fabrication principle in
#     action: every number on the slides traces back to this exact
#     reproducible computation.
r_known       <- 0.989078
lambda1_known <- 1.989078
lambda2_known <- 0.010922
scoreA_known  <- -2.071819003
scoreD_known  <-  2.176267535

r_computed <- unname(cor(test12_numbers)[1, 2])
eig <- unname(test12.pc$sdev^2)  # princomp$sdev is SQRT of eigenvalue, for cor=TRUE this is std dev of each PC
cat("\n--- Verification against the real printed course output ---\n")
cat("r matches (to 6 dp):      ", isTRUE(all.equal(round(r_computed, 6), r_known)), "\n")
cat("lambda1 matches (to 3 dp):", isTRUE(all.equal(round(eig[1], 3), round(lambda1_known, 3))), "\n")
cat("lambda2 matches (to 3 dp):", isTRUE(all.equal(round(eig[2], 3), round(lambda2_known, 3))), "\n")
cat("Person A score matches:   ", isTRUE(all.equal(unname(scores_df$Comp.1[1]), scoreA_known, tolerance = 1e-6)), "\n")
cat("Person D score matches:   ", isTRUE(all.equal(unname(scores_df$Comp.1[4]), scoreD_known, tolerance = 1e-6)), "\n")

# ---------------------------------------------------------------------
# Part 2: PCA directly from a correlation matrix (no raw data)
# ---------------------------------------------------------------------
# Sometimes you are handed only a correlation (or covariance) matrix,
# with no access to the underlying raw observations -- for example, a
# published table of correlations among variables. princomp() can still
# be run directly on the matrix via the covmat= argument. You lose the
# ability to compute component SCORES (there is no data to score), but
# the eigenvalues and eigenvectors (loadings) come out exactly the same
# way, since PCA is nothing more than the spectral decomposition of
# that matrix.

cat("\n\n================================================================\n")
cat("Part 2: PCA from a correlation matrix with no raw data\n")
cat("================================================================\n")

mat <- matrix(
  c(1.000, 0.970, -0.960,
    0.970, 1.000, -0.998,
    -0.960, -0.998, 1.000),
  nrow = 3, ncol = 3, byrow = TRUE,
  dimnames = list(c("X1", "X2", "X3"), c("X1", "X2", "X3"))
)
cat("\nThe correlation matrix:\n")
print(mat)

mat.pc <- princomp(covmat = mat)
cat("\nsummary(mat.pc):\n")
print(summary(mat.pc))

cat("\nComponent loadings:\n")
print(mat.pc$loadings)

cat("\nNote: mat.pc$scores is NULL here, since no raw data was supplied:\n")
print(mat.pc$scores)

# --- Sanity check against the real printed course output for this
#     exact matrix (component loadings table from the course's own
#     R walkthrough).
cat("\n--- Verification against the real printed course output ---\n")
loadings_known <- matrix(
  c(0.573, 0.812, 0.112,
    0.581, -0.306, -0.755,
    -0.578, 0.498, -0.646),
  nrow = 3, byrow = TRUE
)
loadings_computed <- matrix(as.numeric(unclass(mat.pc$loadings)), nrow = 3)
# Eigenvectors are only unique up to an overall sign, so compare
# absolute values. The published correlation matrix itself is only
# given to 3 decimal places, so we allow a small tolerance rather than
# demanding an exact match to the last digit.
max_abs_diff <- max(abs(abs(loadings_computed) - abs(loadings_known)))
cat("Max abs difference from published loadings table:", round(max_abs_diff, 4), "\n")
cat("Loadings match known table (within rounding error of the 3-decimal input matrix):",
    max_abs_diff < 0.01, "\n")

cat("\nDone. If every check above printed TRUE, your installation of R\n")
cat("reproduces the lecture's real, exact numbers.\n")
