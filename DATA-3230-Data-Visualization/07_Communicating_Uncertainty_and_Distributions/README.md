# Module 07: Communicating Uncertainty and Distributions

## Overview

This module moves from a single line tracking one average over time to showing the full real shape of a distribution at once. One real question carries the module: within one real snapshot of the Ames, Iowa housing market, how does typical sale price, and the real spread of sale price, differ across house style, and how does the full shape of that spread compare between the two most common styles? The module opens by filtering to the 5 real house styles with enough real sales to summarize honestly (excluding 3 styles with fewer than 25 real sales each), builds a boxplot comparing all 5 styles' real spread at once, then narrows to the two largest styles, 1-Story and 2-Story homes, for a half-violin plot that shows each style's full real distribution shape rather than just five summary numbers. Every chart runs on `ames_housing.csv`, the course's one running lecture dataset.

## Learning Objectives

By the end of this module, students will be able to:

1. Apply an honest real sample-size filter (at least 25 real sales per group) before comparing groups.
2. Build a boxplot comparing the real spread of a quantitative variable across several real groups at once.
3. Narrow a multi-group comparison to the two largest real groups for a closer look.
4. Build a half-violin plot showing a real distribution's full shape, not just its five-number summary.
5. Compare two real distributions' shapes, not just their medians.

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

`ames_housing.csv`. This module filters to the 5 real `house_style` values with at least 25 real sales each (excluding 3 sparse styles), then narrows to the two most common, 1-Story and 2-Story homes.
