# Module 5 Practice Questions

These are for your own practice and are not submitted or graded. Solutions are discussed in class.

1. `geom_text(aes(label = ...), hjust = 0)` is applied to the tallest bar in this module's real house-style chart. What actually happens, and why?

A. Nothing changes, since `hjust = 0` has no visible effect
B. The label's left edge anchors at the end of the bar, extending right, which clips the longest label at the edge of the default plot window
C. The label is centered exactly on the middle of the bar
D. R throws an error, since `hjust` must be between 0.5 and 1

2. Which three font families are guaranteed to render the same way on every system, according to this module?

A. "Arial", "Helvetica", "Comic Sans"
B. "bold", "italic", "plain"
C. "sans", "serif", "mono"
D. "default", "classic", "modern"

3. What real, reproducible problem does `scale_y_continuous(limits = c(0, 260000))` solve in this module's example?

A. It rounds every sale price to the nearest thousand
B. It widens the axis so the longest annotated label is no longer cut off at the edge of the plot
C. It removes the legend entirely
D. It converts the chart from a bar chart into a dot plot

4. A chart author tries `theme(axis.text.x = element_blank())` after `coord_flip()`, intending to remove the house-style category labels, but nothing visibly changes. What is the most likely explanation?

A. `element_blank()` does not work inside `theme()`
B. `coord_flip()` cannot be combined with `theme()` at all
C. After `coord_flip()`, `axis.text.x` targets the chart's on-screen bottom axis, not the category labels, which render on the left
D. The chart needs to be re-rendered twice before `theme()` changes take effect

5. What is ggplot2's own default legend title when `fill = house_style` is mapped inside `aes()`, before `labs(fill = ...)` is used?

A. "House Style", already in clean title case
B. No title at all
C. The raw column name, `house_style`
D. "Legend"

6. `house_style` has eight real, unordered categories in this data. According to this module, which type of color palette is the right fit for a variable like this?

A. A sequential palette
B. A diverging palette
C. A qualitative palette
D. Any palette type works equally well for every kind of variable

7. `RColorBrewer::brewer.pal.info` lists a `colorblind` column alongside each palette's name. Why does this matter for a chart like this module's house-style example?

A. It does not matter, since colorblindness cannot be accounted for in a static chart
B. A palette flagged `TRUE` is built so colorblind viewers can still distinguish each real category
C. It only matters for charts with exactly two categories
D. It is relevant only to charts using a continuous, not categorical, fill

8. What does `scale_fill_manual(values = house_style_colors)` let a chart author do that an automatic palette like the default or `viridis` does not?

A. Automatically pick the single best color for the data
B. Assign a specific, chosen color to each real category by name, rather than accepting whatever a package assigns
C. Remove color from the chart entirely
D. Convert a categorical variable into a quantitative one
