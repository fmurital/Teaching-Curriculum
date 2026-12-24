# Module 2: Bivariate Normal worked example
#
# Reproduces the wrist/ankle diameter example from the course's own
# "Bivariate-Normal-Distribution.docx": a marginal probability, a
# conditional probability, an independence check, and a Monte Carlo
# estimate of a probability with no simple closed form. Run top to bottom
# to see the same numbers shown on the slides. Students may use R, Python,
# or SAS; this script shows the R version. mvtnorm is used here in place
# of the original handout's ProbBayes::rmnorm, since mvtnorm is a standard,
# widely available package with an equivalent simulation function.

mux <- 17; sigx <- 2   # wrist diameter, cm
muy <- 23; sigy <- 3   # ankle diameter, cm
rho <- 0.4             # correlation between the two measurements

# 1. Marginal probability: P(wrist diameter > 20 cm)
p1 <- 1 - pnorm(20, mux, sigx)
p1 # should be about 0.0668

# 2. Conditional distribution of X given Y = 20
cond_mean <- mux + rho * (sigx / sigy) * (20 - muy)
cond_var <- sigx^2 * (1 - rho^2)
cond_sd <- sqrt(cond_var)
cond_mean # should be 16.2
cond_sd   # should be about 1.83

p2 <- 1 - pnorm(20, cond_mean, cond_sd)
p2 # should be about 0.019: conditioning on a large ankle measurement
   # lowers the chance of also seeing a small wrist measurement

# 3. Are wrist and ankle diameter independent?
# For a bivariate normal distribution, independence holds only when the
# correlation is exactly zero.
rho != 0 # TRUE: they are not independent

# 4. A probability with no simple closed form: P(ankle > 1.5 x wrist)
# Simulate a large number of (X, Y) pairs from the fitted bivariate normal
# distribution and find the fraction where Y > 1.5 * X.
if (!requireNamespace("mvtnorm", quietly = TRUE)) {
  install.packages("mvtnorm", repos = "https://cloud.r-project.org")
}
library(mvtnorm)

set.seed(42)
Sigma <- matrix(c(sigx^2, rho * sigx * sigy,
                   rho * sigx * sigy, sigy^2), nrow = 2)
sim <- rmvnorm(100000, mean = c(mux, muy), sigma = Sigma)
X <- sim[, 1]; Y <- sim[, 2]
mean(Y > 1.5 * X) # should be approximately 0.22-0.24
