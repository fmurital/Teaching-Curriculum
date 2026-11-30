# Module 08 Session Plan

Budget: about 55 minutes for Segment 1 (the scatterplot and its interpretation), 55 minutes for Segment 2 (the regression line and equation), and 55 minutes for Segment 3 (faceting and the In-Class VizLab), with two 10-minute breaks, for a 3-hour session.

## Segment 1: The Scatterplot (about 55 minutes)

- Recap of Module 7 and today's outline (10 minutes).
- Learning objectives (5 minutes).
- Concept: a new kind of question -- do two real quantities move together? (5 minutes)
- Live coding: build the raw `geom_point()` scatterplot of `gr_liv_area` and `sale_price` together (10 minutes).
- Raw output: the unrounded real correlation, 0.7360359 (5 minutes).
- Polished version: the titled, dollar-formatted scatterplot, and the real correlation rounded to 0.736 for reporting (5 minutes).
- Interactive discussion: interpreting the real scatterplot using the four criteria -- direction, form, strength, unusual characteristics (15 minutes).

## 10-Minute Break

## Segment 2: Regression Line and Equation (about 55 minutes)

- Concept: a line summarizes a pattern; `lm()` fits the one real line that best does so (10 minutes).
- Live coding: fit `lm(sale_price ~ gr_liv_area)` and run `summary()` (10 minutes).
- Raw output: the full real `summary()` printout -- intercept, slope, R-squared, residuals (10 minutes).
- Polished version: the scatterplot with `geom_smooth()` and `stat_regline_equation()` added, the real equation visible directly on the chart (10 minutes).
- Discussion: reading the real slope honestly -- what $108.15 per square foot actually claims, and does not claim (15 minutes).

## 10-Minute Break

## Segment 3: Faceting and the In-Class VizLab (about 55 minutes)

- Concept: does the real association hold up every year, or only on average? (10 minutes).
- Live coding: build the faceted scatterplot, one real panel per calendar year, each with its own regression line (10 minutes).
- Raw output: real per-year sale counts via `table()` (5 minutes).
- Polished version: the finished five-panel faceted chart, and the real per-year correlations (10 minutes).
- In-Class VizLab: pairs build their own real scatterplot-and-regression comparison on a different variable pair, then facet it (15 minutes, continuing into Lab 8 if time runs short).
- Recap, throughline, summary, and before-next-class (5 minutes).

## Materials Needed

`ames_housing.csv`; `module8_communicating_association.R`; the `ggpubr` package installed in every student's own RStudio session before class (confirm this ahead of time, since installing it live can take a few minutes per machine).
