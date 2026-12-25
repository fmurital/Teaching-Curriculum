# STAT 8320 -- Module 5 Coding Exercise, Part A
# ANOVA Review and One-Way MANOVA
#
# Source: the course's own "One-way-ANOVA-and-MANOVA.docx" R tutorial
# (a tidyverse/car/MVTests-based walkthrough), reproduced here so students
# can run every example themselves. Two real, small datasets are used:
#
#  1. hairpain: pain-threshold scores for 19 subjects grouped by hair
#     colour (light/dark blond, light/dark brown), from
#     http://ritsokiguess.site/datafiles/hairpain.txt -- hardcoded below
#     since the dataset is tiny and the values are fully given in the
#     course's own tutorial document.
#  2. hilo: yield and seed weight of plants grown under low/high
#     fertilizer (8 observations, 2 response variables), from
#     http://ritsokiguess.site/datafiles/manova1.txt -- also hardcoded
#     from the tutorial for the same reason.
#
# Students may use R, Python, SAS, or any language they prefer for their
# own coding exercise; this script demonstrates the R approach.

library(car)        # Anova(), leveneTest(), Manova()
library(MASS)        # lda()

## ---------------------------------------------------------------
## Part 1: One-way ANOVA -- pain threshold and hair colour
## ---------------------------------------------------------------

hairpain <- data.frame(
  hair = c(rep("lightblond", 5), rep("darkblond", 5),
           rep("lightbrown", 4), rep("darkbrown", 5)),
  pain = c(62, 60, 71, 55, 48,
           63, 57, 52, 41, 43,
           42, 50, 41, 37,
           32, 39, 51, 30, 35)
)
hairpain$hair <- factor(hairpain$hair,
  levels = c("darkblond", "darkbrown", "lightblond", "lightbrown"))

# Summary statistics by group
aggregate(pain ~ hair, data = hairpain, FUN = function(x) c(n = length(x), mean = mean(x), sd = sd(x)))

# Boxplot
boxplot(pain ~ hair, data = hairpain, xlab = "Hair colour", ylab = "Pain threshold",
        main = "Pain threshold by hair colour")

# Assumption check: equality of variances
leveneTest(pain ~ hair, data = hairpain)

# One-way ANOVA
hairpain.1 <- aov(pain ~ hair, data = hairpain)
summary(hairpain.1)

# Multiple comparisons: Tukey HSD
TukeyHSD(hairpain.1)

# Alternative multiple-comparison adjustments, for comparison
with(hairpain, pairwise.t.test(pain, hair, p.adj = "none"))
with(hairpain, pairwise.t.test(pain, hair, p.adj = "holm"))
with(hairpain, pairwise.t.test(pain, hair, p.adj = "fdr"))
with(hairpain, pairwise.t.test(pain, hair, p.adj = "bon"))

## ---------------------------------------------------------------
## Part 2: One-way MANOVA -- fertilizer level, yield and seed weight
## ---------------------------------------------------------------

hilo <- data.frame(
  fertilizer = c(rep("low", 4), rep("high", 4)),
  yield = c(34, 29, 35, 32, 33, 38, 34, 35),
  weight = c(10, 14, 11, 13, 14, 12, 13, 14)
)

# Summary statistics by group
aggregate(cbind(yield, weight) ~ fertilizer, data = hilo, FUN = function(x) c(mean = mean(x), sd = sd(x)))

# Individual (univariate) ANOVAs -- neither response alone is significant
hilo.y <- aov(yield ~ fertilizer, data = hilo)
summary(hilo.y)
hilo.w <- aov(weight ~ fertilizer, data = hilo)
summary(hilo.w)

# Plot both responses against each other, coloured by fertilizer group --
# this is what the univariate ANOVAs above cannot show
plot(weight ~ yield, data = hilo, col = ifelse(fertilizer == "high", "blue", "red"),
     pch = 16, main = "Yield vs. seed weight by fertilizer level")
legend("topleft", legend = c("high", "low"), col = c("blue", "red"), pch = 16)

# Box's M test for equal covariance structure across groups (uses the
# Manova() residual-covariance check indirectly; a direct Box's M
# implementation is shown for completeness)
boxM_stat <- function(X, group) {
  # a compact from-scratch Box's M test (equivalent to MVTests::BoxM)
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
boxM_stat(hilo[, c("yield", "weight")], hilo$fertilizer)

# MANOVA: does the fertilizer level affect the combined (yield, weight)
# response?
response <- with(hilo, cbind(yield, weight))
hilo.1 <- manova(response ~ fertilizer, data = hilo)
summary(hilo.1)

# Same test via car::Manova(), showing all four MANOVA test statistics
hilo.2.lm <- lm(response ~ fertilizer, data = hilo)
summary(Manova(hilo.2.lm))

# Post-hoc: linear discriminant analysis, since Tukey does not generalize
# beyond 2 responses
post_hoc <- lda(fertilizer ~ weight + yield, data = hilo, CV = FALSE)
post_hoc
plot_lda <- data.frame(fertilizer = hilo$fertilizer, LD1 = predict(post_hoc)$x[, 1])
boxplot(LD1 ~ fertilizer, data = plot_lda, xlab = "fertilizer", ylab = "LD1")

## ---------------------------------------------------------------
## Part 3: In-class practice solution -- Fisher's iris data
## (one-way ANOVA + one-way MANOVA on Species)
## ---------------------------------------------------------------

data(iris)

# 1. Explore the data
summary(iris)
aggregate(cbind(Sepal.Length, Sepal.Width, Petal.Length, Petal.Width) ~ Species,
          data = iris, FUN = mean)
boxplot(Sepal.Length ~ Species, data = iris, main = "Sepal length by species")
boxplot(Petal.Length ~ Species, data = iris, main = "Petal length by species")

# 2. Individual (univariate) ANOVAs for each response
for (resp in c("Sepal.Length", "Sepal.Width", "Petal.Length", "Petal.Width")) {
  cat("\n---", resp, "---\n")
  print(summary(aov(reformulate("Species", response = resp), data = iris)))
}

# 3. One-way MANOVA across all four responses at once
iris_response <- with(iris, cbind(Sepal.Length, Sepal.Width, Petal.Length, Petal.Width))
iris.manova <- manova(iris_response ~ Species, data = iris)
summary(iris.manova, test = "Wilks")
summary(iris.manova, test = "Pillai")

# 4. Assumptions: equality of covariance matrices (Box's M) and a quick
# interaction/normality check is not applicable here (one factor only);
# normality of each response within each species is checked with Q-Q plots
boxM_stat(iris_response, iris$Species)
par(mfrow = c(2, 2))
for (resp in c("Sepal.Length", "Sepal.Width", "Petal.Length", "Petal.Width")) {
  qqnorm(iris[[resp]], main = resp); qqline(iris[[resp]])
}
par(mfrow = c(1, 1))

# 5. Post-hoc: the MANOVA and all four univariate ANOVAs are significant,
# so follow up with Tukey HSD per response and LDA for the joint picture
TukeyHSD(aov(Sepal.Length ~ Species, data = iris))
iris_lda <- lda(Species ~ Sepal.Length + Sepal.Width + Petal.Length + Petal.Width, data = iris)
iris_lda
