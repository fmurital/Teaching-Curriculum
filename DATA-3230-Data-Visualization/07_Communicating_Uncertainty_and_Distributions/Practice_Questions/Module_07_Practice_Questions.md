# Module 7 Practice Questions

These are for your own practice and are not submitted or graded. Solutions are discussed in class.

1. `table(housing$house_style)` returns real counts including `2.5Fin` at 6 and `1.5Unf` at 19. What is the real reason this module excludes those styles from the boxplot and half-violin plots?

A. They are spelled differently from the other styles
B. Too few real sales behind each of those styles would make their boxplot or violin shape mostly sampling noise, not a real pattern
C. R cannot plot a category with fewer than 25 rows
D. Their real sale prices are all identical

2. After filtering, this module keeps 5 real house styles. Ordered by real median sale price (highest first), which style has the highest real median sale price in this dataset?

A. `1Story`
B. `1.5Fin`
C. `2Story`
D. `SFoyer`

3. The real median sale price for `1Story` homes is $150,750, and the real IQR is $76,000. What does this IQR actually represent?

A. The real difference between the highest and lowest sale price in the entire dataset
B. The real range covered by the middle 50% of `1Story` sale prices (between the 1st and 3rd quartiles)
C. The real standard error of the mean sale price
D. The number of `1Story` homes sold

4. A chart author builds a boxplot of `sale_price` by `house_style` and leaves the x-axis in whatever order R assigns by default. What real problem does this cause?

A. R refuses to plot categories in a non-alphabetical order
B. The boxes end up in alphabetical order, which has nothing to do with the real pattern (median price tracking story count) the chart is meant to show
C. The y-axis becomes impossible to read
D. There is no real problem; default order is always the clearest choice

5. What does `see::geom_violinhalf()` show that a `geom_boxplot()` alone does not?

A. The exact number of real sales in each group
B. The full real shape of the distribution (for example, where it clusters tightly versus where it has a long, thin tail), not just five summary numbers
C. A different y-axis unit
D. The real correlation between two variables

6. This module's half-violin plot layers a thin, white `geom_boxplot(width = 0.1)` on top of `geom_violinhalf()`. Why combine the two geoms in one chart?

A. To hide the real shape so only the five-number summary shows
B. To show both the real distribution shape and the real five-number summary together in a single chart
C. Because `geom_violinhalf()` cannot be used on its own
D. To convert the chart into a bar chart

7. The two real house styles used for this module's half-violin comparison are `1Story` (1,189 real sales) and `2Story` (726 real sales), with real medians of $150,750 and $188,000. What does the real $37,250 median gap, on its own, tell you about the overall real spread (IQR) within each style?

A. It tells you the full real IQR of both styles directly
B. It tells you only that the typical sale prices differ; the real spread within each style is a separate real number that has to be checked on its own
C. It proves the two styles have identical real spread
D. It means every `2Story` home sold for more than every `1Story` home

8. Why does this module's own boxplot section not use Dr. Brown's exact tick-angle fix (`theme(axis.text.x = element_text(angle = 45))`) that he tries in his own chapter?

A. That function does not exist in `ggplot2`
B. His real problem was over 100 crowded year labels on one axis; this module's 5 kept house styles do not create that same crowding problem
C. This course has never used `theme()` before
D. Angled text is not a real {ggplot2} feature
