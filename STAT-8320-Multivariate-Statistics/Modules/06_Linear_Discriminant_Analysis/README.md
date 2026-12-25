# Module 6: Discriminant Analysis

Week 6. Johnson & Wichern, Ch. 11 (Discrimination and Classification).

Covers discrimination (building a classification rule from labeled
training data) versus classification (applying that rule to a new,
unlabeled case); Fisher's Linear Discriminant and its between-class/
within-class optimization problem; Bayes' Rule and the classification
decision rule for two and for several populations; discriminant analysis
in 7 steps (collect training data, specify priors, test covariance
homogeneity, estimate parameters, compute discriminant functions,
estimate misclassification probabilities, classify new observations);
linear discriminant analysis (LDA) under a common covariance matrix,
including its equivalence to canonical variate analysis; estimating
misclassification probabilities honestly (resubstitution vs. train/test
vs. cross-validation); and quadratic discriminant analysis (QDA) when the
covariance matrices are not homogeneous.

- `Lecture_Slides/`: built directly against the course's own native
  `Lecture 6 Discriminant Analysis.pptx`, reusing its real schematic
  figures (the Poor-vs-Good distribution-overlap diagram, the generic
  classification-boundary scatter plot, and Fisher's two-ellipse
  "sensible rule" diagram) and its conceptual structure and real worked
  Insect Data example (flea-beetle species identification, Lubischew
  1962, as used in Johnson & Wichern). Two real embedded figures from the
  native deck are deliberately not reproduced (a bankruptcy-study journal
  screenshot and a face-recognition results table containing real
  photographs); both are instead cited by author and summarized in
  original prose. Expanded per the standing minimum-standard rule: Bayes'
  Rule, the posterior probability, the general decision rule, and each of
  the 7 steps get their own slide with a plain-language explanation, and
  the LDA theory (multivariate normal density, pairwise score difference,
  linear discriminant function, estimated linear score function, pooled
  covariance matrix) is built up one piece at a time rather than crowded
  onto one slide. Three worked examples are given, each with real computed
  numbers: the hilo fertilizer data LDA (reusing Module 5's own dataset),
  the UCI Wine LDA/QDA workflow (Box's M test, resubstitution and honest
  70/30 train/test cross-validated accuracy), and a complete worked
  solution to the course's own real in-class-practice assignment (LDA/QDA
  on Fisher's iris data). The Insect Data worked example is transcribed
  faithfully from the native deck's own real numbers rather than
  independently re-verified; see `Instructor_Notes/` for why, and the
  disclosure directly on that slide. See
  `Curriculum_Resources/References/README.md` for full course credit.
- `Coding_Exercise/`: `module6_lda_wine.R` (the hilo fertilizer LDA and the
  full UCI Wine LDA/QDA workflow, including a from-scratch Box's M
  implementation and a 70/30 train/test cross-validation) and
  `module6_iris_practice.R` (the full worked Fisher's iris in-class-
  practice solution: exploring the data, a Box's M test, fitting both LDA
  and QDA, predictions, and 10-fold cross-validated accuracy). Both were
  run end to end in Faruk's own RStudio and confirmed to reproduce the
  numbers shown on the slides. hilo is hardcoded from Module 5's own
  dataset, the UCI Wine data is fetched live from its original source URL,
  and iris is built into base R; no separate data file is needed. Students
  may use R, Python, or SAS; this script shows the R version.
