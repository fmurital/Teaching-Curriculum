# Module 10: Decision Trees, Random Forests, and Boosting

Week 10. A three-part lecture, delivered as three decks.

Part 1 covers classification and regression trees: the classification
versus regression versus clustering distinction and where trees sit
within supervised learning; the classic Tan, Steinbach & Kumar
Refund/Marital-Status/Taxable-Income/Cheat training-data example and its
resulting tree; induction (growing a tree from data) versus deduction
(running a new record down a finished tree); the StatQuest "Loves Cool
As Ice" worked example that builds Gini impurity from scratch, including
a real weighted-average split calculation and a real numeric-threshold
search; tree depth, overfitting, and the bias-variance tradeoff; cost-
complexity pruning; axis-aligned decision boundaries; a real classic
regression-tree example and the published ISLR Carseats regression tree;
and a real worked R example (`rpart`) on 400 real GRE/GPA/college-rank
admissions records.

Part 2 covers Random Forests: the motivation for ensembling many trees
rather than trusting one; the real StatQuest "Heart Disease" worked
bootstrap-sampling example; growing a tree on a bootstrap sample using
only a random subset of predictors at each split; aggregating many
trees by majority vote or averaging; Out-of-Bag (OOB) error as a free,
built-in validation estimate; the broader cross-validation family
(train/test split, K-fold, leave-one-out); the distinction between
model parameters and hyperparameters; a hyperparameter-tuning procedure;
and a full real worked R example (`ranger` + `caret`) tuning a random
forest on the real Sonar data set (208 sonar returns, 60 predictors).

Part 3 covers Gradient Boosting and XGBoost: the additive (one-tree-at-
a-time) alternative to Random Forests' aggregation strategy; the real
StatQuest "Height / Favorite Color / Gender predicting Weight" worked
regression example, carried through five full steps (initial prediction,
residuals, fitting a tree to the residuals, scaling by a learning rate,
and updating the residuals); why boosting for classification swaps in
log-odds and negative log-likelihood; why the method is called
"gradient" boosting (the residual is a special case of the negative
gradient of the loss function); the overfitting risk that motivates
regularization; and XGBoost's own regularized objective, similarity
score, output-value formula, gain-based pruning (gamma), and learning
rate (eta), each illustrated with the real StatQuest "Drug Dosage /
Drug Effectiveness" worked numeric example.

- `Lecture_Slides/`: three decks, built directly against the course's
  own native `10_part1_DecisionTree.pptx` (52 slides), `10_part2_RForests.pptx`
  (29 slides), and `10_part3_Boosting.pptx` (29 slides), in the classic
  template used throughout this course. Every equation (Gini impurity,
  entropy, cost-complexity pruning, the bootstrap-OOB probability limit,
  the gradient-boosting update rule, the classification loss function,
  the gradient definition, and XGBoost's similarity score, output value,
  and regularized objective) is rendered as real typeset mathematics.
  Several purely decorative or copyrighted images from the native decks
  (stock photos, a board-game analogy photo, and two movie stills used
  as visual puns) are dropped entirely per the course's standing image
  policy, with the idea they stood for kept in plain prose instead; this
  is a reduction in decorative images only, not in course content. Two
  genuine data graphics in the native Part 2 deck (the mtry-tuning curve
  and the OOB-error-versus-trees curve) were sourced in the original
  from a public blog's own numbers; both are replaced here with real
  figures generated from this course's own R run on the Sonar data set,
  using the exact same tuning grid as the coding exercise.
- `Coding_Exercise/`: three R scripts, one per part, run end to end in R
  and verified against the numbers shown on the slides.
  `module10_part1_decision_trees.R` fits a real classification tree
  with `rpart` to 400 real GRE/GPA/college-rank admissions records,
  reproducing the real cptable, the pruned tree, and predictions for
  four new applicants. `module10_part2_random_forests.R` tunes a real
  random forest with `ranger` and `caret` on the real Sonar data set (a
  5-fold cross-validated grid over `mtry` and `min.node.size`),
  reproducing the real tuning results, confusion matrix, and variable-
  importance ranking. `module10_part3_boosting.R` tunes a real gradient-
  boosted model with `gbm` and `caret` on the same Sonar data and train/
  test split, since the xgboost R package has no installable binding in
  this environment; see the Instructor Notes for the full disclosure on
  that substitution. Students may use R, Python, or SAS; these scripts
  show the R version.
