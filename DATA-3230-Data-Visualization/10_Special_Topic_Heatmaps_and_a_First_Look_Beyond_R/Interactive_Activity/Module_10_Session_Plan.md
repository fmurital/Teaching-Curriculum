# Module 10 Interactive Session Plan

Total session length: approximately 3 hours, with two 10-minute breaks. This is the last lecture module before Major Assignment 3 and the final project.

## Segment 1 (approx. 55 min): The Correlation Heatmap

- Frame today's session: this is this course's one "Special Topic" module, not an adaptation of a Brown chapter, since his real textbook ends at Chapter 6. (5 min)
- Video: "Data Visualization in R: Correlation Matrix Heat Maps Using ggplot2" (see `Videos/Module_10_Videos.md`) (5-8 min)
- Live coding: compute the real `cor()` matrix on ten real numeric columns, reshape it with `reshape2::melt()`, build the raw heatmap (20 min)
- Live coding: polish the heatmap with `geom_text()` real labels and a fixed-range `viridis` diverging scale (15 min)
- Discussion: what is the real strongest non-diagonal correlation, and does it make real substantive sense? (5 min)

### Break (10 min)

## Segment 2 (approx. 55 min): The Same Association, Two Real Ways

- Recap Module 9's real `style_group` by `bldg_type` cross-tab and its bar chart treatments (5 min)
- Live coding: rebuild the exact same real cross-tab as a heatmap (15 min)
- In-Class VizLab (Part 1): in pairs, compare the heatmap to Module 9's 100% stacked bar chart side by side. Which real question is each better suited to answer? (20 min)
- Guided discussion: report back (15 min)

### Break (10 min)

## Segment 3 (approx. 55 min): A First Look Beyond R, and Wrap-Up

- Lecture (no coding): a short, honest survey of Tableau, Python's plotting libraries, and Power BI, as covered in the Student Notes (20 min)
- Video: "Tableau vs Power BI comparison - which is best for you to learn?" (see `Videos/Module_10_Videos.md`) (5-8 min)
- In-Class VizLab (Part 2): in the same pairs, discuss and write down one real skill from this course (not a specific R function) that would transfer directly to any of these other tools (15 min)
- Preview Major Assignment 3 and the final project (10 min)

## Materials Needed

- `ames_housing.csv` loaded in every student's RStudio session.
- `ggplot2`, `scales`, `viridis`, and `reshape2` installed and loaded (confirm `reshape2` is installed before class; it is a new package for this module).
- Projector access for the live-coding demonstration.
