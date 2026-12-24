# Module 3: Visualizing Multivariate Data
# Part 1 - the nutrient.txt worked example
#
# Reproduces every number shown on the slides for the real "Women's Health
# Survey" nutrition data: the sample mean vector, the covariance matrix, the
# correlation matrix, total variation (trace), generalized variance
# (determinant), and the skewness comparison behind the four normalizing
# transformations (raw, sqrt, fourth root, log). Run top to bottom to see the
# same numbers shown on the slides. Students may use R, Python, SAS, or any
# language they prefer; this script shows the R version.

nutrient <- read.table("nutrient.txt",
                        col.names = c("id", "calcium", "iron", "protein", "vitA", "vitC"))
nutrient$id <- NULL
nrow(nutrient)   # should be 737

# ---- 1. Sample mean vector ----
colMeans(nutrient)
# calcium ~ 624.05, iron ~ 11.13, protein ~ 65.80, vitA ~ 839.64, vitC ~ 78.93

# ---- 2. Sample covariance matrix ----
S <- cov(nutrient)
round(S, 1)

# ---- 3. Sample correlation matrix ----
R <- cor(nutrient)
round(R, 3)
# the strongest pairwise correlation should be iron and protein (~0.623)

# ---- 4. Total variation and generalized sample variance ----
total_variation <- sum(diag(S))
total_variation            # should be about 2.83 million

gsv <- det(S)
gsv                         # should be about 2.83e19 (dominated by vitamin A's scale)

# ---- 5. Finding a normalizing transformation for calcium ----
# Calcium is right-skewed (see the slide histogram). Compare the skewness of
# four candidate transformations to see which one is closest to symmetric.
skewness <- function(x) {
  x <- x - mean(x)
  (sum(x^3) / length(x)) / (sum(x^2) / length(x))^1.5
}

calcium <- nutrient$calcium
skewness(calcium)              # raw calcium: should be about 1.31 (right-skewed)
skewness(sqrt(calcium))         # sqrt(calcium): should be about 0.38
skewness(calcium^(1 / 4))       # calcium^(1/4): should be about -0.13 (closest to symmetric)
skewness(log(calcium))          # log(calcium): should be about -0.85 (overshoots)
