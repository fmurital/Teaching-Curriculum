# Lab 5 (Guided): Finishing a Chart

## Learning Objectives

By the end of this lab, you will be able to annotate a bar chart with its real values, fix an axis that is clipping real information, remove a redundant legend or axis element, and apply a deliberate color palette instead of a default one.

## Dataset

This lab uses `ames_housing.csv`, the same real, 2,413-row Ames, Iowa home-sale dataset from Modules 1 through 4. Full source and license details are in `Curriculum_Resources/Datasets/README.md`.

## Instructions

1. Load the packages this lab needs: `library(ggplot2)`, `library(readr)`, `library(scales)`, `library(viridis)`, and `library(RColorBrewer)`.
2. Load the housing data: `housing <- read_csv("ames_housing.csv")`.
3. Compute the real average `sale_price` for each of the eight real `house_style` categories, using `aggregate()`, and round it to the nearest dollar.
4. Build a bar chart of this result with `coord_flip()`, and annotate every bar with its real dollar value using `geom_text()` and `label_dollar()`. Use `hjust = 0` (the default) and look closely at the tallest bar before moving on.
5. Fix whatever you noticed in step 4 using `scale_y_continuous(limits = ...)`. Add custom tick breaks every $50,000 and a dollar-formatted axis using the same `scale_y_continuous()` call's `breaks` and `labels` arguments.
6. Style the annotation text and the axis text with a font family and face of your choice (anything other than the default `"sans"`/`"plain"` combination), using `family` and `fontface` inside `geom_text()` and inside `theme()`'s axis text elements.
7. Map `house_style` onto `fill` inside `aes()`, give the legend a clean title with `labs(fill = ...)`, and remove whichever axis element is now saying the same thing the legend already says.
8. Rebuild the finished chart's color three ways: once with `scale_fill_viridis(discrete = TRUE)`, once with `scale_fill_brewer(palette = "Set2")`, and once with your own `scale_fill_manual()` palette using a named vector you build yourself.

## Guidance

Step 4's clipped label is a real, reproducible problem, not a mistake you made: `hjust = 0` anchors a label's left edge at the bar's end, so on the longest bar in this data, the label runs straight into the edge of the plot. You are not fixing a bug in your own code; you are fixing a real limitation of the default view window.

Step 7 has one genuine trap. `theme()` axis elements (`axis.text.x`, `axis.text.y`, and their `.title` versions) target the chart's final, on-screen position, not the original `x`/`y` aesthetic, even after `coord_flip()`. If blanking one axis's text does not visibly change anything, you are blanking the wrong one; try the other `.x`/`.y` pair and look at the rendered chart again before moving on.

## Reflection Questions

1. Which house style had the single highest real average sale price in this data? How many real sales does that average actually rest on, and does that change how much you trust the number?
2. Explain, in your own words, why `scale_y_continuous()` and `theme()` axis elements behave differently after `coord_flip()`, using what actually happened in step 7 as your example.
3. `RColorBrewer::brewer.pal.info` marks some palettes as colorblind-safe and others not. Why does that distinction matter more for a qualitative (categorical) fill like `house_style` than it would for a plot that uses only one fixed color?

## Extensions

If you finish early, repeat steps 3 through 5 using `overall_qual` (the 1-to-10 quality rating) instead of `house_style` as the grouping variable, grouped into three bins of your own choosing (for example, 1 through 4, 5 through 7, and 8 through 10), and compare whether a quantitative fill changes which palette type (sequential or diverging, instead of qualitative) is the right choice.
