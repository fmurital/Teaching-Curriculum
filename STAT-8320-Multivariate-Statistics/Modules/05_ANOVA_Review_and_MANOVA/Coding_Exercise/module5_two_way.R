# STAT 8320 -- Module 5 Coding Exercise, Part B
# Two-Way ANOVA and Two-Way MANOVA
#
# Source: the course's own "Two-Way-ANOVA-and-MANOVA.docx" R tutorial.
# Two real datasets are used:
#
#  1. festuca: a 2x2 factorial experiment (soil pH x presence/absence of
#     the heather Calluna vulgaris) on the dry-weight yield of the grass
#     Festuca ovina, 5 replicate pots per treatment combination (20 rows
#     total). Real data, shipped alongside this script as FESTUCA.CSV
#     (the course's own file).
#  2. peanuts: a two-way MANOVA example (3 peanut varieties x 2
#     locations, 3 response variables: y, smk, w), from
#     http://ritsokiguess.site/datafiles/peanuts.txt -- hardcoded below
#     since the dataset is tiny and the values are fully given in the
#     course's own tutorial document.
#
# Students may use R, Python, SAS, or any language they prefer for their
# own coding exercise; this script demonstrates the R approach.

library(car)     # Anova(), Manova()
library(MASS)    # lda()

## ---------------------------------------------------------------
## Part 1: Two-way ANOVA -- Festuca yield by soil pH and Calluna
## ---------------------------------------------------------------

festuca <- read.csv("FESTUCA.CSV")
str(festuca)

# Visualize: boxplot of Weight by Calluna, coloured by pH
boxplot(Weight ~ Calluna * pH, data = festuca,
        main = "Festuca dry weight by Calluna presence and soil pH",
        xlab = "Calluna x pH", ylab = "Dry weight (g)")

# Fit the two-way ANOVA model (with interaction)
festuca_model <- lm(Weight ~ pH + Calluna + pH:Calluna, data = festuca)
festuca_model

# Diagnostics
par(mfrow = c(1, 2))
plot(festuca_model, which = 2)   # normal Q-Q
plot(festuca_model, which = 3)   # scale-location
par(mfrow = c(1, 1))

# ANOVA table: main effects and interaction
anova(festuca_model)

# Interaction plot
festuca_means <- aggregate(Weight ~ Calluna + pH, data = festuca, FUN = mean)
interaction.plot(festuca_means$Calluna, festuca_means$pH, festuca_means$Weight,
                  xlab = "Calluna", ylab = "Mean Weight", trace.label = "pH",
                  type = "b", pch = c(1, 19))

# Multiple comparisons on the interaction (since it is significant)
festuca_aov <- aov(festuca_model)
TukeyHSD(festuca_aov, which = "pH:Calluna")

## ---------------------------------------------------------------
## Part 2: Two-way MANOVA -- peanuts (location x variety)
## ---------------------------------------------------------------

# Rows 1-6 are given to full precision in the course tutorial (via its
# head(response) printout); rows 7-12 are given only to the tutorial's
# default 3-significant-figure print rounding (its summary tibble never
# shows their full decimals), so those six rows are entered at that
# rounded precision rather than invented to extra decimal places. This
# means a live run here reproduces rows 1-6 exactly but may differ from
# the tutorial's own MANOVA output in the last reported digit because of
# that rounding in rows 7-12 -- noted here rather than silently papered
# over.
peanuts <- data.frame(
  obs = 1:12,
  location = factor(c(1, 1, 2, 2, 1, 1, 2, 2, 1, 1, 2, 2)),
  variety = factor(c(5, 5, 5, 5, 6, 6, 6, 6, 8, 8, 8, 8)),
  y = c(195.3, 194.3, 189.7, 180.4, 203.0, 195.9, 203, 198, 194, 187, 202, 200),
  smk = c(153.1, 167.7, 139.5, 121.1, 156.8, 166.0, 166, 162, 164, 165, 167, 174),
  w = c(51.4, 53.7, 55.5, 44.4, 49.8, 45.8, 60.4, 54.1, 57.8, 58.6, 65, 67.2)
)

response <- with(peanuts, cbind(y, smk, w))

# Interaction plots for each response
interaction.plot(peanuts$location, peanuts$variety, peanuts$y,
                  xlab = "location", ylab = "y", trace.label = "variety", type = "b")
interaction.plot(peanuts$location, peanuts$variety, peanuts$smk,
                  xlab = "location", ylab = "smk", trace.label = "variety", type = "b")
interaction.plot(peanuts$location, peanuts$variety, peanuts$w,
                  xlab = "location", ylab = "w", trace.label = "variety", type = "b")

# Two-way MANOVA with interaction
peanuts.1 <- lm(response ~ location * variety, data = peanuts)
peanuts.2 <- Manova(peanuts.1)
summary(peanuts.2)

# Box's M tests for homogeneity of covariance matrices (one per factor)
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
boxM_stat(response, peanuts$location)
boxM_stat(response, peanuts$variety)

# Post-hoc: linear discriminant analysis on location, and on the
# location-by-variety interaction cells
post_hoc_loc <- lda(peanuts$location ~ peanuts$y + peanuts$smk + peanuts$w, CV = FALSE)
post_hoc_loc

peanuts$inter <- interaction(peanuts$location, peanuts$variety)
post_hoc_int <- lda(peanuts$inter ~ peanuts$y + peanuts$smk + peanuts$w, CV = FALSE)
post_hoc_int

## ---------------------------------------------------------------
## Part 3: In-class practice solution -- Soils data (carData package)
## Two-way ANOVA for pH, Dens, Conduc + a joint two-way MANOVA
## ---------------------------------------------------------------

data(Soils, package = "carData")
str(Soils)

# 1. Explore
aggregate(cbind(pH, Dens, Conduc) ~ Contour + Depth, data = Soils, FUN = mean)
boxplot(pH ~ Contour, data = Soils, main = "Soil pH by contour")
boxplot(pH ~ Depth, data = Soils, main = "Soil pH by depth")

# 2-4. Individual two-way ANOVAs for pH, Dens, Conduc
for (resp in c("pH", "Dens", "Conduc")) {
  cat("\n=== Response:", resp, "===\n")
  mod <- lm(reformulate("Contour * Depth", response = resp), data = Soils)
  print(anova(mod))
}

# 6. Post-hoc for the significant response(s) -- example for pH
pH_aov <- aov(pH ~ Contour * Depth, data = Soils)
TukeyHSD(pH_aov, which = "Contour")

# 7. Joint two-way MANOVA across all three responses
soils_response <- with(Soils, cbind(pH, Dens, Conduc))
soils.1 <- lm(soils_response ~ Contour * Depth, data = Soils)
soils.2 <- Manova(soils.1)
summary(soils.2)

# 8. Assumption check: Box's M for Contour
boxM_stat(soils_response, Soils$Contour)

# 9. Post-hoc: LDA using Contour as the grouping factor
soils_lda <- lda(Contour ~ pH + Dens + Conduc, data = Soils)
soils_lda
