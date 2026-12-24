# Module 4: Multivariate Linear Regression
# Part 2 - the mtcars multivariate example from the native slides, SSCP
# matrices and MANOVA-style test statistics, and a full worked solution
# to the course's own "Multiple and Multivariate in class practice"
# assignment (mpg and hp regressed on cyl + gear + carb).
#
# Note on data: the native lecture's own multivariate-regression inference
# example (Pillai's trace, Wilks' lambda, Hotelling-Lawley, Roy, and the
# predictionEllipse() function) is demonstrated in the source tutorial on
# the Johnson & Wichern amitriptyline-overdose dataset (ami_data.DAT,
# hosted at a library server that is not reachable from every network).
# To keep every number in this script independently reproducible by any
# student regardless of network access, the same real methods (SSCP
# matrices, car::Anova()/MANOVA, anova(..., test = "Wilks"), and the
# tutorial's own predictionEllipse() function) are demonstrated here on
# the course's own mtcars dataset instead, including the real in-class
# practice assignment. Students who can reach ami_data.DAT are encouraged
# to also run the original tutorial end to end; the methods are identical.

if (!requireNamespace("car", quietly = TRUE)) {
  install.packages("car", repos = "https://cloud.r-project.org")
}
library(car)

## ======================================================================
## Part A: The mtcars Multivariate Regression (native slide example)
## ======================================================================

data(mtcars)
mtcars$cyl <- factor(mtcars$cyl)
Y <- as.matrix(mtcars[, c("mpg", "disp", "hp", "wt")])
mvmod <- lm(Y ~ cyl + am + carb, data = mtcars)
coef(mvmod)
# Reading across one row of this table shows how a single predictor moves
# ALL four responses together: going from 4 to 8 cylinders, mpg drops,
# displacement/horsepower/weight all rise together, a coherent "bigger,
# thirstier engine" signature.

# ---- Sums of squares and crossproducts (SSCP) ----
ybar <- colMeans(Y)
Ybar <- matrix(ybar, nrow(Y), ncol(Y), byrow = TRUE)
SSCP.T <- crossprod(Y - Ybar)
SSCP.R <- crossprod(mvmod$fitted.values - Ybar)
SSCP.E <- crossprod(Y - mvmod$fitted.values)
SSCP.T
SSCP.R + SSCP.E   # reproduces SSCP.T exactly (SST = SSR + SSE, entrywise)

# ---- Inference on a single coefficient is unchanged ----
summary(mvmod)[[1]]   # same as summary(lm(mpg ~ cyl + am + carb, data = mtcars))
# Fitting responses together does not change any single-response
# coefficient test, but it DOES let us jointly test whether a predictor
# matters for the responses AS A SET, which single-response tests cannot.

# ---- Determining predictor inclusion: MANOVA ----
Anova(mvmod)
# "Type II" means predictors are tested assuming all other predictors
# are already in the model. Pillai's trace is the default test statistic
# and is the most robust to violated assumptions.

# ---- Comparing nested multivariate models ----
mvmod0 <- lm(Y ~ am + carb, data = mtcars)
anova(mvmod, mvmod0, test = "Wilks")
# A small Wilks' lambda and tiny p-value confirm cylinder count is
# jointly significant across mpg, disp, hp, and wt.

## ======================================================================
## Part B: Worked Solution to the In-Class Practice Assignment
## ======================================================================
# The course's own practice asks: fit mpg ~ cyl + gear + carb and
# hp ~ cyl + gear + carb separately, then ask whether gear matters for
# BOTH responses at once.

data(mtcars)   # reload with cyl as numeric, matching the practice sheet

m_mpg <- lm(mpg ~ cyl + gear + carb, data = mtcars)
m_hp  <- lm(hp  ~ cyl + gear + carb, data = mtcars)
summary(m_mpg)   # gear: b = 3.05, p = 0.0144 (significant alone)
summary(m_hp)    # gear: b = 13.97, p = 0.2479 (NOT significant alone)

mvmod2  <- lm(cbind(mpg, hp) ~ cyl + gear + carb, data = mtcars)
mvmod2r <- lm(cbind(mpg, hp) ~ cyl + carb, data = mtcars)
anova(mvmod2, mvmod2r, test = "Wilks")
# Wilks lambda = 0.733, F(2,27) = 4.91, p = 0.015.
# Individually, gear looks "only half-relevant" (significant for mpg,
# not for hp). The formal joint test shows gear IS significant once both
# responses are considered together: exactly the point of multivariate
# testing, and exactly the kind of question single-response regression
# cannot answer on its own.

# ---- Prediction at cyl = 6, gear = 5, carb = 4 ----
nd <- data.frame(cyl = 6, gear = 5, carb = 4)
predict(mvmod2, nd)

# predict() gives no built-in confidence or prediction intervals for a
# multivariate (mlm) object. Since mvmod2's two responses share the same
# predictors, the marginal interval for each response is identical to
# fitting that response's own univariate model and calling predict() on
# it directly (the cross-response covariance only matters for joint
# statements, like the ellipse below, not for a single response's own
# interval). This small helper makes that explicit:
pred.mlm <- function(models, newdata, level = 0.95) {
  ci <- t(sapply(models, function(m) predict(m, newdata, interval = "confidence", level = level)))
  pi <- t(sapply(models, function(m) predict(m, newdata, interval = "prediction", level = level)))
  list(`confidence interval` = ci, `prediction interval` = pi)
}
pred.mlm(list(mpg = m_mpg, hp = m_hp), nd)

# ---- The 95% confidence ellipse for a joint prediction ----
# With two correlated responses, a single prediction has two-dimensional
# uncertainty: not an interval, but an ellipse. This is the course's own
# predictionEllipse() function (from the R-code tutorial), applied here
# to mvmod2/nd in place of the tutorial's ami_data-based mlm2/nd.
predictionEllipse <- function(mod, newdata, level = 0.95, ggplot = TRUE) {
  lev_lbl <- paste0(level * 100, "%")
  resps <- colnames(mod$coefficients)
  title <- paste(lev_lbl, "confidence ellipse for", resps[1], "and", resps[2])

  p <- predict(mod, newdata)
  cent <- c(p[1, 1], p[1, 2])

  Z <- model.matrix(mod)
  Yr <- mod$model[[1]]
  n <- nrow(Yr)
  m <- ncol(Yr)
  r <- ncol(Z) - 1
  S <- crossprod(resid(mod)) / (n - r - 1)

  tt <- terms(mod)
  Terms <- delete.response(tt)
  mf <- model.frame(Terms, newdata, na.action = na.pass, xlev = mod$xlevels)
  z0 <- model.matrix(Terms, mf, contrasts.arg = mod$contrasts)
  rad <- sqrt((m * (n - r - 1) / (n - r - m)) * qf(level, m, n - r - m) *
                z0 %*% solve(t(Z) %*% Z) %*% t(z0))

  ell_points <- car::ellipse(center = cent, shape = S, radius = c(rad), draw = FALSE)

  if (ggplot) {
    ell_points_df <- as.data.frame(ell_points)
    ggplot2::ggplot(ell_points_df, ggplot2::aes_string("x", "y")) +
      ggplot2::geom_path() +
      ggplot2::geom_point(ggplot2::aes_string(x = resps[1], y = resps[2]), data = data.frame(p)) +
      ggplot2::labs(x = resps[1], y = resps[2], title = title)
  } else {
    plot(ell_points, type = "l", xlab = resps[1], ylab = resps[2], main = title)
    points(x = cent[1], y = cent[2])
  }
}

predictionEllipse(mod = mvmod2, newdata = nd, ggplot = FALSE)
# The dot is the predicted (mpg, hp); the ellipse is the 95% confidence
# region for the true values at this (cyl, gear, carb) combination. The
# ellipse tilts upward: predicting a higher mpg here goes with predicting
# a higher hp too, not lower, i.e. mpg and hp are positively correlated
# once cyl, gear, and carb are held fixed.
