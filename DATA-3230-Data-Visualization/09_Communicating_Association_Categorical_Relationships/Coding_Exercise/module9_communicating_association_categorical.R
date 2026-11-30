# ============================================================
# DATA 3230: Module 9 -- Communicating Association: Categorical Relationships
# Follows Dr. Austin R. Brown's Ch. 6 ("Communicating Association Between
# Variables"), section 6.3 only (association between two categorical
# variables with bar charts: grouped bar chart, stacked bar chart, 100%
# stacked bar chart, and a final viridis + geom_label() polished version).
# Section 6.2 (quantitative association, scatterplots) was covered in
# Module 8, matching the course's pre-existing split of his Chapter 6
# across two modules, the same way Modules 6-7 split his Chapter 5.
#
# Brown's own 6.3 example uses ggplot2::diamonds (cut x color). This module
# substitutes two real categorical variables from ames_housing.csv: a
# five-level house style grouping (collapsed from the real house_style
# column, mirroring diamonds' five-level cut) and the real bldg_type column
# (five levels, mirroring diamonds' seven-level color).
#
# Every number below is real, live-verified output from ames_housing.csv.
# ============================================================

library(ggplot2)
library(scales)
library(viridis)

housing <- read.csv("ames_housing.csv")

cat("\n==== SECTION 0: A first look ====\n")
cat("\nnrow(housing)\n")
print(nrow(housing))
cat("\ntable(housing$house_style)\n")
print(table(housing$house_style))
cat("\ntable(housing$bldg_type)\n")
print(table(housing$bldg_type))

# ============================================================
# SECTION 1: Building a five-level house style grouping, real counts
# ============================================================

cat("\n==== SECTION 1: Collapsing house_style into five real groups ====\n")

housing$style_group <- NA
housing$style_group[housing$house_style %in% c("1Story")] <- "One Story"
housing$style_group[housing$house_style %in% c("1.5Fin", "1.5Unf")] <- "One And A Half Story"
housing$style_group[housing$house_style %in% c("2Story")] <- "Two Story"
housing$style_group[housing$house_style %in% c("2.5Fin", "2.5Unf")] <- "Two And A Half Story"
housing$style_group[housing$house_style %in% c("SFoyer", "SLvl")] <- "Split Foyer Or Level"

cat("\ntable(housing$style_group)\n")
print(table(housing$style_group))

cat("\ntable(housing$style_group, housing$bldg_type)\n")
print(table(housing$style_group, housing$bldg_type))

# ============================================================
# SECTION 2: The grouped (dodged) bar chart (raw, then polished)
# ============================================================

cat("\n==== SECTION 2 (raw): A default grouped bar chart ====\n")

p_grouped_raw <- ggplot(housing, aes(x = style_group, fill = bldg_type)) +
  geom_bar(position = position_dodge())

ggsave("module9_grouped_raw.png", p_grouped_raw, width = 10, height = 6, dpi = 150)

cat("\n==== SECTION 2 (polished): A titled, themed grouped bar chart ====\n")

p_grouped_final <- ggplot(housing, aes(x = style_group, fill = bldg_type)) +
  geom_bar(position = position_dodge()) +
  labs(
    x = "House Style Group",
    y = "Number of Homes",
    fill = "Building Type",
    title = "Building Type Within Each House Style",
    subtitle = paste0("Ames, Iowa -- ", nrow(housing), " real home sales")
  ) +
  theme_classic() +
  theme(axis.text.x = element_text(angle = 20, hjust = 1))

ggsave("module9_grouped_final.png", p_grouped_final, width = 10, height = 6, dpi = 150)

# ============================================================
# SECTION 3: The stacked bar chart (raw counts)
# ============================================================

cat("\n==== SECTION 3: A stacked bar chart of real counts ====\n")

p_stacked <- ggplot(housing, aes(x = style_group, fill = bldg_type)) +
  geom_bar(position = position_stack()) +
  labs(
    x = "House Style Group",
    y = "Number of Homes",
    fill = "Building Type",
    title = "Building Type Within Each House Style, Stacked",
    subtitle = paste0("Ames, Iowa -- ", nrow(housing), " real home sales")
  ) +
  theme_classic() +
  theme(axis.text.x = element_text(angle = 20, hjust = 1))

ggsave("module9_stacked_final.png", p_stacked, width = 10, height = 6, dpi = 150)

# ============================================================
# SECTION 4: The real problem -- unequal real group sizes
# ============================================================

cat("\n==== SECTION 4: The real group-size problem this chapter raises ====\n")
cat("\nReal group totals, largest to smallest:\n")
print(sort(table(housing$style_group), decreasing = TRUE))

cat("\nAs real counts, Two Story Twnhs/TwnhsE homes cannot be visually\n")
cat("compared to One Story Twnhs/TwnhsE homes on equal footing, because the\n")
cat("real House Style Group totals themselves are so different in size.\n")

# ============================================================
# SECTION 5: The 100% stacked bar chart (real proportions)
# ============================================================

cat("\n==== SECTION 5: Real proportions within each house style group ====\n")

prop_table <- prop.table(table(housing$style_group, housing$bldg_type), margin = 1)
cat("\nReal row proportions (prop.table margin = 1):\n")
print(round(prop_table, 4))

p_stacked_pct <- ggplot(housing, aes(x = style_group, fill = bldg_type)) +
  geom_bar(position = position_fill()) +
  scale_y_continuous(labels = percent) +
  labs(
    x = "House Style Group",
    y = "Percent of Homes",
    fill = "Building Type",
    title = "Building Type Within Each House Style, as a Real Percentage",
    subtitle = paste0("Ames, Iowa -- ", nrow(housing), " real home sales")
  ) +
  theme_classic() +
  theme(axis.text.x = element_text(angle = 20, hjust = 1))

ggsave("module9_stacked_percent.png", p_stacked_pct, width = 10, height = 6, dpi = 150)

# ============================================================
# SECTION 6: The final polished version -- viridis + geom_label()
# ============================================================

cat("\n==== SECTION 6: Final version with viridis and real percentage labels ====\n")

label_data <- as.data.frame(prop_table)
names(label_data) <- c("style_group", "bldg_type", "proportion")
label_data$label <- paste0(round(label_data$proportion * 100, 1), "%")

count_data <- as.data.frame(table(housing$style_group, housing$bldg_type))
names(count_data) <- c("style_group", "bldg_type", "count")

plot_data <- merge(label_data, count_data, by = c("style_group", "bldg_type"))

cat("\nReal combined label data (first 10 rows):\n")
print(head(plot_data, 10))

p_final <- ggplot(housing, aes(x = style_group, fill = bldg_type)) +
  geom_bar(position = position_fill(), color = "white", linewidth = 0.3) +
  geom_label(
    data = plot_data[plot_data$proportion > 0.05, ],
    aes(x = style_group, y = proportion, label = label, group = bldg_type),
    position = position_fill(vjust = 0.5),
    size = 3, show.legend = FALSE, fill = "white"
  ) +
  scale_y_continuous(labels = percent) +
  scale_fill_viridis(discrete = TRUE) +
  labs(
    x = "House Style Group",
    y = "Percent of Homes",
    fill = "Building Type",
    title = "Building Type Within Each House Style",
    subtitle = paste0("Ames, Iowa -- ", nrow(housing), " real home sales -- labeled where >5%")
  ) +
  theme_classic() +
  theme(axis.text.x = element_text(angle = 20, hjust = 1))

ggsave("module9_final_viridis.png", p_final, width = 11, height = 6.5, dpi = 150)

cat("\n==== Done. ====\n")
