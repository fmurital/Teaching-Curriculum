# Module 9: Factor Analysis

Week 9. Johnson & Wichern, Ch. 9 (Factor Analysis).

Covers the common factor model as a latent-variable model (each observed
variable decomposes into a common part, shared through m unobserved
common factors, plus a specific part unique to that variable); the
one-common-factor model and its path diagram; a classical-test-theory
bridge from true score to observed score that motivates why the specific
factor bundles together pure measurement error and item-specific error;
the general m-factor model in both scalar and matrix form (Sigma = LL' +
Psi); the mean, variance, and correlation assumptions the model makes and
the variance-covariance structure (including communality) those
assumptions imply; two estimation methods, the principal component method
and maximum likelihood estimation, including how each estimates the
loadings and specific variances and what a Heywood case is; the real
Places Rated Almanac worked example (329 U.S. communities, 9
quality-of-life criteria) carried over from Module 8, with real parameter
counting, eigenvalue tables, loading tables, communality calculations,
and a real SAS residual-correlation (uniqueness) matrix; significance
tests for how many factors are enough, including the real result that
neither 3 nor 4 factors adequately fit this particular data set; factor
rotation (Varimax) and why rotation changes interpretability but not fit;
and the distinction between exploratory and confirmatory factor analysis.

- `Lecture_Slides/`: built directly against the course's own native
  `Lecture 9 Factor Analysis.pptx` (33 slides), reusing its four real
  data graphics (the one-common-factor path diagram, the data-collection
  flowchart, and the factor-pattern scatter plots before and after
  Varimax rotation). Every equation (the one-factor and m-factor models,
  the classical-test-theory derivation, the model assumptions, Sigma =
  LL' + Psi, the principal-component and maximum-likelihood estimators,
  the log-likelihood, the rotation matrix) is re-rendered as real
  typeset mathematics rather than left as a screenshot. Every real
  number from the native deck's Places Rated example (the 9-component
  eigenvalue table, the 9x3 loading table, the communality calculations,
  the 9x9 SAS residual-correlation matrix, the MLE iteration table
  showing a real Heywood case, and both the 3-factor and 4-factor
  significance tests) is transcribed faithfully from the native deck's
  own images, including the honest negative result that neither model
  fits adequately. See `Curriculum_Resources/References/README.md` for
  full course credit.
- `Coding_Exercise/`: `module9_factor_analysis.R`, covering two real,
  fully worked examples. Part 1 runs `factanal()` directly from the
  course's own real 5x5 correlation matrix for the "kids" data (145
  children, 5 tests), fitting both a 2-factor and a 1-factor model and
  reproducing the exact real uniquenesses, loadings, chi-square
  statistic, degrees of freedom, and P-value for each, printed in the
  course's own R walkthrough. Part 2 verifies, variable by variable, that
  the real published Places Rated factor loadings and uniquenesses from
  the course's own R walkthrough satisfy Sigma = LL' + Psi (communality
  equals the sum of squared loadings, and specific variance equals 1
  minus communality), since no raw 329x9 Places Rated data set is
  available in this project to re-run `factanal()` directly. The script
  was run end to end in R and every real printed value it claims to
  reproduce is checked in the script itself. Students may use R, Python,
  or SAS; this script shows the R version.
