# DATA 3230 Midterm Project

Covers Modules 1-6: Getting Started with R and RStudio; Problems and Principles in Communicating Data; The Grammar of Graphics; Communicating Amounts; Legends, Colors, Fonts, and Axes; Communicating Variation (Time Series).

Use the real `ames_housing.csv` dataset (the same file used in every Module 1-6 lecture and lab). This project asks you to apply the exact techniques taught across all six modules to real columns and real thresholds that were **not** used in the lecture examples or in Major Assignment 1, so copying lecture or assignment code directly will not produce the right numbers. Read each task carefully before running anything.

Submit your `.R` script, this completed file, and every referenced image, in a single folder or zipped archive named `LastName_FirstName_MidtermProject`, following the format rules in `Major_Assignment_Template.md`.

## Header block (fill in once)

- **Name:**
- **Section:** DATA 3230-01
- **Assignment number:** Midterm Project
- **Date submitted:**

## Task 1 (Module 1: exploring and aggregating real data)

Using `ames_housing.csv`, find every Ames neighborhood with **at least 12 real sales** in this data (a different threshold than the 20-sale threshold used in the Module 1 lecture and the 15-sale threshold used in Major Assignment 1). For those qualifying neighborhoods only, compute the real average `lot_area` (lot size, in square feet) for each one, and identify the single neighborhood with the highest real average.

**Value:** *(report: the real number of qualifying neighborhoods, the name of the top neighborhood, and its real average `lot_area`, rounded to the nearest whole number)*

**Output / Image:**

```
(paste your real console output here: the count of qualifying neighborhoods and the sorted table)
```

**Interpretation (3 sentences max):**

## Task 2 (Module 2: variable types and chart principles)

Part A: classify these three real columns by variable type (quantitative, ordinal, or nominal), with a one-phrase reason for each: `full_bath`, `half_bath`, `year_remod_add`.

Part B: `full_bath` has 5 real distinct values in this data. Build a pie chart of real sales counts by `full_bath` (the "bad" example), then redesign the same real information as a sorted horizontal bar chart (the "good" example), following the same bad-then-good pattern used in the Module 2 lecture and in Major Assignment 1.

**Value:** *(report your three variable-type classifications for Part A)*

**Output / Image:**

```
(paste your real table(housing$full_bath) output here)
```

![Pie chart for Task 2](q2_pie_output.png)

![Bar chart for Task 2](q2_bar_output.png)

**Interpretation (3 sentences max):** *(explain specifically why the pie chart fails to communicate "how much" clearly here, and what the sorted bar chart fixes)*

## Task 3 (Module 3: the grammar of graphics and aesthetic mappings)

Build a scatterplot of real `lot_area` (x-axis) against real `sale_price` (y-axis), with point color **mapped** to the real `year_remod_add` column. Then build the exact same scatterplot again with color **set** to a single fixed color instead of mapped to data, the same mapped-versus-set distinction drawn in the Module 3 lecture and in Major Assignment 1.

**Value:** *(report the real correlation between `lot_area` and `sale_price`, rounded to 2 decimals, and the real range of `year_remod_add` present in this data)*

**Output / Image:**

```
(paste your real cor() and range() output here)
```

![Mapped color for Task 3](q3_mapped_output.png)

![Set color for Task 3](q3_set_output.png)

**Interpretation (3 sentences max):** *(explain, in your own words, the real difference between mapping an aesthetic inside `aes()` and setting it outside `aes()`)*

## Task 4 (Module 4: bar vs. dot charts, ordering, and highlighting)

Compute the real average `sale_price` for each real value of `half_bath` in this data. Build this same real information two ways: a sorted bar chart and a Cleveland dot plot (the same bar-versus-dot comparison drawn in the Module 4 lecture and in Major Assignment 1). In both charts, highlight the single `half_bath` group with the highest real average sale price.

**Value:** *(report the real highest-average `half_bath` value and its real average sale price, rounded to the nearest whole number, along with the real number of sales behind it)*

**Output / Image:**

```
(paste your real sorted aggregate() output here, including the real n per group)
```

![Bar chart for Task 4](q4_bar_output.png)

![Dot plot for Task 4](q4_dot_output.png)

**Interpretation (3 sentences max):** *(check how many real homes are actually behind your highlighted group's average before you interpret it)*

## Task 5 (Module 5: legends, colors, fonts, and axes)

Compute the real average `sale_price` for each real value of `full_bath`. Build a polished horizontal bar chart of this information: apply a manual fill scale of your own choosing (`scale_fill_manual()`), custom axis breaks or limits so no label is clipped, a non-default font family or fontface on your value labels, and a legend placed at the bottom. Be careful: check how many real distinct values `full_bath` actually takes before you build your manual scale, so every real bar gets a real color (this is exactly the kind of real data-checking mistake Major Assignment 1 flagged for `garage_cars`, and it can happen here too).

**Value:** *(report the real average sale price for every distinct value of `full_bath`)*

**Output / Image:**

```
(paste your real sorted aggregate() output here)
```

![Output for Task 5](q5_output.png)

**Interpretation (3 sentences max):**

## Task 6 (Module 6: communicating variation with a time series)

Using real `yr_sold` and `mo_sold`, build a real monthly time index (the same technique used in the Module 6 lecture, there applied to `sale_price`) and track the real average `lot_area` sold each calendar month from January 2006 through July 2010. Build the time series line/point chart, then annotate the real highest- and lowest-average months with descriptive labels (using `ggrepel::geom_label_repel()`, as in the Module 6 lecture), and finally build a second version of the chart with real standard-error error bars added to each monthly point.

**Value:** *(report the real number of calendar months with at least one sale, and the real highest- and lowest-average-lot_area months with their real values, rounded to the nearest whole number)*

**Output / Image:**

```
(paste your real minmax output here)
```

![Time series for Task 6](q6_timeseries_output.png)

![Annotated time series for Task 6](q6_annotated_output.png)

![Error bars for Task 6](q6_errorbars_output.png)

**Interpretation (3 sentences max):** *(note anything real about how spread out or tight the error bars are month to month, and what that says about how reliable each monthly average is)*
