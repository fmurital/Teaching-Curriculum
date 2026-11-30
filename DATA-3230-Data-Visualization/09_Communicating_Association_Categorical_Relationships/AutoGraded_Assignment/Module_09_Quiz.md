# Module 9 Quiz (Auto-Graded)

8 questions, 1 point each. An answer key is available to instructors in the private repository.

**Question 1.** Which `ggplot2` function argument places bars for different real `bldg_type` levels side by side within each `style_group`, rather than stacking them?

A. `geom_bar(position = position_stack())`
B. `geom_bar(position = position_dodge())`
C. `geom_bar(position = position_fill())`
D. `geom_bar(stat = "identity")`

**Question 2.** A raw stacked bar chart of real counts can be misleading when comparing a colored slice across two different bars mainly because:

A. `ggplot2` always draws stacked bars in a random color order
B. Stacked bars cannot show more than three categories
C. The real group totals being stacked can differ greatly in size, so slice height alone does not reflect real within-group share
D. Stacking automatically sorts categories alphabetically, hiding the real pattern

**Question 3.** Which function rescales every bar to the same 100% height, so that each colored slice shows its real percentage within its own group?

A. `position_fill()`
B. `position_dodge()`
C. `position_jitter()`
D. `position_identity()`

**Question 4.** In this module's real data, the Two And A Half Story house style group has only 28 real homes total. What should a reader do before treating a real percentage computed from this group (such as its 14.3% 2fmCon share) as a stable estimate?

A. Round the percentage to the nearest whole number
B. Recolor the chart using a different palette
C. Check the real sample size behind the percentage and note that a small denominator makes it less stable
D. Nothing; percentages are always equally reliable regardless of sample size

**Question 5.** What real R function was used in this module to compute the exact row percentages shown in the final 100% stacked bar chart?

A. `summary()`
B. `mean()`
C. `aggregate()`
D. `prop.table()` with `margin = 1`

**Question 6.** Why does the final chart in this module only place a `geom_label()` on slices representing more than 5% of their group?

A. So the chart is not cluttered with labels too small to read clearly
B. Because `geom_label()` cannot render text below 5%
C. Because slices under 5% are considered statistically insignificant
D. Because `viridis` removes small slices automatically

**Question 7.** What does `scale_fill_viridis(discrete = TRUE)` do in this module's final chart?

A. Converts the bar chart into a scatterplot
B. Applies a perceptually uniform, colorblind-accessible color palette to the discrete `bldg_type` fill variable
C. Changes the chart from a bar chart to a pie chart
D. Removes the legend from the chart

**Question 8.** Why does this module collapse the real `house_style` column (eight real levels) into a five-level `style_group` column before charting, rather than charting all eight real levels directly?

A. ggplot2 cannot plot more than five categorical levels
B. The original `house_style` column contains errors that must be corrected
C. Several of the eight real levels have very small real counts, and collapsing them produces a more readable, more balanced chart
D. Collapsing categories is required before using `geom_bar()`
