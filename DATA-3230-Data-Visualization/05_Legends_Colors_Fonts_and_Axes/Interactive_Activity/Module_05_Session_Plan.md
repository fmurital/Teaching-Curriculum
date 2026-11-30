# Module 5 Class Session Plan (3 Hours)

This session plan follows the course's standard three-segment structure, with a 10-minute break after each of the first two segments. The slide deck itself is organized into three labeled segments (A through C), matching the sections below.

## Segment 1: Annotating a Chart, and Font Characteristics (about 70 minutes)

- Concept Introduction (10 min): Frame this module's running real question: average sale price by house style, and preview the full arc (rough chart to a chart ready for an audience).
- Demonstration (10 min): Live-run the rough default bar chart together.
- Demonstration (10 min): Live-run the annotated version with `geom_text()` and `hjust = 0`, and let the class actually see the longest label get clipped.
- Discussion (5 min): Ask the class what they think caused the clipping, before confirming it is `hjust`'s default behavior running into the plot's own default view window.
- Concept Introduction (10 min): Introduce font family and face (`"sans"`/`"serif"`/`"mono"`; `"plain"`/`"bold"`/`"italic"`/`"bold.italic"`) using the small demo charts.
- Demonstration (10 min): Apply a chosen family and face to the annotation text together.
- Video (3 min): Play the labels-titles-axis-legends video from `Videos/Module_05_Videos.md`.
- Reflection (5 min): One-minute written response: name one real chart you have seen (in a class, in the news, anywhere) where the font choice itself made the chart harder, not easier, to read.

## Break (10 minutes)

## Segment 2: Axes (about 40 minutes)

- Concept Introduction (5 min): Reconnect to the clipped label from Segment 1 as the real problem this segment solves.
- Demonstration (10 min): Live-run `scale_y_continuous(limits = ...)` together and confirm the label is no longer cut off.
- Demonstration (10 min): Live-run custom tick breaks and both labeling styles (`label_dollar()` versus `label_number(suffix = "K", scale = 1e-3)`) side by side.
- Discussion (5 min): Ask the class which labeling style they would use for a slide shown for three seconds versus a report someone reads closely, and why.
- Demonstration (5 min): Style the axis text itself with `theme()`, and walk through the `axis.text.x`/`axis.text.y` on-screen-position trap directly, using what actually happened when a first attempt targeted the wrong one.
- Reflection (5 min): Write one sentence: in your own words, what is different about how `scale_y_continuous()` and `theme()` axis elements behave after `coord_flip()`.

## Break (10 minutes)

## Segment 3: Legends and Palettes (about 70 minutes)

- Concept Introduction (10 min): Introduce mapping `house_style` onto `fill`, and point out the default legend title is just the raw column name.
- Demonstration (10 min): Live-run the clean legend title and the redundant-axis removal together, using the same on-screen-position idea from Segment 2.
- Demonstration (5 min): Show legend position `"top"` versus `"bottom"`.
- Concept Introduction (10 min): Introduce qualitative versus sequential versus diverging palettes, and why `house_style` calls for a qualitative one.
- Demonstration (15 min): Live-run `viridis`, `RColorBrewer`'s `Set2`, and a custom `scale_fill_manual()` palette, side by side.
- Interactive Activity (15 min): In-Class VizLab. In pairs, students build their own `scale_fill_manual()` palette for the eight house styles from Lab 5 and share their color choices with the class.
- Wrap-Up (5 min): Preview Module 6 (communicating change over time), and confirm Lab 5, the practice questions, and the Module 5 quiz are due before then.

## Materials Needed

Projector or screen for the live R demonstrations, and students' own laptops with R, RStudio, and `ames_housing.csv` already set up from Modules 1 through 4.
