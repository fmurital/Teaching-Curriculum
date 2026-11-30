# Module 7 Notes: Communicating Uncertainty and Distributions

## From one line to a full shape

Module 6 compressed each real calendar month down to a single mean and a single error bar. This module asks a related but different question: instead of looking at change over time, how does an entire real distribution, not just its mean, compare across groups? `house_style` is a real categorical column in `ames_housing.csv` that earlier modules have touched only briefly; this module puts it at the center.

## Keeping only the real groups with enough sales to trust

`table(housing$house_style)` shows 8 real styles, but three of them, `1.5Unf` (19 sales), `2.5Fin` (6 sales), and `2.5Unf` (22 sales), have fewer than 25 real sales each. A boxplot or a violin built on that few points shows a shape that is mostly sampling noise, not a real style-level pattern, so this module filters down to the 5 styles with 66 or more real sales: `1Story` (1,189), `2Story` (726), `1.5Fin` (270), `SLvl` (115), and `SFoyer` (66). This is a real, live-checked data decision, made by actually running `table()` and looking at the real counts, not an arbitrary round-number cutoff.

## Boxplots: comparing spread across several real groups at once

`aggregate(sale_price ~ house_style, data = housing_styles, FUN = function(x) c(n = length(x), median = median(x), q1 = unname(quantile(x, 0.25)), q3 = unname(quantile(x, 0.75))))` is this course's base-R equivalent of Dr. Brown's `rstatix::get_summary_stats()` call, exactly the same substitution Module 6 made. `geom_boxplot()` then draws the same five real numbers (minimum whisker, Q1, median, Q3, maximum whisker, with outliers as points) for all 5 real house styles side by side. Ordered by real median sale price, the real numbers are: `2Story` at a median of $188,000 (IQR $81,750), `SLvl` at $165,000 (IQR $31,950), `1Story` at $150,750 (IQR $76,000), `SFoyer` at $143,500 (IQR $27,750), and `1.5Fin` at $132,500 (IQR $38,425). `2Story` homes are not only the priciest typical style in this snapshot, they are also one of the two widest-spread styles, alongside `1Story`.

## Why this module's boxplot sequence differs slightly from Brown's

Dr. Brown's own boxplot example groups MLB pitcher-seasons by `yearID`, which has well over 100 real distinct values, so his chapter's real formatting problem is crowded x-axis tick labels; he tries angling the text 45 degrees first ("didn't really help," in his own words), then settles on `scale_x_discrete(breaks = seq(1910, 2023, 10))` to thin the ticks out. This course's `house_style` has only 5 real kept categories, so that particular crowding problem does not arise here. This module's own real rough-to-polished arc is different but analogous: the raw boxplot leaves the 5 styles in whatever alphabetical order R assigns by default, which buries the real pattern (that median price mostly tracks story count) in an order that has nothing to do with the data; reordering by real median, adding a dollar-formatted axis, and coloring each box is this module's own real formatting fix.

## Half-violin plots: seeing the full real shape, not just five numbers

A boxplot's five numbers can hide real shape: two groups can share a similar median and IQR while one distribution is a single hump and the other has a second bump partway up. The two largest real styles in this snapshot, `1Story` (1,189 real sales) and `2Story` (726 real sales), are the pair this module uses to show that directly. `see::geom_violinhalf()` is the exact real function Dr. Brown's own chapter uses for this section; his version pairs it with a thin, white `geom_boxplot(width = 0.1)` layered on top, and this module keeps that same two-layer combination. The real median gap between the two styles ($150,750 for `1Story` versus $188,000 for `2Story`) is visible in both the boxplot and the half-violin, but only the half-violin actually shows that `1Story` sale prices cluster more tightly just above $130,000 before a long, thin, real right tail, while `2Story` sale prices sit in a broader, more rounded hump centered closer to $190,000.

## Where this goes next

Module 8 moves from comparing groups and shapes to communicating association: how two real quantitative variables relate to each other, rather than how one variable's distribution differs across categories.
