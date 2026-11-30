# Module 10 Notes: Special Topic: Heatmaps and a First Look Beyond R

## 1. Why this module is different

Every module from Module 2 through Module 9 has adapted one real section or chapter of Dr. Austin R. Brown's DATA 3230 Textbook. His real textbook has exactly six chapters, and it ends at Chapter 6. There is no seventh chapter to adapt, and nothing in his book covers heatmaps or compares R to other tools. This course's own Schedule.md labels Module 10 a "Special Topic" for exactly this reason: it is this course's own addition, not a Brown chapter with the dataset swapped out. It still follows every one of this course's own standing habits: real data, live-verified R output, and raw output always followed by a professionally formatted version.

## 2. What a heatmap is

A heatmap uses color, not bar height or point position, to show a real numeric value across every combination of two other variables, usually arranged in a grid. `ggplot2` builds one with `geom_tile()`: each tile's x-position, y-position, and fill color are all mapped from data, exactly like a bar chart maps x-position and height.

## 3. A real correlation heatmap

A natural real use for a heatmap is showing how many real numeric variables correlate with each other all at once, something a single scatterplot or a single correlation number cannot do. This module correlates ten real numeric columns from `ames_housing.csv`:

```r
num_vars <- c("sale_price", "gr_liv_area", "lot_area", "overall_qual",
              "overall_cond", "year_built", "total_bsmt_sf", "garage_cars",
              "full_bath", "bedroom_abvgr")
cor_matrix <- cor(housing[, num_vars])
```

`cor()` returns a real 10-by-10 matrix, wide format: one row and one column per variable. `geom_tile()` needs long format instead, one row per combination, so `reshape2::melt()` converts it:

```r
library(reshape2)
cor_long <- melt(cor_matrix)
names(cor_long) <- c("Var1", "Var2", "Correlation")

ggplot(cor_long, aes(x = Var1, y = Var2, fill = Correlation)) +
  geom_tile()
```

## 4. Polishing the heatmap: labels and a diverging scale

The raw heatmap above uses `ggplot2`'s default blue gradient, which does not distinguish a real negative correlation from a real positive one well, and gives no real numeric value to read. The polished version fixes both:

```r
cor_long$label <- sprintf("%.2f", cor_long$Correlation)

ggplot(cor_long, aes(x = Var1, y = Var2, fill = Correlation)) +
  geom_tile(color = "white", linewidth = 0.6) +
  geom_text(aes(label = label), size = 3, color = "white") +
  scale_fill_viridis(option = "C", limits = c(-1, 1)) +
  theme_minimal()
```

`limits = c(-1, 1)` fixes the color scale to the real range a correlation can take, so a tile's color is comparable across the whole real grid, not rescaled to whatever range this particular dataset happens to produce. The strongest real non-diagonal pair this real data shows is `overall_qual` and `sale_price`, at 0.79.

## 5. The same real association, two real ways

Module 9 built a real cross-tab of `style_group` by `bldg_type` and visualized it with grouped, stacked, and 100% stacked bar charts. The exact same real counts can be shown as a heatmap instead, mapping the count to color rather than to bar height:

```r
count_table <- as.data.frame(table(housing$style_group, housing$bldg_type))
names(count_table) <- c("style_group", "bldg_type", "count")

ggplot(count_table, aes(x = bldg_type, y = style_group, fill = count)) +
  geom_tile(color = "white", linewidth = 0.6) +
  geom_text(aes(label = count), size = 4, color = "white") +
  scale_fill_viridis(option = "D")
```

Neither chart type is more "correct" than the other. A heatmap makes the single largest real cell (987 real One Story 1Fam homes) immediately obvious by color, but it does not show real within-group percentages the way Module 9's 100% stacked chart did. Choosing between them depends on what the real question is: comparing composition within groups favors Module 9's charts; spotting the single largest or smallest real combination favors a heatmap.

## 6. A first look beyond R

This course has taught every visualization skill in R with `ggplot2`. In most real data science and analytics jobs, R is one tool among several a team might use, and which one depends on the job, the team, and the data's destination. A brief, honest, non-coding survey of three tools students will likely encounter:

**Tableau.** A commercial, primarily drag-and-drop business intelligence tool, built around connecting directly to a database or spreadsheet and letting a user build interactive dashboards without writing code. Dr. Brown's own textbook preface lists *Communicating Data with Tableau* by Ben Jones as a reference text, and several of his own chapter figures are sourced from it, even though his course itself teaches R.

**Python's plotting libraries.** Python is R's closest sibling in data science work. Its most common plotting tools are `matplotlib` (the oldest, most foundational library, conceptually similar to R's base graphics), `seaborn` (built on top of `matplotlib`, with a higher-level, more `ggplot2`-like interface), and `plotly` (built for interactive, web-ready charts). A team already doing its modeling work in Python often visualizes there too, for the same reason this course visualizes in R: staying in one language end to end.

**Microsoft Power BI.** Microsoft's business intelligence tool, similar in purpose to Tableau: connecting to live data sources and building shareable dashboards, commonly used in organizations already standardized on other Microsoft tools (Excel, SharePoint, Azure).

The real skill this course has built, thinking about what makes a chart honest and readable, direction, form, strength, unusual characteristics, fair comparison across groups, transfers to every one of these tools. The specific syntax does not.

## 7. Key takeaways

- A heatmap maps a real numeric value to tile color across a grid of two other variables, built in `ggplot2` with `geom_tile()`.
- `cor()` produces a real correlation matrix in wide format; `reshape2::melt()` reshapes it to the long format `geom_tile()` needs.
- A diverging color scale with fixed real limits (`limits = c(-1, 1)`) makes correlation values comparable across the whole grid.
- The same real association can be shown as bars (Module 9) or as a heatmap (this module); which is better depends on the real question being asked.
- R is one of several real tools used in industry visualization work; the habits of reading a chart honestly transfer across all of them.
