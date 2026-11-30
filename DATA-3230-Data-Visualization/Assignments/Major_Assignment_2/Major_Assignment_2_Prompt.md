# DATA 3230 Major Assignment 2

Covers Modules 5-7: Legends, Colors, Fonts, and Axes; Communicating Variation (Time Series); Communicating Uncertainty and Distributions.

Use the real `ames_housing.csv` dataset (the same file used in every Module 5-7 lecture and lab). This assignment asks you to apply the exact techniques taught across these three modules to real columns and real groupings that were **not** used in the lecture examples, Major Assignment 1, or the Midterm Project, so copying that code directly will not produce the right numbers. Read each task carefully before running anything.

Submit your `.R` script, this completed file, and every referenced image, in a single folder or zipped archive named `LastName_FirstName_Assignment2`, following the format rules in `Major_Assignment_Template.md`.

## Header block (fill in once)

- **Name:**
- **Section:** DATA 3230-01
- **Assignment number:** 2
- **Date submitted:**

## Task 1 (Module 5: axis limits, breaks, and font characteristics)

Compute the real average `sale_price` for each real `bldg_type` category. Build a horizontal bar chart with `geom_text()` dollar-value annotations, using axis limits and custom tick breaks so no label is clipped (the same fix-the-clipped-label sequence used in the Module 5 lecture), and a non-default font family or fontface on your axis text.

**Value:** *(report the real average sale price for every distinct real value of `bldg_type`, with the real n behind each)*

**Output / Image:**

```
(paste your real sorted aggregate() output here, with n)
```

![Output for Task 1](q1_output.png)

**Interpretation (3 sentences max):**

## Task 2 (Module 5: fill legends, redundant axes, and palettes)

Using the same real `bldg_type` averages, map `bldg_type` to `fill` so color and the categorical axis say the same thing, then remove the now-redundant axis text and ticks (the same `axis.text`/`axis.ticks` fix taught in the Module 5 lecture -- be careful which axis you target after `coord_flip()`). Apply a manual fill palette of your own choosing. Be careful: check how many real distinct values `bldg_type` actually takes before you build your manual scale.

**Value:** *(report the real number of distinct `bldg_type` values present in this data)*

**Output / Image:**

```
(paste your real length(unique(...)) output here)
```

![Output for Task 2](q2_output.png)

**Interpretation (3 sentences max):**

## Task 3 (Module 6: a time series, annotation, and standard error)

Using real `yr_sold` and `mo_sold`, build the same kind of real monthly time index used in the Module 6 lecture, and track the real average `gr_liv_area` (above-ground living area) sold each calendar month from January 2006 through July 2010. Build the time series chart, annotate the real highest- and lowest-average months with descriptive labels (`ggrepel::geom_label_repel()`), and build a second version with real standard-error error bars added to each monthly point.

**Value:** *(report the real number of calendar months with at least one sale, and the real highest- and lowest-average-`gr_liv_area` months with their real values, rounded to the nearest whole number)*

**Output / Image:**

```
(paste your real minmax output here)
```

![Time series for Task 3](q3_timeseries_output.png)

![Annotated time series for Task 3](q3_annotated_output.png)

![Error bars for Task 3](q3_errorbars_output.png)

**Interpretation (3 sentences max):** *(note anything real about how the monthly standard errors relate to the real monthly sample sizes)*

## Task 4 (Module 7: boxplots, and an honest real sample-size filter)

Using real `bedroom_abvgr` (bedrooms above grade), find every real value with **at least 25 real sales** in this data (the same kind of honest real-sample-size filter the Module 7 lecture applied to `house_style`, there using a 25-sale cutoff as well, but on a different real column here). Build a raw default boxplot of `sale_price` by the kept real `bedroom_abvgr` values, then a professionally formatted version: ordered by real median sale price (highest first), dollar-formatted axis, and a complete theme.

**Value:** *(report which real `bedroom_abvgr` values were kept, the real n removed by the filter, and the real median sale price for each kept group)*

**Output / Image:**

```
(paste your real box-statistics table here: n, median, Q1, Q3 for each kept group)
```

![Raw boxplot for Task 4](q4_box_raw_output.png)

![Final boxplot for Task 4](q4_box_final_output.png)

**Interpretation (3 sentences max):**

## Task 5 (Module 7: half-violin plots, comparing real shape)

Identify the two most common real `bedroom_abvgr` values in this data (by real sales count). Build a half-violin plot comparing the real shape of `sale_price` between these two real groups, with a thin boxplot layered on top (`geom_violinhalf()` plus `geom_boxplot()`, the same two-layer combination used in the Module 7 lecture for `house_style`).

**Value:** *(report the two real `bedroom_abvgr` values compared, their real combined n, and each group's real n)*

**Output / Image:**

```
(paste your real combined-n and per-group table(...) output here)
```

![Raw half-violin for Task 5](q5_half_violin_raw_output.png)

![Final half-violin for Task 5](q5_half_violin_final_output.png)

**Interpretation (3 sentences max):** *(note anything real about how the two real groups' shapes compare beyond just their medians -- do they look like a single hump each, or something else?)*
