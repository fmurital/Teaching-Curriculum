# Module 10: Special Topic: Heatmaps and a First Look Beyond R

## Overview

This module is this course's one explicitly labeled "Special Topic" (Schedule.md, Order 13), the single module in the sequence that is not a direct adaptation of one of Dr. Austin R. Brown's DATA 3230 Textbook chapters. His real textbook has exactly six chapters, ending at Chapter 6 ("Communicating Association Between Variables"), confirmed directly from his own site; no chapter of his covers heatmaps, and no chapter surveys visualization tools beyond R. This module builds standard, well-documented `geom_tile()` heatmap technique on `ames_housing.csv`, then closes the course's R-specific content with a short, honest survey of what visualization work looks like in tools other than R, since every student here will eventually work somewhere that may use a different one.

## Learning Objectives

By the end of this module, students will be able to:

1. Build a correlation heatmap of several real numeric variables with `geom_tile()`, after first computing the real correlation matrix with `cor()`.
2. Reshape a wide real correlation matrix into the long format `geom_tile()` needs, using `reshape2::melt()`.
3. Add real correlation value labels directly onto a heatmap with `geom_text()`, and apply a diverging `viridis` color scale appropriate for real values that range from -1 to 1.
4. Recognize that a heatmap is simply another way to visualize an association already covered elsewhere in this course, by rebuilding Module 9's real `style_group` by `bldg_type` count table as a heatmap instead of a bar chart.
5. Describe, at a non-coding survey level, what Tableau, Python's plotting libraries, and Microsoft Power BI are typically used for in industry, and how that compares to the R and `ggplot2` skills this course has built.

## Folder Contents

- `Coding_Exercise/`: the live-verified R script and every real chart PNG it produces.
- `Student_Notes/`: the lecture notes students receive, including the non-coding "beyond R" survey section.
- `Lecture_Slides/`: the in-class slide deck.
- `Lab_Activity/`: the hands-on lab students complete during or after class.
- `Interactive_Activity/`: the in-class session plan and VizLab activity.
- `Practice_Questions/`: ungraded practice questions with answers in the private repo.
- `AutoGraded_Assignment/`: the auto-graded quiz, answer key in the private repo.
- `References/`: citations for every method, package, dataset, and outside tool mentioned.
- `Videos/`: supplementary video links tied to specific points in the lecture.

## Dataset

`ames_housing.csv`, the same real Ames, Iowa housing dataset used in every module since Module 2: 2,413 real home sales. This module correlates ten real numeric columns (`sale_price`, `gr_liv_area`, `lot_area`, `overall_qual`, `overall_cond`, `year_built`, `total_bsmt_sf`, `garage_cars`, `full_bath`, `bedroom_abvgr`), and revisits the real `style_group` by `bldg_type` cross-tab first built in Module 9.
