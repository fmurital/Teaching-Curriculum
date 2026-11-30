# DATA 3230 Major Assignment 1

Covers Modules 1-4: Getting Started with R and RStudio; Problems and Principles in Communicating Data; The Grammar of Graphics; Communicating Amounts.

Use the real `ames_housing.csv` dataset (the same file used in every Module 1-4 lecture and lab). This assignment asks you to apply the exact techniques taught in Modules 1-4 to real columns and real thresholds that were **not** used in the lecture examples, so copying lecture code directly will not produce the right numbers. Read each task carefully before running anything.

Submit your `.R` script, this completed file, and every referenced image, in a single folder or zipped archive named `LastName_FirstName_Assignment1`, following the format rules in `Major_Assignment_Template.md`.

## Header block (fill in once)

- **Name:**
- **Section:** DATA 3230-01
- **Assignment number:** 1
- **Date submitted:**

## Task 1 (Module 1: exploring and aggregating real data)

Using `ames_housing.csv`, find every Ames neighborhood with **at least 15 real sales** in this data (note: this is a different threshold than the 20-sale threshold used in the Module 1 lecture). For those qualifying neighborhoods only, compute the real average `total_bsmt_sf` (total basement square footage) for each one, and identify the single neighborhood with the highest real average.

**Value:** *(report: the real number of qualifying neighborhoods, the name of the top neighborhood, and its real average `total_bsmt_sf`, rounded to the nearest whole number)*

**Output / Image:**

```
(paste your real console output here: the count of qualifying neighborhoods and the sorted table)
```

**Interpretation (3 sentences max):**

## Task 2 (Module 1: distributions)

Build a histogram of the real `year_built` column for all 2,413 homes, with vertical lines marking the real mean and real median (the same visual pattern used for `sale_price` in the Module 1 lecture, applied to a different real column here).

**Value:** *(report the real mean and real median `year_built`, each rounded sensibly)*

**Output / Image:**

```
(paste your real mean and median output here)
```

![Output for Task 2](q2_output.png)

**Interpretation (3 sentences max):**

## Task 3 (Module 2: variable types and chart principles)

Part A: classify these three real columns by variable type (quantitative, ordinal, or nominal), with a one-phrase reason for each: `overall_cond`, `house_style`, `total_bsmt_sf`.

Part B: `house_style` has 8 real categories in this data. Build a pie chart of real sales counts by `house_style` (the "bad" example), then redesign the same real information as a sorted horizontal bar chart (the "good" example), following the same bad-then-good pattern used for `neighborhood` counts in the Module 2 lecture.

**Value:** *(report your three variable-type classifications for Part A)*

**Output / Image:**

```
(paste your real table(housing$house_style) output here)
```

![Pie chart for Task 3](q3_pie_output.png)

![Bar chart for Task 3](q3_bar_output.png)

**Interpretation (3 sentences max):** *(explain specifically why the pie chart fails to communicate "how much" clearly with 8 real categories, and what the sorted bar chart fixes)*

## Task 4 (Module 3: the grammar of graphics and aesthetic mappings)

Build a scatterplot of real `total_bsmt_sf` (x-axis) against real `sale_price` (y-axis), with point color **mapped** to the real `overall_cond` column. Then build the exact same scatterplot again with color **set** to a single fixed color instead of mapped to data, the same mapped-versus-set distinction drawn in the Module 3 lecture using `bldg_type`.

**Value:** *(report the real range of `overall_cond` present in this data, and the real correlation between `total_bsmt_sf` and `sale_price`, rounded to 2 decimals)*

**Output / Image:**

```
(paste your real range() and cor() output here)
```

![Mapped color for Task 4](q4_mapped_output.png)

![Set color for Task 4](q4_set_output.png)

**Interpretation (3 sentences max):** *(explain, in your own words, the real difference between mapping an aesthetic inside `aes()` and setting it outside `aes()`)*

## Task 5 (Module 3: bar charts, themes, and manual scales)

Build a bar chart of real counts by `garage_cars`. Apply a manual fill scale of your own choosing (`scale_fill_manual()`) and a complete theme other than `theme_gray()` (for example `theme_classic()` or `theme_bw()`). Be careful: check how many real distinct values `garage_cars` actually takes before you build your manual scale, so every real bar gets a real color.

**Value:** *(report the real counts for every distinct value of `garage_cars`)*

**Output / Image:**

```
(paste your real table(housing$garage_cars) output here)
```

![Output for Task 5](q5_output.png)

**Interpretation (3 sentences max):**

## Task 6 (Module 4: bar vs. dot charts, ordering, and highlighting)

Compute the real average `sale_price` for each of the 8 real `house_style` categories. Build this same real information two ways: a sorted bar chart and a Cleveland dot plot (the same bar-versus-dot comparison drawn in the Module 4 lecture using average price by neighborhood). In both charts, highlight the single `house_style` with the highest real average sale price, the same highlighting technique used for the NoRidge neighborhood in the Module 4 lecture.

**Value:** *(report the real highest-average `house_style` and its real average sale price, rounded to the nearest whole number)*

**Output / Image:**

```
(paste your real sorted aggregate() output here)
```

![Bar chart for Task 6](q6_bar_output.png)

![Dot plot for Task 6](q6_dot_output.png)

**Interpretation (3 sentences max):** *(note: check how many real homes are actually behind your highlighted house style's average before you interpret it -- a striking average built on very few real homes deserves a caveat, the same honesty check used elsewhere this semester)*
