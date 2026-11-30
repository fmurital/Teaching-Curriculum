# Lab 7 (Guided): Comparing Real Distributions

## Learning Objectives

By the end of this lab, you will be able to filter a real dataset down to the groups with enough observations to summarize honestly, build a grouped boxplot ordered by a real summary statistic rather than left in default alphabetical order, and build a half-violin plot that shows a distribution's full real shape rather than only its five-number summary.

## Dataset

This lab uses `ames_housing.csv`, the same real, 2,413-row Ames, Iowa home-sale dataset used since Module 1. Full source and license details are in `Curriculum_Resources/Datasets/README.md`.

## Instructions

1. Load the packages this lab needs: `library(ggplot2)`, `library(readr)`, `library(scales)`, and `library(see)`.
2. Load the housing data: `housing <- read_csv("ames_housing.csv")`.
3. Run `table(housing$house_style)` and look closely at the real counts. Decide, and write down, your own cutoff for how few real sales is too few to trust a boxplot built on that group.
4. Filter to the house styles that pass your cutoff, and convert `house_style` to a factor.
5. Use `aggregate()` to compute the real `n`, median, 1st quartile, and 3rd quartile of `sale_price` for each kept style, and print the result.
6. Build a raw boxplot with `geom_boxplot()` using the kept styles in whatever order R assigns by default.
7. Reorder the `house_style` factor by real median sale price (highest first), and rebuild the boxplot with a dollar-formatted y-axis, a fill color per style, and a real title and subtitle.
8. Pick the two real styles with the most sales and filter down to just those two.
9. Build a raw half-violin plot with `see::geom_violinhalf()` using the two filtered styles.
10. Add a thin, white `geom_boxplot(width = 0.1)` layered on top of the half-violin, a dollar-formatted y-axis, fill colors matching step 7, and a real title and subtitle.

## Guidance

Step 3's cutoff decision is not busywork. This module's own build found that 3 of the 8 real house styles have fewer than 25 real sales each, and chose 25 as the real cutoff for that reason; your own cutoff does not have to match that exact number, but it should be a decision you can defend by pointing at the real counts `table()` actually returned, not a number picked before looking.

Step 7's reordering matters because the default alphabetical order a factor gets by default has nothing to do with the real pattern in the data. Look at the raw boxplot from step 6 and the reordered one from step 7 side by side, and notice how much easier the real pattern (that median sale price mostly tracks how many stories a house has) is to see once the boxes are actually ordered by what they show.

## Reflection Questions

1. How many real house styles did your own cutoff in step 3 keep, and how many did it exclude? Would a reader looking only at your final boxplot know that styles were excluded, unless you told them in a subtitle or caption?
2. The two real styles this module itself uses for the half-violin plot, `1Story` and `2Story`, have real medians of $150,750 and $188,000. Look at your own half-violin plot. Do the two real shapes look like they come from populations with the same amount of spread, or different amounts, and what in the plot itself tells you that?
3. `see::geom_violinhalf()` paired with a thin `geom_boxplot()` shows both a distribution's real shape and its real five-number summary in the same chart. Name one thing a reader can see from the half-violin shape that they could not see from the boxplot alone.

## Extensions

If you finish early, rebuild both charts using `gr_liv_area` (above-ground living area) instead of `sale_price`, and compare whether the same two house styles you used for the half-violin plot show a similar or different real shape difference in living area versus sale price.
