# Lab 8: Scatterplots and Regression

## Purpose

Build a real scatterplot, interpret it using the four real criteria from this module's notes, fit and add a real regression line and equation, and facet the same real association across a variable of your own choosing.

## Setup

Load `ames_housing.csv` as you have in every module since Module 2. You will need `library(ggplot2)`, `library(scales)`, and `library(ggpubr)` (install it first, with `install.packages("ggpubr")`, if you have not already).

## Step 1: Choose Your Own Pair of Real Quantitative Variables

Pick a different real pair from the ones used in this module's Student Notes (`gr_liv_area` and `sale_price`). Good real choices include `total_bsmt_sf` and `sale_price`, or `lot_area` and `sale_price`. Avoid pairing two variables that are really just two measurements of the same thing (for example, do not pair `gr_liv_area` with `total_bsmt_sf` unless you specifically want to discuss why two measures of a home's size would naturally move together).

## Step 2: Build and Interpret the Raw Scatterplot

1. Build a bare `geom_point()` scatterplot of your two chosen real variables.
2. Compute the real correlation with `cor()`.
3. Using the four real criteria (direction, form, strength, unusual characteristics), write two to three sentences interpreting what your real scatterplot shows. Name any real point that looks unusual, and say whether you think it is a true outlier or simply an extreme, pattern-consistent point.

## Step 3: Add a Real Regression Line and Equation

1. Fit `lm()` on your two real variables and run `summary()` on the result. Report the real intercept, real slope, and real R-squared.
2. Add `geom_smooth(method = "lm", se = FALSE)` and `stat_regline_equation()` to your scatterplot, positioning the equation label so it does not sit on top of the real point cloud.
3. In one sentence, state what your real slope means in plain language (for example: "each additional square foot of total basement area is associated with an estimated $X increase in sale price").

## Step 4: Facet Your Comparison

1. Pick a real categorical or year-based variable to facet by (`yr_sold`, or a house-style variable already filtered the way Module 7 filtered it, are both reasonable choices).
2. Build the faceted version of your scatterplot, with one regression line per real panel.
3. Report the real correlation within each panel, and say whether the real association you found in Step 2 holds up consistently across every panel, or breaks down in any one of them.

## Submission

Submit your R script and your four written answers (Steps 2.3, 3.3, and 4.3, plus your choice of variables from Step 1) through the course's submission system. Be ready to defend your choice of variable pair and faceting variable with real numbers from your own output, not just a visual impression.
