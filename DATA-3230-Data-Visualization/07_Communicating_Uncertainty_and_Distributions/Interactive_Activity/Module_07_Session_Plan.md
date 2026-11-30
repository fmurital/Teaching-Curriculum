# Module 7 Class Session Plan (3 Hours)

This session plan follows the course's standard three-segment structure, with a 10-minute break after each of the first two segments. The slide deck itself is organized into three labeled segments (A through C), matching the sections below.

## Segment 1: Filtering to Real Groups and the Boxplot (about 60 minutes)

- Concept Introduction (10 min): Frame this module's running real question: how does typical sale price, and the real spread of sale price, differ across house style in Ames, Iowa, and how does the full shape of that spread compare between the two most common styles?
- Demonstration (10 min): Live-run `table(housing$house_style)` together, and let the class see that 3 of the 8 real styles have fewer than 25 real sales each.
- Discussion (5 min): Ask the class what could go wrong with a boxplot built on a group with only 6 real sales, before confirming that its shape would mostly reflect sampling noise rather than a real style-level pattern.
- Demonstration (10 min): Live-filter to the 5 kept styles, and live-run the `aggregate()` call producing real `n`, median, Q1, and Q3 per style.
- Demonstration (10 min): Live-build the raw, default-order boxplot, then reorder by real median and rebuild it with a dollar-formatted axis and real title.
- Video (3 min): Play the boxplot-fundamentals video from `Videos/Module_07_Videos.md`.
- Reflection (5 min): One-minute written response: name one real boxplot you have seen (in the news, in a class, anywhere) where the groups were not ordered by what the chart was actually showing.

## Break (10 minutes)

## Segment 2: Half-Violin Plots (about 50 minutes)

- Concept Introduction (5 min): Reconnect to the boxplot's five real numbers, and ask what those five numbers cannot show about a distribution's real shape.
- Demonstration (10 min): Filter to the two largest real styles, `1Story` and `2Story`, together.
- Demonstration (10 min): Live-run the raw `see::geom_violinhalf()` plot with no formatting.
- Discussion (5 min): Ask the class to describe, in their own words, the real difference in shape they can see between the two styles that the earlier boxplot did not make as visible.
- Demonstration (15 min): Live-layer a thin, white `geom_boxplot(width = 0.1)` on top of the half-violin, add fill colors, a dollar-formatted axis, and a real title and subtitle.
- Wrap-Up (5 min): Compare the finished half-violin plot side by side with the finished boxplot from Segment 1, and ask the class when they would reach for one over the other.

## Break (10 minutes)

## Segment 3: Standard Error and the In-Class VizLab (about 60 minutes)

- Concept Introduction (10 min): Connect this module back to Module 6's standard-error work: a boxplot's median and a half-violin's shape both describe a real sample, not a certainty, and Module 6's standard-error reasoning still applies to any one group shown here.
- Demonstration (10 min): Live-run `aggregate()` again on just the two filtered styles, and compare the real median gap ($150,750 for `1Story` versus $188,000 for `2Story`) against the real spread (IQR) each style shows.
- Discussion (10 min): Ask the class whether a $37,250 real median gap feels large or small once they have also seen how wide each style's own real IQR is.
- Interactive Activity (25 min): In-Class VizLab. In pairs, students pick a different categorical column (for example `bldg_type` or `overall_qual`, grouped into a few real bins), build their own real boxplot across its categories, then pick the two largest categories and build a half-violin comparison, and share one real shape difference their chart surfaced that they did not expect.
- Wrap-Up (5 min): Preview Module 8 (communicating association between two real quantitative variables), and confirm Lab 7, the practice questions, and the Module 7 quiz are due before then.

## Materials Needed

Projector or screen for the live R demonstrations, and students' own laptops with R, RStudio, and `ames_housing.csv` already set up from Modules 1 through 6.
