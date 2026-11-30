# Lab 10: Heatmaps

## Goal

Practice building and reading a correlation heatmap on `ames_housing.csv`, then revisit a categorical association from an earlier module as a heatmap instead of a bar chart.

## Setup

```r
library(ggplot2)
library(scales)
library(viridis)
library(reshape2)

housing <- read.csv("ames_housing.csv")
```

## Step 1: Choose your own real numeric variables

Choose at least six real numeric columns from `ames_housing.csv`, other than the exact ten lecture used. Good real candidates include `year_remod_add`, `half_bath`, `mo_sold`, or any of the ten lecture used that you want to keep. Confirm none of your chosen columns has real missing values first.

```r
my_vars <- c("your", "chosen", "real", "columns")
colSums(is.na(housing[, my_vars]))
```

### Step 1 Reflection

1.1. Which real columns did you choose, and why do you expect at least one strong real correlation among them?

## Step 2: Build the real correlation matrix and reshape it

```r
cor_matrix <- cor(housing[, my_vars])
print(round(cor_matrix, 2))

cor_long <- melt(cor_matrix)
names(cor_long) <- c("Var1", "Var2", "Correlation")
```

### Step 2 Reflection

2.1. What is your real strongest non-diagonal correlation, and which two variables does it belong to?

## Step 3: Build the raw heatmap, then the polished version

```r
# Raw
ggplot(cor_long, aes(x = Var1, y = Var2, fill = Correlation)) +
  geom_tile()

# Polished
cor_long$label <- sprintf("%.2f", cor_long$Correlation)

ggplot(cor_long, aes(x = Var1, y = Var2, fill = Correlation)) +
  geom_tile(color = "white", linewidth = 0.6) +
  geom_text(aes(label = label), size = 3, color = "white") +
  scale_fill_viridis(option = "C", limits = c(-1, 1)) +
  theme_minimal()
```

### Step 3 Reflection

3.1. Submit both your raw and polished heatmaps. What does `limits = c(-1, 1)` do, and why does it matter for comparing your heatmap to someone else's built on a different real variable set?

## Step 4: Revisit a categorical pair as a heatmap

Pick any two real categorical columns from an earlier module's lab (your own Lab 9 pair works well). Build the real cross-tab, then a heatmap version instead of a bar chart:

```r
my_table <- as.data.frame(table(housing$your_x_variable, housing$your_fill_variable))
names(my_table) <- c("x_var", "fill_var", "count")

ggplot(my_table, aes(x = fill_var, y = x_var, fill = count)) +
  geom_tile(color = "white", linewidth = 0.6) +
  geom_text(aes(label = count), size = 4, color = "white") +
  scale_fill_viridis(option = "D")
```

### Step 4 Reflection

4.1. Compare this heatmap to the bar chart version you built for Lab 9 (or would build, for the same pair). What does the heatmap make easier to see at a glance? What does it make harder?

## Step 5: Beyond R

### Step 5 Reflection (no code required)

5.1. In two or three sentences, describe one real difference between how you would approach this lab's correlation heatmap in R versus how you imagine doing it in Tableau or Power BI, based on this module's lecture notes.

## Submission

Submit your R script, your real correlation heatmap (raw and polished), your real categorical heatmap, and your written answers to all reflection questions.
