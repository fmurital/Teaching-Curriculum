# Module 8: Communicating Association: Quantitative Relationships

## Where This Fits

This module follows Dr. Austin R. Brown's DATA 3230 textbook Chapter 6, "Communicating Association Between Variables," section 6.2 only: the scatterplot, adding a regression line and equation, and faceting a scatterplot. Section 6.3 of his chapter (association between two categorical variables, grouped and stacked bar charts) belongs to Module 9, matching this course's own pre-existing folder structure, which already splits his Chapter 6 across two modules the same way Modules 6 and 7 split his Chapter 5.

Every technique his section 6.2 teaches is taught here. Only the dataset changed, from his MLB team-level runs-and-homeruns data (`Lahman::Batting`, aggregated to one row per team per season) to our own `ames_housing.csv`, where each row is already a single real home sale, so no aggregation step is needed before building either chart.

## What You Will Build

A scatterplot of `sale_price` against `gr_liv_area` (above-ground living area), interpreted using the same four real criteria Brown's chapter uses (direction, form, strength, unusual characteristics); a simple linear regression line and its real equation, added directly to the chart with `ggpubr::stat_regline_equation()`; and the same scatterplot faceted into one panel per real calendar year, so you can see whether the real association holds up year by year.

## Folder Contents

- `Student_Notes/` -- the module's written notes, covering the real filtering-free dataset, the scatterplot, the regression line and equation, and faceting.
- `Lab_Activity/` -- Lab 8, a hands-on exercise building your own real scatterplot-and-regression comparison.
- `Interactive_Activity/` -- the in-class session plan, including the In-Class VizLab.
- `Practice_Questions/` and `AutoGraded_Assignment/` -- low-stakes practice and the Module 8 quiz.
- `References/` -- the module's citations, including Brown's real chapter and the packages used.
- `Videos/` -- supplementary video links for scatterplots and simple linear regression.
- `Coding_Exercise/` -- `module8_communicating_association.R`, the live-verified script behind every chart and number in this module, plus the real run log and all four chart PNGs.
- `Lecture_Slides/` -- the module's slide deck.

## Dataset

`ames_housing.csv`, the same real Ames, Iowa home-sale data used from Module 2 onward. This module uses `gr_liv_area` (above-ground living area, in square feet) and `sale_price` directly, across all 2,413 real rows -- no filtering is needed, since neither variable has a sparse-group problem the way a categorical grouping variable can.
