# DATA 3230 Major Assignment 3

Covers Modules 8-10: Communicating Association: Quantitative Relationships; Communicating Association: Categorical Relationships; Special Topic: Heatmaps and a First Look Beyond R.

Use the real `ames_housing.csv` dataset (the same file used in every Module 8-10 lecture and lab). This assignment asks you to apply the exact techniques taught across these three modules to real columns and real groupings that were **not** used in the lecture examples, Major Assignment 1, the Midterm Project, or Major Assignment 2, so copying that code directly will not produce the right numbers. Read each task carefully before running anything.

Submit your `.R` script, this completed file, and every referenced image, in a single folder or zipped archive named `LastName_FirstName_Assignment3`, following the format rules in `Major_Assignment_Template.md`.

## Header block (fill in once)

- **Name:**
- **Section:** DATA 3230-01
- **Assignment number:** 3
- **Date submitted:**

## Task 1 (Module 8: scatterplots, regression, and faceting)

Build a scatterplot of real `total_bsmt_sf` (x-axis) against real `sale_price` (y-axis). Fit a simple linear regression line and display its real equation on the chart (`ggpubr::stat_regline_equation()`, as in the Module 8 lecture). Then facet the same real scatterplot by real `bldg_type` (five real panels, a different faceting variable than the Module 8 lecture's `yr_sold`).

**Value:** *(report the real correlation between `total_bsmt_sf` and `sale_price` rounded to 3 decimals, the real regression intercept and slope, the real R-squared, and the real per-`bldg_type` correlation for each of the five real building types)*

**Output / Image:**

```
(paste your real cor(), lm() summary, and per-group correlation output here)
```

![Regression chart for Task 1](q1_regression_output.png)

![Faceted chart for Task 1](q1_facet_output.png)

**Interpretation (3 sentences max):** *(note anything real about how the association's strength differs across the five real building types -- are any noticeably weaker or stronger than the rest?)*

## Task 2 (Module 9: grouped bar charts for categorical association)

Build a new real grouping from `year_built`: collapse it into four real era groups -- "Pre-1950" (`year_built < 1950`), "1950s-1970s" (`1950 <= year_built < 1980`), "1980s-1990s" (`1980 <= year_built < 2000`), and "2000s+" (`year_built >= 2000`) -- the same kind of real collapsing-into-groups technique used in the Module 9 lecture for `house_style`, applied to a different real column here. Cross this new real `era_group` against real `bldg_type`. Build a raw default grouped (dodged) bar chart, then a titled, themed version.

**Value:** *(report the real count in each of the four era groups, and the full real cross-tab of era_group by bldg_type)*

**Output / Image:**

```
(paste your real table(era_group) and table(era_group, bldg_type) output here)
```

![Output for Task 2](q2_output.png)

**Interpretation (3 sentences max):**

## Task 3 (Module 9: the 100% stacked bar chart, and real proportions)

Using the same real `era_group` x `bldg_type` data from Task 2, build the real-proportion version: a 100% stacked bar chart, and then the final polished version with a viridis fill and real percentage labels on segments larger than 5% (the same two-step upgrade taught in the Module 9 lecture).

**Value:** *(report the real total count in each era_group, largest to smallest, and the real row proportion of `1Fam` homes within each era_group, as a percentage rounded to 1 decimal)*

**Output / Image:**

```
(paste your real sorted group-totals output and your real prop.table() output here)
```

![100% stacked chart for Task 3](q3_percent_output.png)

![Final labeled chart for Task 3](q3_final_output.png)

**Interpretation (3 sentences max):** *(explain why the 100% stacked version is a fairer real comparison across era groups than the raw-count grouped bar chart from Task 2, given how different the real era group totals are)*

## Task 4 (Module 10: a correlation matrix heatmap, 8 fresh variables)

Build a real correlation matrix on these 8 real columns: `sale_price`, `gr_liv_area`, `total_bsmt_sf`, `full_bath`, `half_bath`, `bedroom_abvgr`, `garage_cars`, `year_remod_add` (a different real variable set than the Module 10 lecture's 10-variable matrix). Reshape it to long format (`reshape2::melt()`) and build a raw `geom_tile()` heatmap, then a polished version with real correlation values labeled on each tile and the color scale fixed to `limits = c(-1, 1)`.

**Value:** *(report the real strongest non-diagonal correlation pair in this 8x8 matrix and its real value, rounded to 2 decimals)*

**Output / Image:**

```
(paste your real rounded correlation matrix here)
```

![Heatmap for Task 4](q4_output.png)

**Interpretation (3 sentences max):**

## Task 5 (Module 10: a heatmap of your own earlier cross-tab)

Revisit the real `era_group` x `bldg_type` cross-tab you built in Task 2 (the same real counts), and build it as a heatmap instead of a grouped bar chart (the same revisit-an-earlier-cross-tab-as-a-heatmap move the Module 10 lecture makes with the Module 9 lecture's own `style_group` x `bldg_type` cross-tab).

**Value:** *(report which real era_group/bldg_type combination has the single highest real count, and which real combination among those with at least one real home has the lowest)*

**Output / Image:**

```
(paste your real table(era_group, bldg_type) output here, if not already shown in Task 2)
```

![Heatmap for Task 5](q5_output.png)

**Interpretation (3 sentences max):** *(compare this heatmap view to the grouped bar chart from Task 2 -- which real view makes it easier to spot the single largest real combination at a glance?)*
