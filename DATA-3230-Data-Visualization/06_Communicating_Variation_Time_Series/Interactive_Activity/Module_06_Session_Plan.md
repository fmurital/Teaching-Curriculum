# Module 6 Class Session Plan (3 Hours)

This session plan follows the course's standard three-segment structure, with a 10-minute break after each of the first two segments. The slide deck itself is organized into three labeled segments (A through C), matching the sections below.

## Segment 1: Building and Plotting a Time Series (about 60 minutes)

- Concept Introduction (10 min): Frame this module's running real question: how did the average home sale price in Ames, Iowa move month to month across the lead-up to and depth of the 2008 financial crisis?
- Demonstration (10 min): Live-build `time_index` together, and run `range()` on `yr_sold` and `mo_sold` as a class before assuming the data covers a full five years.
- Discussion (5 min): Ask the class what `range(monthly$time_index)` actually returned, and what it means that the real data stops in July 2010.
- Demonstration (10 min): Live-run the three `aggregate()` calls (mean, sd, length) and combine them into one real data frame with a computed `se_price` column.
- Demonstration (10 min): Live-run the plain `geom_point() + geom_line()` time series chart together.
- Video (3 min): Play the line-chart-fundamentals video from `Videos/Module_06_Videos.md`.
- Reflection (5 min): One-minute written response: name one real line chart you have seen (in the news, in a class, anywhere) where you were not sure what time range it actually covered.

## Break (10 minutes)

## Segment 2: Annotating the Real Highest and Lowest Months (about 50 minutes)

- Concept Introduction (5 min): Reconnect to Module 5's annotation-and-clipping arc; this module runs the same arc on a time series instead of a bar chart.
- Demonstration (10 min): Find the real highest- and lowest-average months together with `min()`/`max()`, and live-run the raw, unrounded `geom_text()` annotation, letting the class see the longer label overlap the line.
- Discussion (5 min): Ask the class what they think caused the overlap, before confirming it is the raw value's length running into default label placement.
- Demonstration (10 min): Live-run the `round()` plus `vjust` plus `scale_y_continuous(limits = ...)` fix together.
- Demonstration (10 min): Live-run the descriptive, two-line `ifelse()`/`paste0()` label.
- Demonstration (10 min): Live-run `geom_label_repel()` as the final fix, and compare all four annotation attempts side by side.

## Break (10 minutes)

## Segment 3: Standard Error and the In-Class VizLab (about 60 minutes)

- Concept Introduction (10 min): Introduce `n` as a real quantity that varies month to month (8 real sales in the smallest month, 98 in the largest), and why that should change how much a reader trusts any one month's average.
- Demonstration (10 min): Live-run the real `se_price <- sd_price / sqrt(n)` calculation and look at `summary(monthly$se_price)` together.
- Demonstration (10 min): Live-run `geom_errorbar()` layered onto the point-and-line chart.
- Discussion (5 min): Ask the class to find the real month with the widest error bar and the real month with the narrowest, and explain why, using `n` from that same month.
- Interactive Activity (20 min): In-Class VizLab. In pairs, students pick a different quantitative column (for example `gr_liv_area` or `total_bsmt_sf`), build its own real monthly time series with a standard-error band, and share one real month their chart surfaced that they did not expect.
- Wrap-Up (5 min): Preview Module 7 (boxplots and half-violin plots, a different way of showing how much a quantity actually varies), and confirm Lab 6, the practice questions, and the Module 6 quiz are due before then.

## Materials Needed

Projector or screen for the live R demonstrations, and students' own laptops with R, RStudio, and `ames_housing.csv` already set up from Modules 1 through 5.
