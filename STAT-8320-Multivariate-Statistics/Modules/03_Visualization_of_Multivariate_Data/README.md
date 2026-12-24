# Module 3: Visualization of Multivariate Data

Week 3. Johnson & Wichern, Ch. 4.

Graphical methods for exploring multivariate data before formal modeling
begins: univariate histograms and normalizing transformations, bivariate
scatterplots and outlier detection, and the core descriptive measures
(mean vector, covariance matrix, correlation matrix, total variation, and
generalized sample variance). Closes with a hands-on bridge to R using the
UCI Wine dataset: matrix scatterplots, labeled/colored scatterplots, and
finding the most highly correlated pairs of variables.

- `Lecture_Slides/`: built directly against the course's own native
  `Lecture 3 Visualizing Multivariate Data.pptx`, reusing its real
  figures (the calcium histogram, the four-panel transformation
  comparison, and the calcium-vs-iron scatterplot) and its worked
  examples. Every worked number from the real `nutrient.txt` data was
  independently verified by computation before being placed on a slide.
  See `Curriculum_Resources/References/README.md` for full course credit.
- `Coding_Exercise/`: `module3_nutrient_summary.R` (mean vector,
  covariance and correlation matrices, total variation, generalized
  variance, and the skewness comparison for calcium's normalizing
  transformation) and `module3_wine_visualization.R` (the course's own
  R tutorial applied to the UCI Wine dataset: matrix scatterplot,
  labeled/colored scatterplot, most-highly-correlated pairs, generalized
  variance and total variance). Both were run end to end in RStudio and
  confirmed to reproduce the numbers shown on the slides. `nutrient.txt`
  is included for the first script; the second downloads its data
  directly from the UCI repository. Students may use R, Python, SAS, or
  any language they prefer; these scripts show the R version.
