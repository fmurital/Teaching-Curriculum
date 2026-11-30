# Module 6 Quiz (AutoGraded)

Format note for D2L entry: every question below is Multiple Choice, exactly one correct option (A-D). No Numeric, Short Answer, Matching, or any other question type, per this course's standing quiz rule.

**Question 1 (Multiple Choice).** What does `time_index <- yr_sold + (mo_sold - 1) / 12` build?

A. A categorical label for each house style
B. A single continuous numeric column combining year and month, suitable for a time series x-axis
C. A random identifier for each house sale
D. The total number of months in the dataset

**Question 2 (Multiple Choice).** `range(monthly$time_index)` returns `2006.0` to `2010.5`. What does this mean?

A. The real data in this module actually runs from January 2006 through July 2010, not December 2010
B. The real data has a gap in the middle of the window
C. The real data covers exactly six years
D. The real data starts in 2010 and ends in 2006

**Question 3 (Multiple Choice).** In this module's real monthly data, which month has the single highest real average home sale price?

A. July 2010
B. December 2006
C. January 2006
D. December 2010

**Question 4 (Multiple Choice).** A chart author annotates the real highest-average month with its raw, unrounded `mean_price` value using `geom_text()`. What real problem does this cause?

A. No problem; the label renders cleanly every time
B. The label is long enough to overlap the point and line next to it
C. R refuses to run the code
D. The point disappears from the chart

**Question 5 (Multiple Choice).** Which three real fixes, used together, resolve the label-clipping problem in this module's annotated time series?

A. Deleting the label entirely, changing the chart to a bar chart, and removing the legend
B. `round()` to shorten the label, `vjust` to lift it off the point, and `scale_y_continuous(limits = ...)` to give it room
C. Increasing the font size, changing the color, and adding a legend
D. `coord_flip()`, a new palette, and a bold font face

**Question 6 (Multiple Choice).** What does `ggrepel::geom_label_repel()` do that a plain, fixed-position label does not?

A. Nudges the label away from crowded space and draws a thin connecting line back to its real data point
B. Automatically rounds every number in the dataset
C. Removes the need for a title or subtitle
D. Converts the chart into a scatterplot

**Question 7 (Multiple Choice).** In this module's real data, `n` (real sales per month) ranges from 8 up to 98. What does `se_price = sd_price / sqrt(n)` tell you about a month with `n = 8` compared to a month with `n = 98`, all else equal?

A. The month with `n = 8` has a smaller standard error
B. The month with `n = 8` has a larger standard error, since `n` is in the denominator under a square root
C. `n` does not affect the standard error at all
D. Both months have exactly the same standard error

**Question 8 (Multiple Choice).** What does `geom_errorbar(aes(ymin = mean_price - se_price, ymax = mean_price + se_price))` add to a time series chart?

A. A separate bar chart below the line chart
B. A small real range around each point showing how precisely that month's average is actually known
C. A second, unrelated dataset plotted on the same axes
D. A smoothed trend line replacing the real points
