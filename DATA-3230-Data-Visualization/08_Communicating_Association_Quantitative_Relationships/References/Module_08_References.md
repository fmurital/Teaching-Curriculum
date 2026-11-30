# Module 8 References

## Required Reading

Course Student Notes (this module), covering the real scatterplot, regression line and equation, and faceting.

## Primary Sources

Brown, A. R. *DATA 3230: Data Visualization* (online textbook), Ch. 6, "Communicating Association Between Variables," section 6.2 (scatterplots, regression lines and equations, faceting). https://abrown9008.github.io/DATA-3230-Textbook/association.html. (This course's own worked example runs on `ames_housing.csv`, not Dr. Brown's MLB team-level runs-and-homeruns data from the `Lahman` package. His example aggregates individual player seasons up to one row per team per year before plotting; our data needs no aggregation, since each row is already a single real home sale. His faceting example covers four real seasons, 2019-2022; this course's version covers all five real years `ames_housing.csv` spans, 2006-2010. Section 6.3 of his chapter, association between two categorical variables with grouped and stacked bar charts, belongs to Module 9, not this module.)

Jones, B. (2014). *Communicating Data with Tableau: Designing, Developing, and Delivering Data Visualizations* (1st ed.). O'Reilly Media. ISBN 978-1449372026. (The general communication-goals framing this course follows, introduced in Module 2.)

## Package Documentation

Wickham, H., Navarro, D., & Pedersen, T. L. (2024). *ggplot2: Elegant Graphics for Data Analysis* (3rd ed.). Springer. Available online at https://ggplot2-book.org/. `geom_point()`, `geom_smooth()`, `facet_grid()`.

Kassambara, A. *ggpubr*: 'ggplot2' Based Publication Ready Plots (R package). CRAN. `stat_regline_equation()`.

Wickham, H., et al. *scales*: Scale Functions for Visualization (R package). CRAN. `label_dollar()`.

## Dataset Source

De Cock, D. (2011). Ames, Iowa: Alternative to the Boston Housing Data as an End of Semester Regression Project. *Journal of Statistics Education*, 19(3).

## Attribution

This module's sequence, building a real scatterplot, interpreting it with four real criteria, fitting and displaying a real regression line and equation, then faceting the same real association across calendar years, follows Dr. Austin R. Brown's DATA 3230 course (Kennesaw State University) chapter named above directly, credited in full in `00_Course_Admin/Attribution.md`. Every worked example, chart, and real number in this module's slides, notes, and lab is built fresh from our own `ames_housing.csv`, not reused from his materials. This module's real correlation, regression coefficients, and per-year breakdown were all checked directly with `cor()`, `lm()`, and `table()` before any chart was built, not assumed.
