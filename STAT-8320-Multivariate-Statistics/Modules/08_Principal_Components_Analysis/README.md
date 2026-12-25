# Module 8: Principal Component Analysis

Week 8. Johnson & Wichern, Ch. 8 (Principal Components).

Covers eigenvalues and eigenvectors of a square matrix, worked numerically
for a 2x2 and a 3x3 example; the spectral decomposition theorem for
symmetric matrices (A = PLP') and what it says about determinants, trace,
and the properties of population and sample covariance matrices; quadratic
forms and their connection to variance; the formal definition of principal
components as variance-maximizing linear combinations of the original
variables, including the Lagrangian derivation of why the solution is an
eigenvector of the covariance matrix; total variation and proportion of
variance explained; estimating population quantities from a sample; the
real Places Rated Almanac worked example (329 U.S. communities, 9
quality-of-life criteria), run both on the raw (covariance-matrix) data and
on the standardized (correlation-matrix) data, with real eigenvalue
tables, scree plots, component-loading tables, and a component-score
scatter plot; and the distinction between PCA as a descriptive technique
versus a hypothesis-testing procedure.

- `Lecture_Slides/`: built directly against the course's own native
  `Lecture 8 Principal Components Analysis.pptx` (47 slides), reusing its
  three real data graphics (the raw-data and standardized scree plots and
  the PC1-vs-PC2 component-score scatter plot for the Places Rated data).
  Every equation (eigenvalue/eigenvector definitions, the spectral
  decomposition, quadratic forms, the PCA variance-maximization setup, the
  Lagrangian derivation) is re-rendered as real typeset mathematics rather
  than left as a screenshot. Every real number from the native deck's
  Places Rated example (the raw-data 9-component eigenvalue table, the
  9x5 eigenvector table, the 9x3 PC-correlation table, and the
  standardized-data equivalents of all three) is transcribed faithfully
  from the native deck's own images. See
  `Curriculum_Resources/References/README.md` for full course credit.
- `Coding_Exercise/`: `module8_pca.R`, covering two real, fully worked
  examples. Part 1 runs PCA on the course's own small "test12" data set
  (2 test scores for 8 students, raw data fully available), reproducing
  the exact real correlation (r = 0.989078), eigenvalues, loadings, and
  all 8 students' component scores printed in the course's own R
  walkthrough. Part 2 demonstrates PCA run directly from a correlation
  matrix with no raw data available (the course's own 3x3 real
  correlation-matrix example), showing that `princomp(covmat = .)`
  recovers the same eigenvalues and loadings as working from raw data,
  but produces no component scores, since there is no data to score. The
  script was run end to end in R and every real printed value it claims
  to reproduce is checked in the script itself. Students may use R,
  Python, or SAS; this script shows the R version.
