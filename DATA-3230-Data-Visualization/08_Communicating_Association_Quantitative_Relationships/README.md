# Module 8: Communicating Association: Quantitative Relationships

## Overview

This module follows Dr. Austin R. Brown's DATA 3230 textbook Chapter 6, "Communicating Association Between Variables," section 6.2 only: the scatterplot, adding a regression line and equation, and faceting a scatterplot. Section 6.3 of his chapter (association between two categorical variables, grouped and stacked bar charts) belongs to Module 9, matching this course's own pre-existing folder structure, which already splits his Chapter 6 across two modules the same way Modules 6 and 7 split his Chapter 5.

Every technique his section 6.2 teaches is taught here. Only the dataset changed, from his MLB team-level runs-and-homeruns data (`Lahman::Batting`, aggregated to one row per team per season) to our own `ames_housing.csv`, where each row is already a single real home sale, so no aggregation step is needed before building either chart.

## Learning Objectives

By the end of this module, students will be able to:

1. Build a scatterplot of `sale_price` against `gr_liv_area`, interpreted using the same four real criteria Brown's chapter uses (direction, form, strength, unusual characteristics).
2. Add a simple linear regression line and its real equation directly to a scatterplot with `ggpubr::stat_regline_equation()`.
3. Facet a real scatterplot into one panel per real calendar year, to see whether a real association holds up year by year.
4. Explain why this module's version of the technique needs no aggregation step first, unlike Brown's own team-season MLB example.
5. Read a real regression's strength and form using the same four criteria applied earlier to the unfaceted scatterplot.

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
