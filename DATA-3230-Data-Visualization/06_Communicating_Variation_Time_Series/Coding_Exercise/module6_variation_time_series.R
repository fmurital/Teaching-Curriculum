# Module 6: Communicating Variation (Time Series)
# Data Visualization (DATA 3230)
#
# This module runs entirely on the housing dataset (ames_housing.csv), per
# the course's one-dataset lecture rule. Every chart and every printed
# number below comes from that one real file; nothing here is simulated.
# Run this script yourself to reproduce every number and chart on the
# Module 6 slides.
#
# Follows Dr. Austin R. Brown's DATA 3230 textbook, Ch. 5 ("Communicating
# Variation"), sections 5.1-5.3.1 only (5.4 boxplots and 5.5 half-violin
# plots belong to Module 7). His chapter uses MLB pitcher strikeout rate
# by season (1910-2023, Lahman::Pitching, a tidyverse/rstatix pipeline);
# this script uses real estate conditions instead: Ames, Iowa's own
# housing market across the lead-up to and depth of the 2006 through mid-2010 window
# that includes the 2008 financial crisis, using this course's established
# base-R aggregate() style instead of his dplyr/rstatix pipeline.

library(ggplot2)
library(readr)
library(scales)
library(ggrepel)

housing <- read_csv("ames_housing.csv", show_col_types = FALSE)

theme_deck <- theme_classic(base_size = 13) +
  theme(plot.title = element_text(face = "bold"))

# ------------------------------------------------------------------
# Running question for this module: how did the average home sale price
# in Ames, Iowa change month to month from January 2006 through July
# 2010 -- a window that includes the lead-up to and depth of the 2008
# financial crisis? mo_sold and yr_sold have not been used in this course
# before; every prior module used a categorical column, not a time one.
# ------------------------------------------------------------------

# Step 1: build a continuous numeric time index (year + fraction of year),
# the same role Brown's yearID plays, so scale_x_continuous() behaves
# exactly as his chapter teaches.
housing$time_index <- housing$yr_sold + (housing$mo_sold - 1) / 12

# Step 2: aggregate to one row per real calendar month -- mean, sd, and n,
# mirroring his group_by()+summarize() step with this course's base-R style.
monthly_mean <- aggregate(sale_price ~ time_index, data = housing, FUN = mean)
monthly_sd   <- aggregate(sale_price ~ time_index, data = housing, FUN = sd)
monthly_n    <- aggregate(sale_price ~ time_index, data = housing, FUN = length)

monthly <- data.frame(
  time_index = monthly_mean$time_index,
  mean_price = monthly_mean$sale_price,
  sd_price   = monthly_sd$sale_price,
  n          = monthly_n$sale_price
)
monthly$se_price <- monthly$sd_price / sqrt(monthly$n)
monthly <- monthly[order(monthly$time_index), ]

nrow(monthly)              # real number of real calendar months with a sale
range(monthly$time_index)  # real time span this data actually covers
print(head(monthly, 3))
print(tail(monthly, 3))

# ------------------------------------------------------------------
# Segment A, Step 1: the time series plot itself -- geom_point() +
# geom_line(), exactly Brown's 5.3 structure.
# ------------------------------------------------------------------
p_timeseries <- ggplot(monthly, aes(x = time_index, y = mean_price)) +
  geom_point() +
  geom_line() +
  labs(
    title = "Average Home Sale Price by Month, Ames, Iowa",
    subtitle = "January 2006 through July 2010",
    x = "Year", y = "Average Sale Price"
  ) +
  theme_deck
ggsave("module6_timeseries.png", p_timeseries, width = 9, height = 6, dpi = 200)

# ------------------------------------------------------------------
# Segment A, Step 2: find the real highest- and lowest-average months,
# exactly Brown's minmax approach in 5.3.0.1.
# ------------------------------------------------------------------
minmax <- monthly[monthly$mean_price == min(monthly$mean_price) |
                   monthly$mean_price == max(monthly$mean_price), ]
print(minmax)

# First annotation attempt: geom_text() with the raw, unrounded value --
# exactly the problem Brown's chapter runs into (too many digits, labels
# sitting on top of the line).
p_annotated_raw <- p_timeseries +
  geom_text(aes(label = mean_price), data = minmax)
ggsave("module6_annotated_raw.png", p_annotated_raw, width = 9, height = 6, dpi = 200)

# Fix: round(), vjust to lift the label off the point, and
# scale_y_continuous(limits = ...) to give the labels room, exactly his
# cb8-equivalent fix.
p_annotated_fixed <- p_timeseries +
  geom_text(aes(label = round(mean_price, 0)), vjust = -1, data = minmax) +
  scale_y_continuous(limits = c(100000, 230000), labels = label_dollar())
ggsave("module6_annotated_fixed.png", p_annotated_fixed, width = 9, height = 6, dpi = 200)

# Context fix: real, descriptive labels instead of a bare number, built
# with ifelse() (this course's base-R equivalent of his case_when()+paste()).
minmax$label <- ifelse(
  minmax$mean_price == max(minmax$mean_price),
  paste0("Highest Average Price\n", label_dollar()(round(minmax$mean_price, 0))),
  paste0("Lowest Average Price\n", label_dollar()(round(minmax$mean_price, 0)))
)
print(minmax[, c("time_index", "mean_price", "label")])

p_annotated_context <- p_timeseries +
  geom_text(aes(label = label), vjust = -1, data = minmax) +
  scale_y_continuous(limits = c(100000, 240000), labels = label_dollar()) +
  scale_x_continuous(limits = c(2005.7, 2010.9), breaks = seq(2006, 2010, by = 1))
ggsave("module6_annotated_context.png", p_annotated_context, width = 9, height = 6, dpi = 200)

# Repel fix: ggrepel::geom_label_repel(), exactly Brown's final annotation
# upgrade -- family, color, fontface, size, nudge_y, alpha all real
# arguments from his own chapter.
p_annotated_repel <- p_timeseries +
  geom_label_repel(aes(label = label), family = "serif", color = "#27496D",
                    fontface = "bold", size = 3.2, nudge_y = 25000,
                    alpha = 0.9, data = minmax) +
  scale_y_continuous(limits = c(100000, 240000), labels = label_dollar()) +
  scale_x_continuous(limits = c(2005.7, 2010.9), breaks = seq(2006, 2010, by = 1)) +
  labs(title = "Average Home Sale Price by Month, Ames, Iowa",
       subtitle = "January 2006 through July 2010", x = "Year", y = "Average Sale Price")
ggsave("module6_annotated_repel.png", p_annotated_repel, width = 9, height = 6, dpi = 200)

# ------------------------------------------------------------------
# Segment B: standard error per month, exactly Brown's 5.3.1 -- this
# module computes se_price directly (sd/sqrt(n), real descriptive
# statistics) instead of his rstatix::get_summary_stats() call, since
# this course has not introduced rstatix and the formula is one line in
# base R; the plotting that follows is identical to his: geom_point() +
# geom_errorbar(ymin = mean - se, ymax = mean + se) + geom_line().
# ------------------------------------------------------------------
summary(monthly$se_price)  # real spread of how tiny/large these SEs are
summary(monthly$n)         # real spread of how many sales fed each month's mean

p_errorbars <- ggplot(monthly, aes(x = time_index, y = mean_price)) +
  geom_point() +
  geom_errorbar(aes(ymin = mean_price - se_price, ymax = mean_price + se_price)) +
  geom_line() +
  scale_y_continuous(labels = label_dollar()) +
  labs(title = "Average Home Sale Price by Month, With Standard Error",
       subtitle = "January 2006 through July 2010", x = "Year", y = "Average Sale Price") +
  theme_deck
ggsave("module6_errorbars.png", p_errorbars, width = 9, height = 6, dpi = 200)

cat("All Module 6 charts written.\n")
