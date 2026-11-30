# Module 6 Practice Questions

These are for your own practice and are not submitted or graded. Solutions are discussed in class.

1. `time_index <- yr_sold + (mo_sold - 1) / 12` is applied to a home sold in December 2006 (`yr_sold = 2006`, `mo_sold = 12`). What real value does `time_index` take?

A. 2006.0
B. 2006.12
C. 2006.917
D. 2007.0

2. `range(monthly$time_index)` returns `2006.0` to `2010.5` and `nrow(monthly)` returns `55`. What does this actually tell you about the real data in `ames_housing.csv`?

A. The data covers a full five years, January 2006 through December 2010
B. The data stops in July 2010, not December, since 55 consecutive months starting at January 2006 ends at July 2010
C. There are 55 real house sales in this dataset
D. The data is missing several months in the middle of the window

3. In this module's real data, which real calendar month has the single lowest average home sale price?

A. December 2006
B. January 2006
C. July 2010
D. December 2010

4. A chart author runs `geom_text(aes(label = mean_price), data = minmax)` using the raw, unrounded `mean_price` value for the real highest month. What actually happens?

A. Nothing; the label renders cleanly
B. The label is too long and overlaps the point and line next to it
C. R throws an error, since `geom_text()` requires a pre-rounded value
D. The label disappears entirely

5. What does `ifelse(mean_price == max(mean_price), paste0("Highest Average Price\n", ...), paste0("Lowest Average Price\n", ...))` actually build?

A. A single bare number with no text
B. A real, descriptive two-line label distinguishing the highest-average month from the lowest-average one
C. A legend title
D. A new column of randomly assigned labels

6. What does `ggrepel::geom_label_repel()` add that a fixed-position `geom_label()` does not?

A. A different font family, automatically
B. It nudges a label away from crowded space while drawing a thin connecting line back to its real data point
C. It removes the need for `scale_y_continuous()` entirely
D. It converts a line chart into a bar chart

7. Across the 55 real calendar months in this data, `n` (the number of real sales behind each month's average) ranges from 8 up to 98. What does a small `n` mean for that month's standard error, `se_price = sd_price / sqrt(n)`?

A. A smaller `n` produces a smaller standard error, all else equal
B. A smaller `n` produces a larger standard error, all else equal, since `n` is in the denominator under a square root
C. `n` has no effect on the standard error
D. A smaller `n` always means a smaller `sd_price` as well

8. What does `geom_errorbar(aes(ymin = mean_price - se_price, ymax = mean_price + se_price))` actually add to a point-and-line time series chart?

A. A second, unrelated line
B. A small real range around each month's point, reflecting how precisely that month's average is actually known
C. A legend showing every real house style
D. A trend line fit through all the points
