# Module 9 Notes: Communicating Association: Categorical Relationships

## 1. What this module covers

Module 8 asked how two real quantitative variables, like living area and sale price, move together. This module asks the categorical version of the same question: how do two real categorical variables move together? Specifically, does a home's building type depend on which house style group it belongs to?

This module follows Dr. Brown's real section 6.3, which builds the same sequence of charts on `ggplot2::diamonds` (diamond cut crossed with diamond color). We build the identical sequence of charts on two real categorical variables from `ames_housing.csv`.

## 2. The two real categorical variables

`bldg_type` is already a real column in `ames_housing.csv`, with five real levels:

| Building Type | Real Count |
|---|---|
| 1Fam (single-family detached) | 2,002 |
| TwnhsE (townhouse, end unit) | 188 |
| Twnhs (townhouse, inside unit) | 93 |
| Duplex | 78 |
| 2fmCon (two-family conversion) | 52 |

`house_style` has eight real levels in the raw data, several of them quite small. For a readable chart, this module collapses them into a five-level `style_group`, built directly from the real `house_style` values:

| House Style Group | Built From | Real Count |
|---|---|---|
| One Story | `1Story` | 1,189 |
| One And A Half Story | `1.5Fin`, `1.5Unf` | 289 |
| Two Story | `2Story` | 726 |
| Two And A Half Story | `2.5Fin`, `2.5Unf` | 28 |
| Split Foyer Or Level | `SFoyer`, `SLvl` | 181 |

Collapsing a detailed categorical variable into fewer, more balanced real groups before charting it is itself a real communication decision, the categorical equivalent of binning a quantitative variable.

## 3. The grouped (dodged) bar chart

```r
ggplot(housing, aes(x = style_group, fill = bldg_type)) +
  geom_bar(position = position_dodge())
```

`position = position_dodge()` places each real `bldg_type` bar side by side within each `style_group`, so bars at the same height are directly comparable by eye. The polished version adds `theme_classic()`, a real title and subtitle, axis labels, and an angled x-axis so all five group names stay readable:

```r
ggplot(housing, aes(x = style_group, fill = bldg_type)) +
  geom_bar(position = position_dodge()) +
  labs(x = "House Style Group", y = "Number of Homes", fill = "Building Type",
       title = "Building Type Within Each House Style",
       subtitle = "Ames, Iowa -- 2413 real home sales") +
  theme_classic() +
  theme(axis.text.x = element_text(angle = 20, hjust = 1))
```

The real pattern is immediately visible: 1Fam homes dominate every single house style group, and the much smaller `Twnhs`/`TwnhsE`/`Duplex`/`2fmCon` bars are hard to compare to each other because they are so short next to the 1Fam bar.

## 4. The stacked bar chart, and the real problem it has

```r
ggplot(housing, aes(x = style_group, fill = bldg_type)) +
  geom_bar(position = position_stack())
```

Stacking removes the side-by-side comparison problem, but it introduces a real new one: the five `style_group` bars have very different real total heights (1,189 for One Story versus only 28 for Two And A Half Story), so a reader comparing the *colored slice heights* across bars is really comparing slices sitting on top of very different real totals. A TwnhsE slice that looks small in the One Story bar might actually represent a larger real share of that group's homes than a slice that looks visually similar in a much smaller bar.

## 5. The 100% stacked bar chart: fixing the real problem

```r
ggplot(housing, aes(x = style_group, fill = bldg_type)) +
  geom_bar(position = position_fill()) +
  scale_y_continuous(labels = scales::percent)
```

`position_fill()` rescales every bar to the same real height, 100%, so every slice now shows its real share *within* its own group, not its raw count. This is the fix the chapter is building toward: it is the only one of these three charts where every bar is being compared on equal footing.

The real row proportions behind this chart (`prop.table()` with `margin = 1`) show, for example, that One Story homes are 83.0% 1Fam and 11.0% TwnhsE, while Two Story homes are 79.5% 1Fam and 8.95% Twnhs, real percentages that are much easier to compare fairly across groups than the raw stacked heights were.

## 6. The final version: viridis color and real percentage labels

```r
ggplot(housing, aes(x = style_group, fill = bldg_type)) +
  geom_bar(position = position_fill(), color = "white", linewidth = 0.3) +
  geom_label(data = plot_data_over_5_percent,
             aes(y = proportion, label = label, group = bldg_type),
             position = position_fill(vjust = 0.5), size = 3, fill = "white") +
  scale_y_continuous(labels = scales::percent) +
  viridis::scale_fill_viridis(discrete = TRUE) +
  theme_classic()
```

`scale_fill_viridis(discrete = TRUE)` replaces the default ggplot2 palette with a perceptually uniform, colorblind-accessible one, Brown's own final touch in 6.3. `geom_label()` prints the real rounded percentage directly on each slice, but only where that slice is real estate big enough to hold readable text; this module only labels slices above 5%, so the chart is not cluttered with labels too small to read.

## 7. Reading the real numbers honestly

A few of these real percentages sit on very small real denominators. The Two And A Half Story group has only 28 real homes total, so its 14.3% 2fmCon slice represents just 4 real homes. A percentage built on 28 real cases is real and correctly calculated, but it is far less stable than a percentage built on the 1,189 real One Story homes; a single additional or missing real sale would move it by several percentage points. Always report the real denominator alongside a real percentage from a small group, not the percentage alone.

## 8. Key takeaways

- A grouped bar chart compares real counts side by side; a stacked bar chart compares real counts on top of each other, but only fairly when the real group totals being stacked are similar in size.
- A 100% stacked bar chart (`position_fill()`) removes the group-size problem by rescaling every bar to the same real 100% height, so slices represent real within-group percentages, not raw counts.
- `viridis::scale_fill_viridis()` and `geom_label()` are the final, professional-polish layer Brown's own chapter builds toward, not a different technique.
- Always check the real denominator behind a percentage, especially for small real groups.
