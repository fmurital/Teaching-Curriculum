# Module 6 Notes: Communicating Variation (Time Series)

## A new kind of question

Every module through Module 5 asked how one quantity compared across a fixed set of categories: house style, building type, neighborhood. This module asks something different: how did the average home sale price in Ames, Iowa actually move over real calendar time, across a window that includes the lead-up to and depth of the 2008 financial crisis? `mo_sold` and `yr_sold` are both real columns in `ames_housing.csv` that no earlier module touched.

## Building a continuous time index

A time series needs a single numeric column to put on the x-axis, not two separate year and month columns. `time_index <- yr_sold + (mo_sold - 1) / 12` builds exactly that: a continuous number where January of a year lands on the whole year value and each later month adds a twelfth. December 2006 becomes `2006.917`, for instance. This is the same role a plain `yearID` column plays in a season-level time series; building it ourselves here is the direct, one-line equivalent for monthly data.

## Aggregating to one row per month

A time series plot needs one point per time unit, not one point per house sale. `aggregate(sale_price ~ time_index, data = housing, FUN = mean)` collapses the real sales down to one average per real calendar month, exactly the same `aggregate()` function this course has used since Module 2, just grouped by a time column instead of a categorical one this time. Running `sd` and `length` through the same call gives the real standard deviation and the real count of sales behind each month's average, both needed later in this module.

## The real data stops in July 2010, not December

`range(monthly$time_index)` returns `2006.0` to `2010.5`, and `nrow(monthly)` returns `55`, not the `60` months a full five years would need. Every single month from January 2006 through July 2010 has at least one real sale in this data, and then nothing after that. This course's `ames_housing.csv` is a real, 2,413-row subset of the full Ames dataset, and this module's own build caught that subset stopping mid-2010 by actually running `range()` and `nrow()` and checking them against what a label said, rather than assuming a round five-year window. Every slide and chart in this module says "January 2006 through July 2010," not "through December 2010," because that is what the real data actually covers.

## The time series plot itself

`ggplot(monthly, aes(x = time_index, y = mean_price)) + geom_point() + geom_line()` is the whole plot: points for each real month's average, a line connecting them in time order. No new geometry here, just `geom_point()` and `geom_line()` together, layered the same way any two geoms have been layered since Module 3.

## Finding the real highest and lowest months

`monthly[monthly$mean_price == min(monthly$mean_price) | monthly$mean_price == max(monthly$mean_price), ]` pulls out the two real rows worth telling a reader about. In this data, the single highest average month is December 2006 at $209,648, resting on 16 real sales; the single lowest average month is July 2010, the very last month this data covers, at $143,375, resting on only 8 real sales. That the market's real low point lands right where the data runs out is worth noticing and saying out loud, not glossing over.

## The annotation-clipping problem, and fixing it step by step

`geom_text(aes(label = mean_price), data = minmax)` prints the two real values directly onto the chart, the same annotation idea Module 5 used, but the raw, unrounded number (`209647.5`) is long enough to overlap the point and line sitting right next to it, a real, reproducible problem, not a staged one. `round(mean_price, 0)` shortens the label; `vjust = -1` lifts it clear of the point; `scale_y_continuous(limits = c(100000, 230000), labels = label_dollar())` gives the label room above the line and formats every tick as a real dollar figure, the same `label_dollar()` function this course has used since Module 3. All three fixes together are what actually resolve the overlap; try removing any one of them and look at the rendered chart again.

## From a bare number to a real, descriptive label

A bare `$209,648` tells a reader a number happened, not what it means. `ifelse(mean_price == max(mean_price), paste0("Highest Average Price\n", ...), paste0("Lowest Average Price\n", ...))`, this course's base-R equivalent of `case_when()` plus `paste()`, builds a two-line, descriptive label instead: `"Highest Average Price\n$209,648"` and `"Lowest Average Price\n$143,375"`. The `\n` inside the string is a real line break `geom_text()` renders as two lines, not one long one.

## geom_label_repel(): the final fix

Even a well-formatted, descriptive label can still land on top of the line it is pointing at, which is exactly what happens once the labels get long enough to say something real. `ggrepel::geom_label_repel()` solves this by nudging a label away from crowded space while drawing a thin connecting line back to the real point it belongs to. This module's version sets `family = "serif"`, `color = "#27496D"`, `fontface = "bold"`, `size = 3.2`, `nudge_y = 25000`, and `alpha = 0.9`, the same font-styling arguments Module 5 introduced, now applied to a repelled label instead of a fixed one.

## Standard error per month

Some months' averages rest on far more real sales than others. `n` across the 55 real months ranges from as few as 8 sales in a month up to 98, with a median of 36; a month with 8 sales deserves less confidence than one with 98, even if both produce a clean-looking point on the line. `se_price <- sd_price / sqrt(n)` is the real, one-line standard-error formula, computed directly in base R rather than through a dedicated summary-statistics package this course has not introduced. Across the 55 real months, `se_price` itself ranges from about $6,399 up to $29,316, with a median around $11,529, meaning some months' averages are known far more precisely than others. `geom_errorbar(aes(ymin = mean_price - se_price, ymax = mean_price + se_price))`, layered with the same `geom_point()` and `geom_line()` from before, turns every point into a small real range instead of a single number presented as if it were exact.

## Where this goes next

Module 7 stays with the same idea, how much a quantity actually varies, but moves from a line connecting monthly averages to boxplots and half-violin plots that show the real shape of an entire distribution at once, rather than summarizing it down to a single mean and a single error bar.
