# Module 9 Practice Questions

These questions are ungraded practice. An answer key is available to instructors in the private repository.

1. Looking at the grouped (dodged) bar chart of `style_group` and `bldg_type`, 1Fam homes are the tallest bar in every single house style group. Explain, in your own words, why this makes it hard to compare the real heights of the TwnhsE, Twnhs, Duplex, and 2fmCon bars to each other within the same chart.

2. A classmate stacks the raw counts of `bldg_type` within each `style_group` and concludes that Two Story homes have "about the same" real share of TwnhsE homes as One Story homes, because the TwnhsE slices look like a similar height in both stacked bars. What real information is this classmate missing that a 100% stacked bar chart would reveal?

3. In your own words, what does `position_fill()` do differently from `position_stack()`?

4. The real `prop.table()` output for `style_group` by `bldg_type` shows that Two And A Half Story homes are 82.1% 1Fam and 14.3% 2fmCon. Before treating that 14.3% figure as a reliable real estimate, what is the first thing you should check about this group?

5. Why does the final polished chart only place a `geom_label()` on slices representing more than 5% of their group, rather than labeling every single slice?

6. What does `scale_fill_viridis(discrete = TRUE)` change about the chart, and why might an instructor prefer it over the default ggplot2 color palette?

7. `ames_housing.csv`'s real `house_style` column has eight real levels, several with very small real counts (for example, only 6 real homes are coded `2.5Fin`). Why does this module build a collapsed five-level `style_group` column instead of charting all eight real `house_style` levels directly?

8. Suppose you wanted to know whether building type is associated with house style group, rather than just describing the real percentages you see. What kind of formal statistical test (not covered in this module) would be appropriate for testing association between two categorical variables?
