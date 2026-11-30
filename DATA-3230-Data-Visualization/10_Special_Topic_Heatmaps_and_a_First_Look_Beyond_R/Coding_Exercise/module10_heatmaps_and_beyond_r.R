# ============================================================
# DATA 3230: Module 10 -- Special Topic: Heatmaps and a First Look Beyond R
#
# Dr. Austin R. Brown's real DATA 3230 Textbook has exactly six chapters
# (confirmed directly from his site: abrown9008.github.io/DATA-3230-Textbook/),
# ending at Chapter 6, "Communicating Association Between Variables." There is
# no seventh chapter, and no chapter in his book covers heatmaps or surveys
# visualization tools beyond R. Module 10 is explicitly labeled a "Special
# Topic" in this course's own Schedule.md (Order 13), the one module in the
# sequence that is not a direct adaptation of one of his chapters. This
# script therefore builds standard, well-documented geom_tile() heatmap
# technique on ames_housing.csv, and pairs it with a real continuity point:
# the same style_group x bldg_type association Module 9 visualized as bar
# charts is revisited here as a heatmap, to show two real ways of
# visualizing the same categorical association.
#
# Every number below is real, live-verified output from ames_housing.csv.
# ============================================================

library(ggplot2)
library(scales)
library(viridis)
library(reshape2)

housing <- read.csv("ames_housing.csv")

cat("\n==== SECTION 0: A first look ====\n")
cat("\nnrow(housing)\n")
print(nrow(housing))

# ============================================================
# SECTION 1: A real correlation matrix among ten numeric columns
# ============================================================

cat("\n==== SECTION 1: A real correlation matrix ====\n")

num_vars <- c("sale_price", "gr_liv_area", "lot_area", "overall_qual",
              "overall_cond", "year_built", "total_bsmt_sf", "garage_cars",
              "full_bath", "bedroom_abvgr")

cat("\nAny real missing values in these ten columns?\n")
print(colSums(is.na(housing[, num_vars])))

cor_matrix <- cor(housing[, num_vars])
cat("\nReal correlation matrix, rounded to 2 decimals:\n")
print(round(cor_matrix, 2))

# ============================================================
# SECTION 2: The raw heatmap (default, unthemed)
# ============================================================

cat("\n==== SECTION 2 (raw): A default geom_tile() heatmap ====\n")

cor_long <- melt(cor_matrix)
names(cor_long) <- c("Var1", "Var2", "Correlation")

p_heatmap_raw <- ggplot(cor_long, aes(x = Var1, y = Var2, fill = Correlation)) +
  geom_tile()

ggsave("module10_heatmap_raw.png", p_heatmap_raw, width = 9, height = 7, dpi = 150)

# ============================================================
# SECTION 3: The polished heatmap (viridis, real labels, clean theme)
# ============================================================

cat("\n==== SECTION 3 (polished): A titled, labeled, viridis heatmap ====\n")

cor_long$label <- sprintf("%.2f", cor_long$Correlation)

p_heatmap_final <- ggplot(cor_long, aes(x = Var1, y = Var2, fill = Correlation)) +
  geom_tile(color = "white", linewidth = 0.6) +
  geom_text(aes(label = label), size = 3, color = "white") +
  scale_fill_viridis(option = "C", limits = c(-1, 1)) +
  labs(
    x = NULL, y = NULL, fill = "Real\nCorrelation",
    title = "How Ten Real Housing Variables Correlate With Each Other",
    subtitle = paste0("Ames, Iowa -- ", nrow(housing), " real home sales")
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 40, hjust = 1))

ggsave("module10_heatmap_final.png", p_heatmap_final, width = 9.5, height = 7.5, dpi = 150)

cat("\nReal strongest pair (excluding the diagonal):\n")
cor_no_diag <- cor_long[cor_long$Var1 != cor_long$Var2, ]
cor_no_diag <- cor_no_diag[order(-abs(cor_no_diag$Correlation)), ]
print(head(cor_no_diag, 2))

# ============================================================
# SECTION 4: Revisiting Module 9's categorical pair as a heatmap
# ============================================================

cat("\n==== SECTION 4: style_group x bldg_type, revisited as a heatmap ====\n")

housing$style_group <- NA
housing$style_group[housing$house_style %in% c("1Story")] <- "One Story"
housing$style_group[housing$house_style %in% c("1.5Fin", "1.5Unf")] <- "One And A Half Story"
housing$style_group[housing$house_style %in% c("2Story")] <- "Two Story"
housing$style_group[housing$house_style %in% c("2.5Fin", "2.5Unf")] <- "Two And A Half Story"
housing$style_group[housing$house_style %in% c("SFoyer", "SLvl")] <- "Split Foyer Or Level"

count_table <- as.data.frame(table(housing$style_group, housing$bldg_type))
names(count_table) <- c("style_group", "bldg_type", "count")

cat("\nReal counts (same cross-tab Module 9 used):\n")
print(table(housing$style_group, housing$bldg_type))

p_cat_heatmap <- ggplot(count_table, aes(x = bldg_type, y = style_group, fill = count)) +
  geom_tile(color = "white", linewidth = 0.6) +
  geom_text(aes(label = count), size = 4, color = "white") +
  scale_fill_viridis(option = "D") +
  labs(
    x = "Building Type", y = "House Style Group", fill = "Real\nCount",
    title = "The Same Module 9 Association, Shown as a Heatmap Instead of Bars",
    subtitle = paste0("Ames, Iowa -- ", nrow(housing), " real home sales")
  ) +
  theme_minimal()

ggsave("module10_categorical_heatmap.png", p_cat_heatmap, width = 9, height = 6, dpi = 150)

cat("\n==== Done. ====\n")
