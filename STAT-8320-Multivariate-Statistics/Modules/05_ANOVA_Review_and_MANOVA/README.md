# Module 5: ANOVA Review and MANOVA

Week 5. Johnson & Wichern, Ch. 6 (Comparisons of Several Multivariate
Means).

Reviews regression with categorical predictors and coding schemes as a
bridge into group-comparison methods, then covers one-way ANOVA (model,
assumptions, the F-test, Tukey HSD and other multiple-comparison
corrections) and extends it to one-way MANOVA for several correlated
response variables at once: the SSCP decomposition (H and E), and the
four test statistics built from them (Wilks' Lambda, Pillai's Trace,
Hotelling-Lawley Trace, Roy's Largest Root). Closes with two-way ANOVA
and two-way MANOVA, including testing the interaction before the main
effects and what to do after a null hypothesis is rejected.

- `Lecture_Slides/`: built directly against the course's own native
  `Lecture 5 ANOVA Review and MANOVA.pptx`, reusing its real schematic
  figures (the one-way ANOVA signal/noise distribution plot, the
  skull-measurement MANOVA illustration, the birth-weight/smoking
  scatterplot matrix, and a rice randomized-block design illustration)
  and its real worked examples. Expanded per the standing
  minimum-standard rule: the SSCP partition and the four MANOVA test
  statistics each get their own slide with a plain-language explanation
  (rather than being crowded onto one dense slide), and every worked
  example is a real dataset from the course's own R tutorials, not an
  invented one: the hairpain one-way ANOVA (pain threshold by hair
  colour), the hilo one-way MANOVA (fertilizer level vs. yield and seed
  weight), the Festuca two-way ANOVA (soil pH x Calluna presence), and
  the peanuts two-way MANOVA (location x variety). Complete worked
  solutions are also given for the course's own real in-class-practice
  assignments: the iris one-way MANOVA, and the carData::Soils two-way
  MANOVA. Every worked number was reproduced live in R in RStudio before
  being placed on a slide. See `Curriculum_Resources/References/README.md`
  for full course credit.
- `Coding_Exercise/`: `module5_anova_manova.R` (the hairpain one-way
  ANOVA with Tukey HSD and four multiple-comparison corrections, the hilo
  one-way MANOVA including a from-scratch Box's M test and an LDA
  post-hoc, and the full worked iris in-class-practice solution) and
  `module5_two_way.R` (the Festuca two-way ANOVA, the peanuts two-way
  MANOVA, and the full worked carData::Soils in-class-practice solution).
  Both were run end to end in Faruk's own RStudio and confirmed to
  reproduce the numbers shown on the slides. `FESTUCA.CSV` is included
  for the second script; the peanuts data is small enough to be hardcoded
  directly in the script from the course's own tutorial, and iris and
  carData::Soils are built into base R and the carData package and need
  no separate file. Students may use R, Python, SAS, or any language they
  prefer; these scripts show the R version.
