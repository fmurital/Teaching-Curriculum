# Module 10 Auto-Graded Quiz

8 questions. Each question has one correct answer. An answer key is available to instructors in the private repository.

**1. Why does Module 10 not adapt a chapter from Dr. Austin R. Brown's real DATA 3230 Textbook the way Modules 2 through 9 did?**

A. Heatmaps cannot be built in R
B. Brown's textbook does not use real data
C. Brown's textbook has exactly six chapters, and Module 10 is this course's own "Special Topic" addition
D. Brown's textbook only covers numeric variables

**2. Which `ggplot2` geometry builds a heatmap?**

A. `geom_tile()`
B. `geom_point()`
C. `geom_line()`
D. `geom_bar()`

**3. `cor()` returns a correlation matrix in wide format. What does `reshape2::melt()` do to it before `geom_tile()` can use it?**

A. Removes the diagonal values
B. Rounds every value to two decimals
C. Sorts the variables alphabetically
D. Converts it to long format, one row per variable combination

**4. In this module's polished heatmap, what does `scale_fill_viridis(option = "C", limits = c(-1, 1))` accomplish?**

A. It removes negative correlations from the plot
B. It fixes the color scale to the real range a correlation can take, making tile colors comparable
C. It converts the heatmap to grayscale
D. It limits the plot to showing only ten tiles

**5. What is this module's real strongest non-diagonal correlation among the ten numeric variables examined, and between which two variables?**

A. 0.79, between `overall_qual` and `sale_price`
B. 0.52, between `year_built` and `full_bath`
C. 0.91, between `gr_liv_area` and `lot_area`
D. 0.33, between `bedroom_abvgr` and `garage_cars`

**6. Module 9 visualized the `style_group` by `bldg_type` association with bar charts. This module revisits the exact same real counts as a heatmap. What is a real limitation of the heatmap version, compared to Module 9's 100% stacked bar chart?**

A. The heatmap cannot display more than two categories at once
B. The heatmap cannot use real data
C. The heatmap cannot be built in `ggplot2`
D. The heatmap does not show within-group percentages the way the 100% stacked chart did

**7. According to this module's notes, which real book does Dr. Brown's own textbook preface cite as a reference, and for which tool?**

A. *Mathletics*, for Excel
B. *Communicating Data with Tableau*, for Tableau
C. *R for Data Science*, for R
D. *The Grammar of Graphics*, for Python

**8. According to this module's "beyond R" survey, what is the real relationship between `matplotlib`, `seaborn`, and `plotly`?**

A. They are all part of R, not Python
B. `matplotlib` is built on top of `seaborn`
C. `seaborn` is built on top of `matplotlib`, and `plotly` is built for interactive, web-ready charts
D. They are three unrelated languages, not Python libraries
