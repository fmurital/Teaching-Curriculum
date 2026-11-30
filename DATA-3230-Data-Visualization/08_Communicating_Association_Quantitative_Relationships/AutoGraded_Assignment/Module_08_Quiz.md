# Module 8 Quiz (AutoGraded)

Format note for D2L entry: every question below is Multiple Choice, exactly one correct option (A-D). No Numeric, Short Answer, Matching, or any other question type, per this course's standing quiz rule.

**Question 1 (Multiple Choice).** The real correlation between `gr_liv_area` and `sale_price` in this dataset is 0.736. What does the positive sign tell you?

A. As `gr_liv_area` increases, `sale_price` tends to increase as well
B. As `gr_liv_area` increases, `sale_price` tends to decrease
C. The two variables have no real relationship
D. The correlation is actually negative

**Question 2 (Multiple Choice).** Why does this module's scatterplot example need no sample-size filtering step before building either chart, unlike Module 7's boxplot and half-violin examples?

A. `ggplot2` automatically filters sparse data
B. The dataset was filtered in Module 7 and stays filtered forever
C. Both `gr_liv_area` and `sale_price` are real quantitative variables measured on every row, with no sparse categorical grouping to filter
D. There is no real reason; the filter was simply skipped

**Question 3 (Multiple Choice).** The real fitted regression equation is `sale_price = 15,784.33 + 108.15 * gr_liv_area`. What does the real slope, 108.15, represent?

A. The real sale price of a home with 0 square feet of living area
B. The total number of real homes in the dataset
C. The real correlation between the two variables
D. The estimated real increase in sale price for each additional square foot of living area

**Question 4 (Multiple Choice).** What does `se = FALSE` do inside `geom_smooth(method = "lm", se = FALSE)`?

A. It removes the regression line entirely
B. It forces the line to pass through the origin
C. It turns off the shaded standard-error band around the regression line
D. It changes the line from linear to curved

**Question 5 (Multiple Choice).** Which real R package and function does this module use to print a fitted regression equation directly on a `ggplot2` chart?

A. `base::print()`
B. `dplyr::summarize()`
C. `scales::label_dollar()`
D. `ggpubr::stat_regline_equation()`

**Question 6 (Multiple Choice).** The real per-year correlations between `gr_liv_area` and `sale_price` range from 0.699 to 0.772 across 2006-2010. What does this real range suggest?

A. The association is only real in one specific year
B. The correlation flips sign in at least one year
C. The sample sizes are too small to compute a real correlation in any year
D. The association is reasonably stable across all five real years, not an artifact of pooling them together

**Question 7 (Multiple Choice).** What real ggplot2 function splits one scatterplot into side-by-side panels, one per real calendar year?

A. `geom_point()`
B. `theme_classic()`
C. `facet_grid(~yr_sold)`
D. `scale_y_continuous()`

**Question 8 (Multiple Choice).** A real home in this dataset, 4,316 square feet with the maximum `overall_qual` rating of 10, sold for $755,000 -- the largest `gr_liv_area` and highest `sale_price` in the dataset. Why is calling this point a "true outlier" debatable?

A. It is clearly a data-entry error and should be deleted
B. A very large, maximum-quality home selling for a correspondingly high real price is consistent with, not a violation of, the real pattern
C. The point does not actually appear on the real chart
D. `overall_qual` has nothing to do with `sale_price`
