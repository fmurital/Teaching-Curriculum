# Module 7 Quiz (AutoGraded)

Format note for D2L entry: every question below is Multiple Choice, exactly one correct option (A-D). No Numeric, Short Answer, Matching, or any other question type, per this course's standing quiz rule.

**Question 1 (Multiple Choice).** This module filters out 3 real house styles with fewer than 25 real sales each before building any boxplot or half-violin plot. What is the real reason for that filter?

A. Those styles are misspelled in the dataset
B. A boxplot or violin shape built on too few real sales mostly reflects sampling noise, not a real style-level pattern
C. R cannot handle more than 5 categories in one chart
D. Those styles were sold in a different state

**Question 2 (Multiple Choice).** Ordered by real median sale price, which of the 5 kept house styles has the highest real median in this dataset?

A. `1.5Fin`
B. `SFoyer`
C. `2Story`
D. `1Story`

**Question 3 (Multiple Choice).** A boxplot of `sale_price` by `house_style` is built with the x-axis left in whatever order R assigns by default. What real problem does this create?

A. The chart fails to render
B. The default alphabetical order has nothing to do with the real pattern the chart is meant to show
C. The y-axis loses its dollar formatting
D. There is no real problem

**Question 4 (Multiple Choice).** What does `see::geom_violinhalf()` show that a boxplot alone does not?

A. The exact real count of sales in each group
B. The full real shape of a distribution, not just a five-number summary
C. A trend line over time
D. The correlation between two real variables

**Question 5 (Multiple Choice).** This module's half-violin plot pairs `geom_violinhalf()` with a thin, white `geom_boxplot(width = 0.1)` layered on top. Why?

A. To hide the boxplot's five numbers entirely
B. To show both the real distribution shape and the real five-number summary in one chart
C. Because `geom_violinhalf()` requires a second dataset
D. To convert the half-violin into a bar chart

**Question 6 (Multiple Choice).** The two real house styles compared in this module's half-violin plot, `1Story` and `2Story`, have real medians of $150,750 and $188,000. What does that real gap tell you about each style's own internal spread?

A. It directly gives you the real IQR of both styles
B. Nothing on its own; the real spread within each style is a separate number that has to be checked
C. It proves both styles have identical spread
D. It means no `1Story` home sold for more than any `2Story` home

**Question 7 (Multiple Choice).** Dr. Brown's own boxplot example tries angling the x-axis text 45 degrees to fix crowded year labels, which he says "didn't really help," before settling on thinned-out tick breaks. Why does this module's own boxplot not need that same fix?

A. `ggplot2` removed that feature
B. This module's 5 kept house styles do not create the same crowded-axis problem his 100-plus years created
C. This module uses a bar chart instead of a boxplot
D. The fix was applied but is invisible in the final chart

**Question 8 (Multiple Choice).** What real, one-line base-R calculation does this module use in place of Dr. Brown's `rstatix::get_summary_stats()` call?

A. `summary(sale_price)` with no grouping
B. `aggregate(sale_price ~ house_style, data = housing_styles, FUN = function(x) c(n = length(x), median = median(x), q1 = ..., q3 = ...))`
C. A call to `rstatix::get_summary_stats()` itself
D. `mean(sale_price)` computed once for the whole dataset
