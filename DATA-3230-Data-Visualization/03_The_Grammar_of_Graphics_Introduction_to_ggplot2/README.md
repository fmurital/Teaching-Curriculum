# Module 03: The Grammar of Graphics / Introduction to ggplot2

## Overview

This module introduces `ggplot2`'s layered grammar of graphics: every chart is built from data, an aesthetic mapping, and a geom, optionally extended with a scale and a theme. It opens with one deliberate exception to the course's one-dataset rule, a single bare-minimum example on the built-in `mpg` dataset, before returning to our own `ames_housing.csv` for every other example: a first scatterplot taken from rough to finished, four real aesthetic mappings (color, size, shape, and the mapped-versus-set distinction), a bar chart taken from rough to finished, and themes and scales treated as their own independent grammar layers.

## Learning Objectives

By the end of this module, students will be able to:

1. Describe `ggplot2`'s layered grammar of graphics: data, an aesthetic mapping, a geom, and optionally a scale and a theme.
2. Build a first real scatterplot, taking it from a rough default to a finished, polished version.
3. Map a real variable to color, size, or shape, and explain the difference between a mapped and a set aesthetic.
4. Build a real bar chart, taking it from rough to finished.
5. Treat themes and scales as independent grammar layers that can be swapped without touching the underlying data or geom.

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

`ames_housing.csv` for every example except one deliberate exception: a single bare-minimum first example uses the built-in `mpg` dataset before the module returns to our own 2,413 real Ames, Iowa home sales for everything else.
