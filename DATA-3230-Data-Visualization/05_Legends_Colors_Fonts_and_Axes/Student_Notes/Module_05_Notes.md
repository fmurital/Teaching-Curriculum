# Module 5 Notes: Legends, Colors, Fonts, and Axes

## Refining a chart, not building a new one

Every chart this module touches is the same bar chart, redrawn step by step until it is something you would actually put in front of an audience. The real question behind it: among Ames's eight house styles, which one actually sells for more, on average, and by how much? Module 3 gave us the three required pieces of any chart; this module is about everything that sits on top of those three pieces, the parts that decide whether a correct chart is also a readable one.

## Annotating with real values

`geom_text(aes(label = ...))` prints a value directly onto the chart instead of making a reader estimate it from gridlines. I rounded every average to the nearest dollar first, then formatted it with `label_dollar()` from the `scales` package, the same function this course has used since Module 3, so every label reads `$242,667` instead of a raw, unrounded number.

`hjust` controls which edge of the label sits at its anchor point. `hjust = 0`, ggplot2's default, anchors the label's left edge at the end of the bar, so the label extends to the right. On our tallest bar, 2.5-story finished homes averaging $242,667, that pushed the label past the edge of the plot and cut it off at "$242," mid-number. That is a real, reproducible problem, not something staged for this lecture: run the script yourself and you will see it happen. A small negative `hjust` (`-0.05` here) nudges the label slightly further right of the bar's end instead, which is the direction we actually want once the axis itself is widened to make room (see below).

## Font characteristics

Three font families are guaranteed to render the same way on every system: `"sans"` (the default), `"serif"` (like Times New Roman), and `"mono"` (like a typewriter font). `fontface` controls weight and slant independently of family: `"plain"`, `"bold"`, `"italic"`, or `"bold.italic"`. Both arguments work inside `geom_text()` exactly like `color` does, and they work the same way inside `theme()` text elements, which is how the next section styles an entire axis at once rather than one label at a time.

## Fixing an axis that is cutting off real information

Once a label gets clipped, the fix is `scale_y_continuous(limits = c(0, 260000))` (sale price is mapped to the `y` aesthetic in this script): giving the axis more room than the tallest real bar needs. The same `scale_y_continuous()` call also sets custom tick breaks (`breaks = seq(0, 250000, by = 50000)`, every $50,000 instead of ggplot2's own default spacing) and the tick label format itself, through the `labels` argument: `label_dollar()` for a full dollar figure, or `label_number(suffix = "K", scale = 1e-3)` for an abbreviated version like `$150K`. Both are real, legitimate choices; which one you pick depends on how much horizontal room the axis has and how precise a reader needs the number to be.

Here is the one genuine trap in this whole module, and I ran into it myself building this lecture: `scale_y_continuous()` keeps targeting the real `y` aesthetic (sale price) even after `coord_flip()` renders it along the bottom of the chart instead of the left side. `theme()` axis elements do not follow the same rule. `theme(axis.text.x = ...)`, `axis.title.x`, `axis.text.y`, and `axis.title.y` all target the chart's final, on-screen position, not the original `x`/`y` aesthetic mapping. After `coord_flip()`, that means `axis.text.x` styles the bottom (dollar) axis and `axis.text.y` styles the left (house style) axis, even though house style is mapped to `x` in the code. Mixing this up produces no error at all, just a styling change that silently lands on the wrong axis. Catching it meant actually looking at the rendered chart, not just reading the code and assuming it worked.

## Legends

Mapping `fill = house_style` inside the shared `aes()` call drives both the bar colors and the legend from one real column. ggplot2's default legend title is just the raw column name, `house_style`, the same raw-column-name problem this course has flagged since Module 3; `labs(fill = "House Style")` fixes it. Once color already identifies every house style, the axis text and ticks that used to carry the same eight names are saying the same thing twice, so the finished version removes them (`theme(axis.text.y = element_blank(), axis.ticks.y = element_blank())`, following the same on-screen-position rule from above, since the category labels render along the left). Legend position defaults to `"right"`; `theme(legend.position = "top")` and `"bottom"` are the two real, common alternatives, and this module's finished chart settles on `"bottom"`.

## Choosing a palette on purpose

House style is a categorical (qualitative) variable with eight real levels, which is exactly the situation `viridis` and `RColorBrewer`'s qualitative palettes are built for; a quantitative fill, like sale price itself, would call for a sequential or diverging palette instead, not a qualitative one. `scale_fill_viridis(discrete = TRUE)` uses viridis's default palette; passing `option = "H"` switches to one of its other seven built-in palettes (this one nicknamed "turbo"). viridis's palettes are built to still read correctly for colorblind viewers. `RColorBrewer::brewer.pal.info` is a real, printable table of every palette the package ships, with a `colorblind` column flagging which ones are colorblind-safe; `Set2`, the one this module uses (`scale_fill_brewer(palette = "Set2")`), is one of them, with exactly 8 colors, matching our eight house styles. Finally, `scale_fill_manual()` takes a plain named vector mapping each real category to a color you chose yourself, letting the chart carry a deliberate, consistent identity instead of whatever a package's default or automatic palette happens to assign, which is how this module's own final chart is built.

## Where this goes next

Module 6 moves to a different communication goal entirely: change over time, using line charts and a first look at control-chart thinking.
