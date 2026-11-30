# Module 9 Interactive Session Plan

Total session length: approximately 3 hours, with two 10-minute breaks. Three segments of about 55 minutes each.

## Segment 1 (approx. 55 min): The Grouped Bar Chart

- Recap Module 8 (quantitative association) and frame today's question: does a home's real building type depend on its real house style group? (5 min)
- Video: "Advanced Bar Chart in R Tutorial: Grouped, Stacked, Circular" (see `Videos/Module_09_Videos.md`) (5-8 min)
- Live coding: build `style_group` from the real `house_style` column, run `table()` on both real variables, build the raw grouped bar chart, then the polished titled/themed version (25 min)
- Discussion: which building type dominates every house style group, and why that single dominant category makes the other four bars hard to compare to each other (10 min)
- Transition: "What if we stack these bars instead of placing them side by side?" (5 min)

### Break (10 min)

## Segment 2 (approx. 55 min): Stacking, and the Real Problem It Has

- Live coding: build the raw stacked bar chart (10 min)
- Guided discussion: why does the raw stacked chart make it hard to compare, say, the TwnhsE slice in the One Story bar to the TwnhsE slice in the Two And A Half Story bar, given how different those two real bars' total heights are? (10 min)
- Live coding: build the 100% stacked bar chart with `position_fill()` and `scales::percent`; compute and display the real `prop.table()` proportions side by side with the chart (20 min)
- In-Class VizLab (Part 1): in pairs, students use the real proportion table to answer: "Which house style group has the highest real percentage of Townhouse End-unit (TwnhsE) homes, and what is that real percentage?" (15 min)

### Break (10 min)

## Segment 3 (approx. 55 min): The Polished Final Version, and Wrap-Up

- Live coding: build the final version with `scale_fill_viridis()` and `geom_label()`, only labeling slices above 5% (20 min)
- Video: "Plotting in R using ggplot2: Create custom color palettes" (see `Videos/Module_09_Videos.md`) (5-8 min)
- In-Class VizLab (Part 2): in the same pairs, students pick one of the chapter's five real house style groups and write two sentences interpreting its full real percentage breakdown out loud to the class, naming at least one real percentage number (15 min)
- Recap and preview Module 10 (5 min)

## Materials Needed

- `ames_housing.csv` loaded in every student's RStudio session.
- `ggplot2`, `scales`, and `viridis` installed and loaded (confirm `viridis` is installed before class; it is a new package for this module).
- Projector access for the live-coding demonstration.
