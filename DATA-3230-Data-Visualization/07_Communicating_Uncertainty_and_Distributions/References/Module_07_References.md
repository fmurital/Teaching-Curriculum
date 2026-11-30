# Module 7 References

## Required Reading

Course Student Notes (this module), covering the real filtering decision, grouped boxplots, and half-violin plots.

## Primary Sources

Brown, A. R. *DATA 3230: Data Visualization* (online textbook), Ch. 5, "Communicating Variation," sections 5.4 and 5.5 (boxplots, and half-violin plots). https://abrown9008.github.io/DATA-3230-Textbook/variation.html. (This course's own worked example runs on `ames_housing.csv`, not Dr. Brown's MLB pitcher strikeout-rate-by-season data from the `Lahman` package. His boxplot section groups by `yearID`, over 100 real distinct values, and tries angling axis text 45 degrees before settling on thinned tick breaks; this course's `house_style` grouping has only 5 kept real categories, so that specific crowded-axis problem does not arise here. His half-violin section uses `see::geom_violinhalf()` paired with a thin `geom_boxplot(width = 0.1)`, filtered to years 2015-2022; this course's version keeps that exact same package, function, and two-layer combination, applied to the two largest real house styles, `1Story` and `2Story`. Sections 5.1 through 5.3.1 of his chapter, time series, annotation, and standard error, belong to Module 6, not this module.)

Jones, B. (2014). *Communicating Data with Tableau: Designing, Developing, and Delivering Data Visualizations* (1st ed.). O'Reilly Media. ISBN 978-1449372026. (The general communication-goals framing this course follows, introduced in Module 2.)

## Package Documentation

Wickham, H., Navarro, D., & Pedersen, T. L. (2024). *ggplot2: Elegant Graphics for Data Analysis* (3rd ed.). Springer. Available online at https://ggplot2-book.org/. `geom_boxplot()`.

Lüdecke, D., Patil, I., Ben-Shachar, M. S., Wiernik, B. M., Waggoner, P., & Makowski, D. (2021). *see*: An R Package for Visualizing Statistical Models. *Journal of Open Source Software*, 6(64), 3393. `geom_violinhalf()`.

Wickham, H., et al. *scales*: Scale Functions for Visualization (R package). CRAN. `label_dollar()`.

## Dataset Source

De Cock, D. (2011). Ames, Iowa: Alternative to the Boston Housing Data as an End of Semester Regression Project. *Journal of Statistics Education*, 19(3).

## Attribution

This module's sequence, filtering to real groups with enough sales to trust, building a grouped boxplot ordered by a real summary statistic, then narrowing to two real groups for a half-violin comparison of full distribution shape, follows Dr. Austin R. Brown's DATA 3230 course (Kennesaw State University) chapter named above directly, credited in full in `00_Course_Admin/Attribution.md`. Every worked example, chart, and real number in this module's slides, notes, and lab is built fresh from our own `ames_housing.csv`, not reused from his materials. This module's real data was checked directly with `table()` before any chart was built, which is how the 3 excluded house styles (fewer than 25 real sales each) were actually found, not assumed.
