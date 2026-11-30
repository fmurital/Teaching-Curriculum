# DATA 3230 Final Project

The final project serves as this course's final exam. There is no separate final exam session (see `Schedule.md`).

## Overview

Across Modules 1-10 you have learned to communicate real data honestly and clearly using `ggplot2`: amounts, change over time, distributions, uncertainty, quantitative and categorical association, and heatmaps, all built on the real `ames_housing.csv` dataset. For the final project you pick your own real research question about this same dataset, choose the real variables that answer it, and build a short written report that applies a meaningful cross-section of what you have learned to answer that question honestly.

This is **not** a fixed set of tasks like the major assignments. You are choosing your own real angle on the data. The rubric below tells you what range of techniques your report needs to demonstrate; which specific real variables and chart types you use to demonstrate them is your call, as long as every real number and every chart comes from your own live run against the real data.

## Step 1: Pick a real research question

Pick one overall real question about Ames, Iowa home sales that you can answer with `ames_housing.csv`, using at least four of its 18 real columns. Some examples of the right scope (do not simply copy one of these -- pick or adapt a question that genuinely interests you):

- How do home size, construction quality, and building type together relate to sale price?
- Which real neighborhoods command a price premium, and does that premium hold up once you account for home size and age?
- How did the real housing market in Ames change across the 2006-2010 window this data covers, and did that change affect all home types equally?
- What combination of real features (bedrooms, bathrooms, basement size, garage capacity, remodel year) best distinguishes the highest- and lowest-priced homes in this data?

State your real research question in one or two sentences at the top of your report.

## Step 2: Required technique checklist

Your report must include **at least six** of the following real techniques, each applied to a real variable or variable pairing that genuinely helps answer your research question (not forced in just to check a box). For each one, note in your report which Module it comes from.

- **Module 3/4 -- an amounts chart:** a bar or dot chart of a real summary quantity (average, count, or similar) across a real categorical variable, properly ordered and labeled.
- **Module 5 -- legends, colors, fonts, and axes:** a chart where you deliberately control a fill or color legend, choose a non-default real palette, and fix an axis limit, break, or font issue.
- **Module 6 -- change over time:** a real time series (by month, quarter, or year) with at least one annotated point of interest.
- **Module 7 -- uncertainty or distribution:** a boxplot, half-violin, or error-bar chart that shows real spread, not just a single real summary number.
- **Module 8 -- quantitative association:** a scatterplot with a fitted regression line and its real equation displayed, optionally faceted by a real grouping variable.
- **Module 9 -- categorical association:** a grouped or 100%-stacked bar chart of two real categorical (or discretized) variables, with real percentage labels on the final version.
- **Module 10 -- a heatmap:** a correlation matrix heatmap or a heatmap of a real cross-tabulation, with a fixed, meaningful color scale.

If your research question benefits from a real derived variable (for example, collapsing `year_built` into eras, or `overall_qual` into quality tiers, the way several major assignments and lecture examples did this semester with other real columns), you are encouraged to build one, as long as you show the real grouping logic in your script.

## Step 3: Build and verify

Write a single `.R` script that reads `ames_housing.csv`, builds every real number and real chart your report references, and runs start to finish with no errors. Every real number in your report (correlations, averages, counts, regression coefficients, percentages) must come directly from this script's real output, not a guess or a recollection of a similar number from an earlier assignment.

## Step 4: Write the report

Your report (a `.md`, `.docx`, or `.pdf` file, your choice) must include:

1. Your real research question (Step 1).
2. A brief description of the real variables you used and why.
3. One section per technique from your checklist (at least six), each with: the real chart image, the real supporting numbers (printed from your script, not hand-typed), and a short interpretation (4 sentences max per section) that states what the real data actually shows, including any real caveats (small real sample sizes, real outliers, a real variable that is only loosely related to your question).
4. A closing paragraph (5 sentences max) that directly answers your Step 1 research question using the real evidence you just presented, and honestly notes one real limitation of your analysis.

## Submission

Submit your `.R` script, your written report, and every referenced real chart image, in a single folder or zipped archive named `LastName_FirstName_FinalProject`. See `Final_Project_Lab_Checkin.md` for the earlier milestone check-in, and `Final_Project_Presentation_Guidelines.md` for the live presentation that follows this report.
