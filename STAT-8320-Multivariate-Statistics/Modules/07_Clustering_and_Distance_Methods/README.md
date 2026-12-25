# Module 7: Cluster Analysis

Week 7. Johnson & Wichern, Ch. 12 (Clustering, Distance Methods, and
Ordination).

Covers the goal of cluster analysis (finding unknown group structure in
data, as opposed to discriminant analysis, which classifies into already-
known groups); measures of association for continuous variables
(Euclidean, Minkowski, Canberra, Czekanowski) and the four properties any
valid distance measure must satisfy; measures of association for binary
variables (the 2x2 contingency table and Johnson and Wichern's similarity
coefficients); agglomerative hierarchical clustering and the single,
complete, average, and centroid linkage methods; dendrograms and how to
read and cut them; the real Woodyard Hammock forest-composition worked
example (72 sites, 13 tree species, complete-linkage dendrogram cut into
six clusters, with the one-way ANOVA table and cluster-means table that
identify which species actually distinguish the clusters); standardization
of observations; partitioning (non-hierarchical) methods, especially
K-means, including the full worked numeric example (four items, two
starting partitions compared by total within-cluster sum of squares);
Ward's method as a hierarchical/K-means hybrid; K-medoids clustering and
its pam/clara/fanny variants; and objective methods for choosing the
number of clusters (average silhouette width, the elbow method, the gap
statistic).

- `Lecture_Slides/`: built directly against the course's own native
  `Lecture 7 Clustering.pptx` (61 slides), reusing its real figures
  (the Woodyard Hammock dendrograms for all four linkage methods, the
  linkage-method scatter diagrams, the overview and K-medoids flowcharts,
  the silhouette and gap-statistic plots, and the Paliy and Shankar 2016
  technique-selection flowchart that also appears in Module 1). One
  purely decorative stock photo in the native deck (an unrelated apple
  assortment, illustrating nothing about the data) is not reproduced. All
  of the deck's real numeric content is transcribed faithfully: the
  13-species Woodyard Hammock table, the one-way ANOVA F-table, the
  six-cluster means table, and the fully worked K-means numeric example
  are retyped as native slide text and tables from the real numbers shown
  in the native deck, rather than left as screenshots. Per the standing
  minimum-standard rule, a new bridge slide ties the K-means
  within-cluster sum of squares criterion back to the Error and Hypothesis
  SSCP matrices from Module 5's own MANOVA content, directly answering
  this module's own stated learning target ("explain the analogy between
  k-means and ANOVA"). See `Curriculum_Resources/References/README.md`
  for full course credit.
- `Coding_Exercise/`: `module7_clustering.R`, covering two real, fully
  worked examples. Part 1 reproduces the course's own 11-language
  number-name dissimilarity example (hierarchical clustering with single
  linkage, complete linkage, and Ward's method, plus cutting the tree with
  `cutree`), using the exact dissimilarity values printed in the course's
  own `Cluster-analysis-R-code.pdf`. Part 2 demonstrates K-means (choosing
  k with a scree/elbow plot, `nstart` for a stable solution, and
  interpreting cluster centers) on R's built-in `USArrests` data set,
  standing in for the course document's own 97-country birth/death/
  infant-mortality K-means example: that example is hosted at an external
  course website whose full 97-row table could not be independently
  re-verified in this session, so a real, base-R-provided data set with
  the same structure is used instead, and the original is left as a
  pointer for students who want the exact country-level numbers. The
  script was run end to end in R and confirmed to reproduce every number
  and figure it reports. Students may use R, Python, or SAS; this script
  shows the R version.
