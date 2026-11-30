# =============================================================================
# DATA 3230: Data Visualization
# Module 7 -- Communicating Uncertainty and Distributions
# -----------------------------------------------------------------------------
# This module follows Dr. Austin R. Brown's DATA 3230 textbook Chapter 5
# ("Communicating Variation"), sections 5.4 (boxplots) and 5.5 (half-violin
# plots), directly in sequence. Sections 5.1 through 5.3.1 (time variables,
# time series, annotation, standard error) were already covered in Module 6,
# matching the course's own pre-existing split of his Chapter 5 across two
# modules. Only the dataset changes: ames_housing.csv (real home sale records)
# in place of his data, everything else -- the two chart families and the
# reasoning behind each -- is taught exactly as his chapter teaches it.
#
# Running question for this module: Within one real snapshot of the Ames,
# Iowa housing market, how does typical sale price, and the SPREAD of sale
# price, differ across house style, and how does the full shape of that
# spread compare between the two most common styles?
# =============================================================================

library(ggplot2)
library(readr)
library(scales)
library(see)        # new this module: provides geom_violinhalf(), the exact real
                     # function Brown's own chapter uses for this section (his
                     # section 5.5 pairs geom_violinhalf() with a thin, white
                     # geom_boxplot() layered on top). This course's version keeps
                     # that same two-layer combination, with this course's own
                     # colors, dollar-formatted axis, and real titles in place of
                     # his plain fill = "green".

# -----------------------------------------------------------------------------
# Step 1: Load the real data
# -----------------------------------------------------------------------------
housing <- read_csv("ames_housing.csv", show_col_types = FALSE)

nrow(housing)          # how many real sales this snapshot covers
table(housing$house_style)   # real counts per architectural style

# -----------------------------------------------------------------------------
# Step 2: Keep only the house styles with enough real sales to summarize
# honestly. Three styles (2.5Unf, 1.5Unf, 2.5Fin) have fewer than 25 real
# sales each in this dataset; a boxplot built on that few points shows a
# shape that is mostly sampling noise, not a real style-level pattern. This
# is a real, live-checked data decision, not an arbitrary filter -- the five
# kept styles are the only ones with enough real sales (66 or more) to trust.
# -----------------------------------------------------------------------------
table(housing$house_style)   # look again before deciding the cutoff

keep_styles <- c("1Story", "2Story", "1.5Fin", "SLvl", "SFoyer")
housing_styles <- housing[housing$house_style %in% keep_styles, ]
housing_styles$house_style <- factor(housing_styles$house_style, levels = keep_styles)

nrow(housing_styles)          # how many real sales remain after the real filter
table(housing_styles$house_style)

# =============================================================================
# Section 1 (Brown 5.4): Boxplots -- comparing a numeric variable's SPREAD
# across several real groups at once
# =============================================================================

# ---- Raw numeric summary (rough, default print) ----------------------------
# aggregate() + a function returning a vector is base R's version of Brown's
# rstatix::get_summary_stats() grouped call -- this course has not introduced
# rstatix anywhere, and every number here is one line of base R (median(),
# quantile(), length()), so there is no real need for a new dependency just
# for this summary.
box_stats_raw <- aggregate(
  sale_price ~ house_style,
  data = housing_styles,
  FUN = function(x) c(
    n      = length(x),
    median = median(x),
    q1     = unname(quantile(x, 0.25)),
    q3     = unname(quantile(x, 0.75))
  )
)
box_stats_raw   # default print: a matrix crammed inside one data frame column

# ---- Professionally formatted version of the same real numbers -------------
box_stats <- data.frame(
  house_style = box_stats_raw$house_style,
  n           = box_stats_raw$sale_price[, "n"],
  median      = box_stats_raw$sale_price[, "median"],
  q1          = box_stats_raw$sale_price[, "q1"],
  q3          = box_stats_raw$sale_price[, "q3"]
)
box_stats$iqr <- box_stats$q3 - box_stats$q1
box_stats <- box_stats[order(-box_stats$median), ]

box_stats_display <- data.frame(
  `House Style` = as.character(box_stats$house_style),
  `n`           = box_stats$n,
  `Median`      = dollar(box_stats$median),
  `1st Quartile` = dollar(box_stats$q1),
  `3rd Quartile` = dollar(box_stats$q3),
  `IQR`         = dollar(box_stats$iqr),
  check.names = FALSE
)
print(box_stats_display, row.names = FALSE)

# ---- Raw boxplot (rough: default order, default theme, plain axis) ---------
p_box_raw <- ggplot(housing_styles, aes(x = house_style, y = sale_price)) +
  geom_boxplot()
ggsave("module7_box_raw.png", p_box_raw, width = 9, height = 6, dpi = 200)

# ---- Professionally formatted boxplot ---------------------------------------
# Ordered by real median (highest first), dollar-formatted axis, real counts
# labeled under each box, theme_classic() to match this module's own Module 6
# precedent (which itself matched Brown's own styling choice).
style_order <- as.character(box_stats$house_style)   # already sorted by median, desc
housing_styles$house_style <- factor(housing_styles$house_style, levels = style_order)

n_labels <- setNames(paste0("n = ", box_stats$n), as.character(box_stats$house_style))

p_box_final <- ggplot(housing_styles, aes(x = house_style, y = sale_price, fill = house_style)) +
  geom_boxplot(outlier.alpha = 0.4, outlier.size = 1.2, show.legend = FALSE) +
  scale_y_continuous(labels = label_dollar()) +
  scale_fill_manual(values = c("#27496D", "#4C7F9A", "#7FB8C4", "#A6D3D9", "#D4ECEE")) +
  labs(
    title = "Home Sale Price by House Style, Ames, Iowa",
    subtitle = "Ordered by real median sale price; the 3 rarest styles (fewer than 25 real sales each) are excluded",
    x = "House Style",
    y = "Sale Price"
  ) +
  theme_classic()
ggsave("module7_box_final.png", p_box_final, width = 9, height = 6, dpi = 200)

# =============================================================================
# Section 2 (Brown 5.5): Half-violin plots -- seeing the full real SHAPE of
# two distributions side by side, not just their quartiles
# =============================================================================

# A boxplot's five numbers can hide real shape: two groups can share a
# median and an IQR while one is a single hump and the other is two humps
# (bimodal). The real two largest styles in this snapshot, 1Story and
# 2Story, are exactly the pair this module uses to show that directly.
two_styles <- housing_styles[housing_styles$house_style %in% c("1Story", "2Story"), ]
two_styles$house_style <- factor(two_styles$house_style, levels = c("1Story", "2Story"))

nrow(two_styles)              # real combined n for the two-group comparison
table(two_styles$house_style) # real n for each of the two real groups

# ---- Raw half-violin (rough: default color, no labels, default theme) ------
p_half_raw <- ggplot(two_styles, aes(x = house_style, y = sale_price)) +
  geom_violinhalf()
ggsave("module7_half_violin_raw.png", p_half_raw, width = 7, height = 6, dpi = 200)

# ---- Professionally formatted half-violin plot ------------------------------
# geom_violinhalf() for the real shape, a thin geom_boxplot() layered on top
# for the real quartiles in the same chart -- exactly Brown's own two-layer
# combination -- with this module's own colors, a dollar-formatted axis, and
# a real, descriptive title in place of his plain fill = "green".
p_half_final <- ggplot(two_styles, aes(x = house_style, y = sale_price, fill = house_style)) +
  geom_violinhalf(alpha = 0.85, color = "#27496D") +
  geom_boxplot(width = 0.1, fill = "white", outlier.alpha = 0.4, outlier.size = 1.2, show.legend = FALSE) +
  scale_fill_manual(values = c("1Story" = "#27496D", "2Story" = "#7FB8C4"), name = "House Style") +
  scale_y_continuous(labels = label_dollar()) +
  labs(
    title = "Sale Price Shape: 1-Story vs. 2-Story Homes",
    subtitle = "Ames, Iowa -- the two most common real house styles in this snapshot",
    x = "House Style",
    y = "Sale Price"
  ) +
  theme_classic() +
  theme(legend.position = "none")
ggsave("module7_half_violin_final.png", p_half_final, width = 9, height = 6, dpi = 200)

# ---- Real summary numbers for the two-group half-violin comparison ---------
half_stats_raw <- aggregate(
  sale_price ~ house_style,
  data = two_styles,
  FUN = function(x) c(
    n = length(x), median = median(x),
    q1 = unname(quantile(x, 0.25)), q3 = unname(quantile(x, 0.75))
  )
)
half_stats_raw

cat("All Module 7 charts written.\n")
