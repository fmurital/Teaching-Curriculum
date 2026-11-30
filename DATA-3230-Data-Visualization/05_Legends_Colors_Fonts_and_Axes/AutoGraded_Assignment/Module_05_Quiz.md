# Module 5 Quiz (AutoGraded)

Format note for D2L entry: every question below is Multiple Choice, exactly one correct option (A-D). No Numeric, Short Answer, Matching, or any other question type, per this course's standing quiz rule.

**Question 1 (Multiple Choice).** In `geom_text(aes(label = ...), hjust = 1.25)`, what does the `hjust` argument control?

A. The font size of the label
B. Which edge of the label text anchors at its data point, and how far the label shifts from there
C. Whether the label is bold or italic
D. The color of the label text

**Question 2 (Multiple Choice).** `fontface = "bold.italic"` inside `geom_text()` does what?

A. Makes the text both bold and italic at once
B. Changes the font family to a bold-only typeface
C. Has no effect unless `family` is also set
D. Removes the text from the chart entirely

**Question 3 (Multiple Choice).** This module's house-style chart's longest annotated label was clipped at the edge of the default plot window. What fixed it?

A. Reducing the font size of the label
B. Widening the axis with `scale_y_continuous(limits = ...)`
C. Removing the label entirely
D. Switching from a bar chart to a pie chart

**Question 4 (Multiple Choice).** What does the `labels` argument inside `scale_y_continuous()` control?

A. The real underlying data values
B. How each tick value is formatted for display, for example as a full dollar amount or an abbreviated thousands figure
C. The number of bars drawn on the chart
D. The color of each bar

**Question 5 (Multiple Choice).** After `coord_flip()`, a chart author wants to blank the axis text that now renders along the chart's left side. Which `theme()` call actually does this, based on what this module's own example showed?

A. `theme(axis.text.x = element_blank())`, since coord_flip() keeps x referring to the category axis
B. `theme(axis.text.y = element_blank())`, since theme() axis elements target the chart's final on-screen position, not the original aesthetic mapping
C. `theme(legend.position = "none")`
D. `theme(axis.title.x = element_blank())`

**Question 6 (Multiple Choice).** Before `labs(fill = "House Style")` is added, what does ggplot2 use as the legend's title when `fill = house_style` is mapped inside `aes()`?

A. No title at all
B. "Legend"
C. The raw column name, `house_style`
D. A title chosen at random from the data

**Question 7 (Multiple Choice).** `house_style` has eight real, unordered categories. Which type of palette does this module say is the right fit?

A. Sequential
B. Diverging
C. Qualitative
D. Logarithmic

**Question 8 (Multiple Choice).** What does `scale_fill_manual(values = house_style_colors)` require that `scale_fill_viridis()` and `scale_fill_brewer()` do not?

A. A quantitative, not categorical, fill variable
B. A named vector supplying the chart author's own chosen color for each real category
C. The `viridis` package to be loaded first
D. `coord_flip()` to already be applied
