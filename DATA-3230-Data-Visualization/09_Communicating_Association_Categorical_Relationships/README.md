# Module 9: Communicating Association: Categorical Relationships

## Overview

This module teaches how to communicate the association between two real categorical variables using bar charts. It follows Dr. Austin R. Brown's DATA 3230 textbook Chapter 6 ("Communicating Association Between Variables"), section 6.3: the grouped (dodged) bar chart, the stacked bar chart, the real problem unequal group sizes create for a stacked chart, the 100% stacked bar chart that fixes that problem, and a final polished version using `viridis` color and `geom_label()` percentage labels. Section 6.2 (association between two quantitative variables, scatterplots) was covered in Module 8.

Brown's own 6.3 example uses `ggplot2::diamonds`, crossing diamond cut (5 levels) with diamond color (7 levels). This module uses two real categorical variables built from `ames_housing.csv` instead: a five-level house style grouping (collapsed from the real `house_style` column) crossed with the real `bldg_type` column (5 levels).

## Learning Objectives

By the end of this module, students will be able to:

1. Build a grouped (dodged) bar chart to compare real counts of one categorical variable across the levels of another, using `geom_bar(position = position_dodge())`.
2. Build a stacked bar chart using `geom_bar(position = position_stack())`, and explain why stacked real counts alone can be misleading when the real group sizes being stacked are very different from each other.
3. Build a 100% stacked bar chart with `geom_bar(position = position_fill())` and `scales::percent`, and explain how it fixes the real group-size problem that a plain stacked chart does not.
4. Add real percentage labels to a 100% stacked bar chart with `geom_label()`, and apply a `viridis` color scale for an accessible, professional finish.
5. Read a real percentage breakdown correctly: which building types are over- or under-represented within which house style group, and when a real percentage is built on too small a real sample to generalize confidently.

## Folder Contents

- `Coding_Exercise/`: the live-verified R script and every real chart PNG it produces.
- `Student_Notes/`: the lecture notes students receive.
- `Lecture_Slides/`: the in-class slide deck.
- `Lab_Activity/`: the hands-on lab students complete during or after class.
- `Interactive_Activity/`: the in-class session plan and VizLab activity.
- `Practice_Questions/`: ungraded practice questions with answers in the private repo.
- `AutoGraded_Assignment/`: the auto-graded quiz, answer key in the private repo.
- `References/`: citations for every method, package, and dataset used.
- `Videos/`: supplementary video links tied to specific points in the lecture.

## Dataset

`ames_housing.csv`, the same real Ames, Iowa housing dataset used in every module since Module 2: 2,413 real home sales. This module builds a five-level `style_group` column directly from the real `house_style` column (One Story, One And A Half Story, Two Story, Two And A Half Story, Split Foyer Or Level) and crosses it with the real `bldg_type` column (1Fam, 2fmCon, Duplex, Twnhs, TwnhsE).
