# Module 6 References

## Required Reading

Course Student Notes (this module), covering the continuous time index, monthly aggregation, time series plotting, step-by-step annotation, and standard error.

## Primary Sources

Brown, A. R. *DATA 3230: Data Visualization* (online textbook), Ch. 5, "Communicating Variation," sections 5.1 through 5.3.1 (introduction, the time series plot, annotating time series plots, and time series plots with standard errors). https://abrown9008.github.io/DATA-3230-Textbook/variation.html. (This course's own worked example runs on `ames_housing.csv`, not Dr. Brown's MLB pitcher strikeout-rate data; the techniques and sequence follow his chapter directly. Sections 5.4 and 5.5 of his chapter, boxplots and half-violin plots, belong to Module 7, not this module.)

Jones, B. (2014). *Communicating Data with Tableau: Designing, Developing, and Delivering Data Visualizations* (1st ed.). O'Reilly Media. ISBN 978-1449372026. (The general communication-goals framing this course follows, introduced in Module 2.)

## Package Documentation

Wickham, H., Navarro, D., & Pedersen, T. L. (2024). *ggplot2: Elegant Graphics for Data Analysis* (3rd ed.). Springer. Available online at https://ggplot2-book.org/.

Wickham, H., et al. *scales*: Scale Functions for Visualization (R package). CRAN. `label_dollar()`.

Slowikowski, K. *ggrepel*: Automatically Position Non-Overlapping Text Labels with 'ggplot2' (R package). CRAN. `geom_label_repel()`.

## Dataset Source

De Cock, D. (2011). Ames, Iowa: Alternative to the Boston Housing Data as an End of Semester Regression Project. *Journal of Statistics Education*, 19(3).

## Attribution

This module's sequence, building a continuous time index, plotting a time series, annotating it step by step through a real clipping problem to a repelled label, then adding a standard-error band, follows Dr. Austin R. Brown's DATA 3230 course (Kennesaw State University) chapter named above directly, credited in full in `00_Course_Admin/Attribution.md`. Every worked example, chart, and real number in this module's slides, notes, and lab is built fresh from our own `ames_housing.csv`, not reused from his materials. This module's real data was found, during its own build, to stop in July 2010 rather than extend through December 2010; every subtitle and label in this module's materials reflects that real span.
