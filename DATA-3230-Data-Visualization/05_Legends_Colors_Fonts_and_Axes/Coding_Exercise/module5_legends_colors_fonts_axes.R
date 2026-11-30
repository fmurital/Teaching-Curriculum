# Module 5: Legends, Colors, Fonts, and Axes
# Data Visualization (DATA 3230)
#
# This module runs entirely on the housing dataset (ames_housing.csv), per
# the course's one-dataset lecture rule. Every chart and every printed
# number below comes from that one real file; nothing here is simulated.
# Run this script yourself to reproduce every number and chart on the
# Module 5 slides.

library(ggplot2)
library(readr)
library(scales)
library(viridis)
library(RColorBrewer)

housing <- read_csv("ames_housing.csv", show_col_types = FALSE)

theme_deck <- theme_minimal(base_size = 13) +
  theme(plot.title = element_text(face = "bold"))

# ------------------------------------------------------------------
# Running question for this module: average sale price by house style,
# a real categorical column not yet used as a fill/legend example in
# this course (neighborhood and building type carried Modules 2-4).
# ------------------------------------------------------------------
table(housing$house_style)

style_avg <- aggregate(sale_price ~ house_style, data = housing, FUN = mean)
style_avg$sale_price <- round(style_avg$sale_price, 0)
style_avg$n <- as.integer(table(housing$house_style)[style_avg$house_style])
print(style_avg[order(-style_avg$sale_price), ])

style_label_map <- c(
  "1Story" = "One Story", "2Story" = "Two Story", "1.5Fin" = "1.5 Story, Finished",
  "1.5Unf" = "1.5 Story, Unfinished", "2.5Fin" = "2.5 Story, Finished",
  "2.5Unf" = "2.5 Story, Unfinished", "SFoyer" = "Split Foyer", "SLvl" = "Split Level"
)
style_avg$label <- style_label_map[style_avg$house_style]

# ------------------------------------------------------------------
# Segment A, Step 1: the rough default bar chart -- alphabetical order,
# no annotations, ggplot2's default fill and font. This is the real,
# correct first look this module starts from.
# ------------------------------------------------------------------
p_rough <- ggplot(style_avg, aes(x = house_style, y = sale_price)) +
  geom_col() +
  labs(title = "avg sale price by house_style", x = "house_style", y = "sale_price")
ggsave("module5_rough.png", p_rough, width = 8, height = 6, dpi = 200)

# ------------------------------------------------------------------
# Segment A, Step 2: annotate every bar with its real dollar value via
# geom_text(). hjust = 0 (ggplot2's default) anchors the LEFT edge of
# the label at the bar's end, so the label extends to the right of the
# bar -- on the tallest bar here, that pushes the longest label past
# the default plot window and clips it. This is a real, reproducible
# problem, not staged; Segment B's axis limits fix it.
# ------------------------------------------------------------------
p_annotated_clipped <- ggplot(style_avg, aes(x = house_style, y = sale_price)) +
  geom_col(fill = "#27496D") +
  geom_text(aes(label = label_dollar()(sale_price)), hjust = 0, size = 3.3) +
  coord_flip() +
  theme_deck
ggsave("module5_annotated_clipped.png", p_annotated_clipped, width = 8, height = 6, dpi = 200)

# ------------------------------------------------------------------
# Segment A, Step 3: font characteristics on the annotation text itself
# -- family ("sans", "serif", "mono" are the three guaranteed to render
# everywhere), fontface ("plain", "bold", "italic", "bold.italic"), and
# color. A tiny demo table first, exactly the kind of check-as-you-go
# step this module is built around.
# ------------------------------------------------------------------
font_family_demo <- data.frame(
  family = c("sans", "serif", "mono"),
  label = c("sans (default)", "serif (like Times New Roman)", "mono (like a typewriter)")
)
print(font_family_demo)

font_face_demo <- data.frame(
  face = c("plain", "bold", "italic", "bold.italic"),
  label = c("plain", "bold", "italic", "bold and italic")
)
print(font_face_demo)

p_font_family <- ggplot(font_family_demo, aes(x = 1, y = rev(seq_along(family)))) +
  geom_text(aes(label = label, family = family), size = 7, color = "#16213E") +
  xlim(0.5, 1.5) + theme_void()
ggsave("module5_font_family_demo.png", p_font_family, width = 6, height = 3, dpi = 200)

p_font_face <- ggplot(font_face_demo, aes(x = 1, y = rev(seq_along(face)))) +
  geom_text(aes(label = label, fontface = face), size = 7, color = "#16213E") +
  xlim(0.5, 1.5) + theme_void()
ggsave("module5_font_face_demo.png", p_font_face, width = 6, height = 3, dpi = 200)

# ------------------------------------------------------------------
# Segment B, Step 1: fix the clipped label from Segment A with axis
# limits -- scale_y_continuous(limits = ...). This module's value
# column is mapped to the y aesthetic, and scale_y_continuous() keeps
# targeting that same y aesthetic even after coord_flip() renders it
# along the screen's bottom instead of its left. (theme() axis
# elements behave differently -- see the note at Segment C, Step 2.)
# ------------------------------------------------------------------
max_price <- max(style_avg$sale_price)
max_price  # real ceiling we are designing the limit around

p_axis_limits <- ggplot(style_avg, aes(x = house_style, y = sale_price)) +
  geom_col(fill = "#27496D") +
  geom_text(aes(label = label_dollar()(sale_price)), hjust = -0.05, size = 3.3,
            family = "serif", fontface = "bold", color = "#16213E") +
  coord_flip() +
  scale_y_continuous(limits = c(0, 260000)) +
  theme_deck
ggsave("module5_axis_limits.png", p_axis_limits, width = 8, height = 6, dpi = 200)

# ------------------------------------------------------------------
# Segment B, Step 2: custom tick breaks, and two real alternatives for
# tick-label formatting via the scales package: a full dollar format
# (label_dollar(), what this course has used since Module 3) versus an
# abbreviated thousands format (label_number(suffix = "K", scale =
# 1e-3), the style Dr. Brown's own chapter demonstrates).
# ------------------------------------------------------------------
p_breaks_dollar <- ggplot(style_avg, aes(x = house_style, y = sale_price)) +
  geom_col(fill = "#27496D") +
  geom_text(aes(label = label_dollar()(sale_price)), hjust = -0.05, size = 3.3,
            family = "serif", fontface = "bold", color = "#16213E") +
  coord_flip() +
  scale_y_continuous(limits = c(0, 260000), breaks = seq(0, 250000, by = 50000),
                      labels = label_dollar()) +
  labs(title = "Average Sale Price by House Style", x = NULL, y = "Average Sale Price") +
  theme_deck +
  theme(
    axis.text.x = element_text(family = "serif", face = "bold", color = "#16213E"),
    axis.title.x = element_text(family = "serif", face = "bold", color = "#16213E"),
    axis.text.y = element_text(family = "serif", color = "#16213E"),
    axis.title.y = element_text(family = "serif", color = "#16213E")
  )
ggsave("module5_breaks_dollar.png", p_breaks_dollar, width = 8.5, height = 6, dpi = 200)

p_breaks_k <- p_breaks_dollar +
  scale_y_continuous(limits = c(0, 260000), breaks = seq(0, 250000, by = 50000),
                      labels = label_number(suffix = "K", scale = 1e-3)) +
  labs(title = "Same Chart, Abbreviated Tick Labels")
ggsave("module5_breaks_k.png", p_breaks_k, width = 8.5, height = 6, dpi = 200)

# ------------------------------------------------------------------
# Segment C, Step 1: map house_style onto fill, inside the global
# aes(), so the same mapping drives both the bar colors and the
# legend. ggplot2's own default legend title is just the raw column
# name, "house_style" -- the same raw-column-name problem this course
# has flagged since Module 3.
# ------------------------------------------------------------------
p_fill_default <- ggplot(style_avg, aes(x = house_style, y = sale_price, fill = house_style)) +
  geom_col() +
  geom_text(aes(label = label_dollar()(sale_price)), hjust = -0.05, size = 3.0, color = "#16213E") +
  coord_flip() +
  scale_y_continuous(limits = c(0, 260000), labels = label_dollar()) +
  theme_deck
ggsave("module5_fill_default_legend.png", p_fill_default, width = 9, height = 6, dpi = 200)

# ------------------------------------------------------------------
# Segment C, Step 2: once color identifies every house style, the
# categorical axis text/ticks say the exact same thing a second time.
# Remove them. IMPORTANT, and confirmed by actually looking at the
# rendered chart, not just by reasoning about the code: unlike
# scale_x_continuous()/scale_y_continuous(), which keep targeting the
# original x/y aesthetic even after coord_flip(), theme() axis
# elements (axis.text.*, axis.ticks.*, axis.title.*) target the
# FINAL, ON-SCREEN axis position. After coord_flip(), house_style
# renders on the left (the screen's vertical axis), so it is
# axis.text.y / axis.ticks.y that blanks it here, even though
# house_style is mapped to the x aesthetic in the code above. Mixing
# this up is a real, easy-to-make mistake -- a first attempt using
# axis.text.x here changes nothing, because .x now targets the
# dollar axis along the bottom instead.
# ------------------------------------------------------------------
p_fill_clean_axis <- ggplot(style_avg, aes(x = house_style, y = sale_price, fill = house_style)) +
  geom_col() +
  geom_text(aes(label = label_dollar()(sale_price)), hjust = -0.05, size = 3.0, color = "#16213E") +
  coord_flip() +
  scale_y_continuous(limits = c(0, 260000), labels = label_dollar()) +
  labs(title = "Average Sale Price by House Style", x = NULL, y = "Average Sale Price", fill = "House Style") +
  theme_deck +
  theme(axis.text.y = element_blank(), axis.ticks.y = element_blank())
ggsave("module5_fill_clean_axis.png", p_fill_clean_axis, width = 9, height = 6, dpi = 200)

# ------------------------------------------------------------------
# Segment C, Step 3: legend position. Default is "right"; this module
# shows "top" and "bottom" as the two real alternatives.
# ------------------------------------------------------------------
p_legend_top <- p_fill_clean_axis + theme(legend.position = "top")
ggsave("module5_legend_top.png", p_legend_top, width = 9, height = 6.3, dpi = 200)

p_legend_bottom <- p_fill_clean_axis + theme(legend.position = "bottom")
ggsave("module5_legend_bottom.png", p_legend_bottom, width = 9, height = 6.3, dpi = 200)

# ------------------------------------------------------------------
# Segment C, Step 4: palettes. house_style is categorical (qualitative),
# so viridis's discrete mode and RColorBrewer's "qual" palettes are the
# right fit; a quantitative fill would call for "seq" or "div" instead.
# ------------------------------------------------------------------
p_viridis_default <- p_fill_clean_axis + scale_fill_viridis(discrete = TRUE) + theme(legend.position = "bottom")
ggsave("module5_viridis_default.png", p_viridis_default, width = 9, height = 6.3, dpi = 200)

p_viridis_turbo <- p_fill_clean_axis + scale_fill_viridis(discrete = TRUE, option = "H") + theme(legend.position = "bottom")
ggsave("module5_viridis_turbo.png", p_viridis_turbo, width = 9, height = 6.3, dpi = 200)

# Real RColorBrewer qualitative palettes available (name, max colors, colorblind-safe)
print(subset(brewer.pal.info, category == "qual"))

p_brewer_set2 <- p_fill_clean_axis + scale_fill_brewer(palette = "Set2") + theme(legend.position = "bottom")
ggsave("module5_brewer_set2.png", p_brewer_set2, width = 9, height = 6.3, dpi = 200)

# Custom, branded palette -- the version of this chart this course
# would actually put in front of an audience, using our own brand
# colors instead of an automated palette.
house_style_colors <- c(
  "1Story" = "#27496D", "2Story" = "#4C7093", "1.5Fin" = "#7FA1BE",
  "1.5Unf" = "#AEBBD1", "2.5Fin" = "#E4572E", "2.5Unf" = "#F0876B",
  "SFoyer" = "#16213E", "SLvl" = "#6B7A99"
)
p_brand_final <- p_fill_clean_axis + scale_fill_manual(values = house_style_colors) + theme(legend.position = "bottom")
ggsave("module5_brand_final.png", p_brand_final, width = 9, height = 6.3, dpi = 200)

cat("All Module 5 charts written.\n")
