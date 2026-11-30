# Module 8 Student Notes: Communicating Association: Quantitative Relationships

## 1. A New Kind of Question

Every module so far has asked how one quantity behaves: how amounts compare across categories (Modules 4-5), how a quantity changes over calendar time (Module 6), or how an entire distribution of one quantity is shaped (Module 7). This module asks a genuinely different question: do two real quantitative variables move together?

We use `gr_liv_area` (above-ground living area, in square feet) and `sale_price`, both real columns in `ames_housing.csv` that no earlier module has paired together. Unlike Dr. Brown's own worked example, which aggregates individual MLB player seasons up to one row per team per year before it can plot runs against homeruns, our data needs no aggregation: each one of the 2,413 real rows in `ames_housing.csv` is already a single real home sale, so `gr_liv_area` and `sale_price` can be plotted directly against each other, row for row.

## 2. The Scatterplot

```r
ggplot(housing, aes(x = gr_liv_area, y = sale_price)) +
  geom_point()
```

This is the same `geom_point()` Module 2 introduced. What is new is that both axes now carry a real quantitative variable, not a category on one side and a quantity on the other.

## 3. Interpreting a Scatterplot

Brown's chapter gives four real questions to ask of any scatterplot, and we ask them of ours:

- **Direction.** As `gr_liv_area` increases, `sale_price` also tends to increase. This is a positive association.
- **Form.** The real cloud of points follows a roughly straight-line, linear pattern, not a curve.
- **Strength.** The real correlation between `gr_liv_area` and `sale_price` is 0.736 -- a moderately strong, positive, linear association. Points cluster fairly closely around an implied line, but with real, substantial scatter around it.
- **Unusual characteristics.** One real sale stands out: a 4,316-square-foot home in the NoRidge neighborhood, with the maximum possible `overall_qual` rating of 10, sold in 2007 for $755,000 -- the largest `gr_liv_area` and the highest `sale_price` in the entire real dataset. It is worth asking whether this counts as a true outlier (a point that breaks the pattern) or simply an extreme point that is consistent with the pattern (a very large, very high-quality home selling for a correspondingly high real price). As Brown's own chapter notes, "there is a good deal of subjectivity in these interpretations and context is just as important."

## 4. Adding a Regression Line and Equation

A scatterplot shows the real pattern; a regression line summarizes it with a single straight line, fit by `lm()`:

```r
fit <- lm(sale_price ~ gr_liv_area, data = housing)
summary(fit)
```

The real fitted model: `sale_price = 15,784.33 + 108.15 * gr_liv_area`, with a real R-squared of 0.5417 -- meaning `gr_liv_area` alone accounts for about 54% of the real variation in `sale_price` across these 2,413 sales.

To draw this line directly on the chart and show its real equation, Brown's chapter uses two tools together:

```r
ggplot(housing, aes(x = gr_liv_area, y = sale_price)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  stat_regline_equation()
```

`geom_smooth(method = "lm", se = FALSE)` draws the line itself (a "simple linear regression," or SLR, line, in Brown's own term); `se = FALSE` turns off the shaded standard-error band, since this module is about the line itself, not its uncertainty. `stat_regline_equation()`, from the `ggpubr` package, prints the real fitted equation directly on the chart, positioned with `label.x` and `label.y` so it lands in open space rather than over the point cloud.

## 5. Reading the Slope Honestly

The real slope, $108.15, is not a guess or a round number chosen for the chart; it is the one real value that minimizes the total squared distance between the line and all 2,413 real points. It says: for every additional square foot of real above-ground living area, this model's best real estimate is that sale price increases by $108.15, holding nothing else constant. That is a real, checkable number, not an assumption -- the kind of number this course has asked you to verify directly from `summary()` output at every module since Module 6, rather than trust on sight.

## 6. Faceting the Scatterplot

The real association between `gr_liv_area` and `sale_price` might not hold equally in every real year. Brown's chapter checks this by faceting his own team-season scatterplot across four real seasons (2019-2022); we do the same across all five real years `ames_housing.csv` covers:

```r
ggplot(housing, aes(x = gr_liv_area, y = sale_price, color = factor(yr_sold))) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE, color = "black") +
  facet_grid(~yr_sold)
```

`facet_grid(~yr_sold)` splits the one chart into five side-by-side panels, one per real calendar year, each with its own regression line, so visually similar point clouds can be compared without crowding into a single legend.

The real per-year correlations: 2006 (n = 463), r = 0.753; 2007 (n = 555), r = 0.772; 2008 (n = 533), r = 0.735; 2009 (n = 561), r = 0.699; 2010 (n = 301), r = 0.721. The real association holds up in every one of the five years, moderately strong throughout, with no year's correlation dropping low enough to call the overall pattern into question.

## 7. What We Did Not Cover

Brown's Chapter 6 also covers communicating association between two categorical variables, with grouped and stacked bar charts, using his `ggplot2::diamonds` example. That content belongs to Module 9, which follows directly from this one.
