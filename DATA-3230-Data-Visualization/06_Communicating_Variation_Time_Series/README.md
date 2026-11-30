# Module 06: Communicating Variation (Time Series)

## Overview

This module moves from comparing categories to tracking change over real time. One real question carries the whole module: how did the average home sale price in Ames, Iowa actually move, month by month, across the lead-up to and depth of the 2008 financial crisis? `mo_sold` and `yr_sold` have not been used anywhere in this course before now; every prior module grouped by a categorical column, not a time one. The module builds a real monthly time series, finds its real highest- and lowest-average months, works through a genuine label-clipping problem step by step the same way Module 5 worked through an axis problem, and finishes with a first look at standard error as a way to show how much a single month's average actually rests on. Every chart runs on `ames_housing.csv`, the course's one running lecture dataset; the real data turns out to stop in July 2010, not December, which the module addresses directly rather than papering over.

## Learning Objectives

By the end of this module, students will be able to:

1. Build a real monthly time index from separate year and month columns (`yr_sold`, `mo_sold`).
2. Build a real time series chart tracking a monthly average over time.
3. Identify and annotate a real time series' highest- and lowest-average points.
4. Diagnose and fix a real label-clipping problem on a time series chart.
5. Introduce standard error as a way to show how much real confidence a single time point's average actually deserves.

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

`ames_housing.csv`. This module builds a real monthly time index from `yr_sold` and `mo_sold`, columns not used anywhere in the course before this module. The real data covers January 2006 through July 2010.
