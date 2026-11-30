# ============================================================
# DATA 3230: Module 8 -- Communicating Association: Quantitative Relationships
# Follows Dr. Austin R. Brown's Ch. 6 ("Communicating Association Between
# Variables"), section 6.2 only (scatterplots, regression line + equation,
# faceting). Section 6.3 (categorical association, bar charts) belongs to
# Module 9, matching the course's own pre-existing folder structure, which
# already splits his Chapter 6 across two modules the same way Modules 6-7
# split his Chapter 5.
#
# Every number below is real, live-verified output from ames_housing.csv.
# ============================================================

library(ggplot2)
library(scales)
library(ggpubr)

housing <- read.csv("ames_housing.csv")

cat("\n==== SECTION 0: A first look ====\n")
cat("\nnrow(housing)\n")
print(nrow(housing))
cat("\nstr(housing[, c('gr_liv_area','sale_price','yr_sold')])\n")
str(housing[, c("gr_liv_area", "sale_price", "yr_sold")])

# ============================================================
# SECTION 1: The scatterplot itself (raw, then polished)
# ============================================================

cat("\n==== SECTION 1: The raw scatterplot ====\n")

p_scatter_raw <- ggplot(housing, aes(x = gr_liv_area, y = sale_price)) +
  geom_point()

ggsave("module8_scatter_raw.png", p_scatter_raw, width = 9, height = 6, dpi = 150)

cat("\nRaw correlation, unrounded:\n")
raw_cor <- cor(housing$gr_liv_area, housing$sale_price)
print(raw_cor)

cat("\n==== SECTION 1 (polished): Titled, themed, dollar-formatted scatterplot ====\n")

p_scatter_final <- ggplot(housing, aes(x = gr_liv_area, y = sale_price)) +
  geom_point(alpha = 0.4, color = "#27496D") +
  scale_y_continuous(labels = label_dollar()) +
  labs(
    x = "Above-Ground Living Area (sq ft)",
    y = "Sale Price",
    title = "Association Between Living Area and Sale Price",
    subtitle = paste0("Ames, Iowa -- ", nrow(housing), " real home sales")
  ) +
  theme_classic()

ggsave("module8_scatter_final.png", p_scatter_final, width = 9, height = 6, dpi = 150)

cat("\nRounded correlation for reporting:\n")
print(round(raw_cor, 3))

# ============================================================
# SECTION 2: Regression line + equation (raw lm() output, then polished)
# ============================================================

cat("\n==== SECTION 2 (raw): lm() summary ====\n")

fit <- lm(sale_price ~ gr_liv_area, data = housing)
print(summary(fit))

cat("\n==== SECTION 2 (polished): Scatterplot with regression line and equation ====\n")

p_reg_final <- ggplot(housing, aes(x = gr_liv_area, y = sale_price)) +
  geom_point(alpha = 0.4, color = "#27496D") +
  geom_smooth(method = "lm", se = FALSE, color = "#E4572E") +
  stat_regline_equation(label.x = 3500, label.y = 650000, size = 4) +
  scale_y_continuous(labels = label_dollar()) +
  labs(
    x = "Above-Ground Living Area (sq ft)",
    y = "Sale Price",
    title = "A Simple Linear Regression Line, Fit to the Real Data",
    subtitle = paste0("Ames, Iowa -- ", nrow(housing), " real home sales")
  ) +
  theme_classic()

ggsave("module8_regression_final.png", p_reg_final, width = 9, height = 6, dpi = 150)

cat("\nIntercept and slope, rounded for reporting:\n")
coefs <- coef(fit)
cat("Intercept:", round(coefs[1], 2), "\n")
cat("Slope (per sq ft):", round(coefs[2], 2), "\n")
cat("R-squared:", round(summary(fit)$r.squared, 4), "\n")

# ============================================================
# SECTION 3: Faceting the scatterplot by real calendar year
# ============================================================

cat("\n==== SECTION 3 (raw): real sale counts per year ====\n")
print(table(housing$yr_sold))

cat("\n==== SECTION 3: Faceted scatterplot, one panel per real calendar year ====\n")

p_facet <- ggplot(housing, aes(x = gr_liv_area, y = sale_price, color = factor(yr_sold))) +
  geom_point(alpha = 0.5) +
  geom_smooth(method = "lm", se = FALSE, color = "black", linewidth = 0.6) +
  facet_grid(~yr_sold) +
  scale_y_continuous(labels = label_dollar()) +
  labs(
    x = "Above-Ground Living Area (sq ft)",
    y = "Sale Price",
    title = "The Same Real Association, Faceted by Calendar Year",
    subtitle = "Ames, Iowa, 2006-2010",
    color = "Year Sold"
  ) +
  theme_bw() +
  theme(legend.position = "none")

ggsave("module8_facet_final.png", p_facet, width = 11, height = 5, dpi = 150)

cat("\n==== SECTION 3: Real per-year correlation ====\n")
year_cors <- sapply(split(housing, housing$yr_sold), function(d) cor(d$gr_liv_area, d$sale_price))
print(round(year_cors, 3))

cat("\n==== Done. ====\n")
