# Lab 9: Grouped and Stacked Bar Charts

## Goal

Practice communicating association between two real categorical variables, using `ames_housing.csv`, by building the same grouped-to-stacked-to-100%-stacked progression this module's lecture builds, on a real variable pair of your own choosing.

## Setup

```r
library(ggplot2)
library(scales)
library(viridis)

housing <- read.csv("ames_housing.csv")
```

## Step 1: Choose your own real categorical variable pair

Choose any two real categorical columns in `ames_housing.csv` other than `style_group` and `bldg_type` (the pair used in lecture). Good real candidates include `neighborhood` (you may need to group small neighborhoods together, the same way lecture grouped `house_style`), `overall_cond` (treated as a small number of ordered categories), or a grouped version of `yr_sold`. Run `table()` on your chosen variable first to confirm it has real levels with reasonable real sample sizes; group or drop levels that are too small, the way lecture grouped `house_style` into `style_group`.

```r
table(housing$your_chosen_variable)
```

### Step 1 Reflection

1.1. Which two real variables did you choose, and why do you think a real association between them is plausible?

1.2. Did you need to group or collapse any real levels before charting? If so, show the real `table()` output before and after your grouping.

## Step 2: Build the grouped (dodged) bar chart

```r
ggplot(housing, aes(x = your_x_variable, fill = your_fill_variable)) +
  geom_bar(position = position_dodge()) +
  labs(x = "Your X Label", y = "Number of Homes", fill = "Your Fill Label",
       title = "Your Real Title") +
  theme_classic()
```

### Step 2 Reflection

2.1. Looking at your real grouped bar chart, which level of your fill variable is most common within each level of your x variable? Is it the same level every time, or does it change?

## Step 3: Build the stacked bar chart, then the 100% stacked version

```r
# Raw stacked counts
ggplot(housing, aes(x = your_x_variable, fill = your_fill_variable)) +
  geom_bar(position = position_stack())

# 100% stacked, real percentages
ggplot(housing, aes(x = your_x_variable, fill = your_fill_variable)) +
  geom_bar(position = position_fill()) +
  scale_y_continuous(labels = percent)
```

Also compute the real underlying proportions directly:

```r
prop.table(table(housing$your_x_variable, housing$your_fill_variable), margin = 1)
```

### Step 3 Reflection

3.1. Compare your raw stacked chart to your 100% stacked chart. Did the 100% version change your read of which x-variable group has the highest real share of any particular fill-variable level? Explain using your real proportions.

3.2. Report the real sample size (row total) behind the smallest group in your x variable. Is any real percentage you are reporting for that group built on a sample small enough that you would want to flag it as less stable?

## Step 4: The polished final version

```r
prop_table <- prop.table(table(housing$your_x_variable, housing$your_fill_variable), margin = 1)
label_data <- as.data.frame(prop_table)
names(label_data) <- c("x_var", "fill_var", "proportion")
label_data$label <- paste0(round(label_data$proportion * 100, 1), "%")

ggplot(housing, aes(x = your_x_variable, fill = your_fill_variable)) +
  geom_bar(position = position_fill(), color = "white", linewidth = 0.3) +
  geom_label(data = label_data[label_data$proportion > 0.05, ],
             aes(x = x_var, y = proportion, label = label, group = fill_var),
             position = position_fill(vjust = 0.5), size = 3, show.legend = FALSE, fill = "white") +
  scale_y_continuous(labels = percent) +
  scale_fill_viridis(discrete = TRUE) +
  theme_classic()
```

### Step 4 Reflection

4.1. Submit your final labeled, viridis-colored chart. Write two sentences interpreting the single most striking real percentage it shows, naming the real percentage and the real groups it describes.

## Submission

Submit your R script, your four real chart images (grouped, stacked, 100% stacked, final polished), and your written answers to all reflection questions.
