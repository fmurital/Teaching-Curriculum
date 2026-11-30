# Lab 6 (Guided): Annotating a Time Series

## Learning Objectives

By the end of this lab, you will be able to build a continuous numeric time index from separate year and month columns, aggregate real data to one row per real calendar month, plot a time series with `geom_point()` and `geom_line()`, annotate its real highest and lowest points step by step until the annotation is actually readable, and add a standard-error band using a real, computed value instead of an assumed one.

## Dataset

This lab uses `ames_housing.csv`, the same real, 2,413-row Ames, Iowa home-sale dataset used since Module 1. Full source and license details are in `Curriculum_Resources/Datasets/README.md`.

## Instructions

1. Load the packages this lab needs: `library(ggplot2)`, `library(readr)`, `library(scales)`, and `library(ggrepel)`.
2. Load the housing data: `housing <- read_csv("ames_housing.csv")`.
3. Build `time_index <- yr_sold + (mo_sold - 1) / 12`. Before doing anything else, run `range(housing$yr_sold)` and `range(housing$mo_sold)` and look closely at what they actually return.
4. Aggregate to one row per real calendar month using `aggregate()` three times (mean, sd, and length of `sale_price`, grouped by `time_index`), and combine the three results into one data frame with a `se_price` column computed as `sd_price / sqrt(n)`.
5. Plot the real monthly averages with `geom_point() + geom_line()`.
6. Find the single real highest- and lowest-average months and annotate both with `geom_text()`, first using the raw, unrounded value with no other changes, and look closely at what happens to the longer of the two labels.
7. Fix what you noticed in step 6 using `round()`, `vjust`, and `scale_y_continuous(limits = ...)`, the same tools Module 5 used to fix a clipped label.
8. Replace the bare rounded number with a real, descriptive two-line label built using `ifelse()` and `paste0()`.
9. Upgrade the descriptive label to `ggrepel::geom_label_repel()`, choosing your own `family`, `color`, `fontface`, `size`, and `nudge_y`.
10. Add a standard-error band to the original point-and-line chart using `geom_errorbar()`.

## Guidance

Step 3's `range()` check is not busywork. This course's own `ames_housing.csv` turns out to stop in July 2010, not December, and the only way to know that for certain is to actually check the real range of the data rather than assume a round five-year window because the subtitle you might otherwise write says so.

Step 6's clipped label is a real, reproducible problem: the raw `mean_price` value for the real highest month is long enough that `geom_text()`'s default label placement runs it straight into the line sitting right next to it. You are not fixing a mistake you made; you are fixing a real limitation of printing a long, unrounded number directly onto a crowded part of the chart.

## Reflection Questions

1. What is the real highest-average month in this data, and what is the real lowest-average month? How many real sales does each of those two averages actually rest on, and does that difference change how much you trust each number?
2. `se_price` is computed directly from `sd_price` and `n` in one line of base R instead of through a dedicated summary-statistics package. Explain, in your own words, why a month with a small `n` ends up with a larger standard error than a month with a large `n`, using two real months from your own output as your example.
3. `geom_label_repel()` draws a thin connecting line from a nudged label back to its real point. Why does that connecting line matter for a reader, compared to a label that has simply been moved without any visible link back to the point it describes?

## Extensions

If you finish early, compute the real monthly average and standard error for `gr_liv_area` (above-ground living area) instead of `sale_price`, using the same `time_index`, and compare whether living area shows the same real dip around 2009-2010 that sale price does.
