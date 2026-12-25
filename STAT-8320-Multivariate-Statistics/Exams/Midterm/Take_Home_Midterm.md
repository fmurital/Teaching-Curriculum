# STAT 8320: Take-Home Midterm

**Covers:** Modules 1 through 6 (Introduction to Multivariate Techniques;
Matrix Operations, Random Vectors, and the Multivariate Normal
Distribution; Visualization of Multivariate Data; Multiple Linear
Regression Review and Multivariate Regression; ANOVA Review and MANOVA;
Linear Discriminant Analysis).

**Format:** Take-home, open-notes (your own notes, the lecture slides,
and the syllabus's reference textbooks), closed-collaboration. Due
Friday at 11:59 PM per the course schedule. This is followed by a short
individual defense appointment; see `Defense_Appointment_Guide.md` in
this folder for what that covers and why.

**Academic integrity:** per the syllabus, you are expected to generate
your own work independently. Submitting content generated or
substantially assisted by another person or an AI tool is a violation of
the KSU Code of Academic Integrity. Show your reasoning, not just a final
number or conclusion, on every question below.

**Length guidance:** most questions should be answerable in half a page
to a page of prose, equations, or both. There is no minimum length
requirement; a complete, correct, well-reasoned answer is the goal.

---

## Question 1 (Module 1-2: Foundations). 10 points

A researcher measures `q = 4` variables on each of `n = 50` subjects and
stacks the results into a data matrix `X` (50 rows, 4 columns).

(a) Write the sample mean vector and the sample variance-covariance
matrix `S_n` in terms of `X`, using the same notation as the lecture
(do not just name them; write the actual matrix expressions).

(b) Explain, in your own words, what the generalized sample variance
`|S_n|` measures that the four individual variances alone do not, and
give a concrete scenario (not necessarily from the lecture) where two
data sets could have identical individual variances but very different
generalized sample variances.

(c) Suppose one of the four variables is reported in different units
(say, grams instead of kilograms) by a data-entry error, multiplying
every value of that one column by 1000. Explain what happens to `S_n`
and to the total variation `tr(S_n)`, and why this is a practical reason
to consider standardizing variables (via the correlation matrix `R`)
before certain multivariate procedures.

## Question 2 (Module 2: Multivariate Normal). 12 points

Let `X` be a `q x 1` random vector following a multivariate normal
distribution with mean vector `mu` and variance-covariance matrix
`Sigma`.

(a) State the density function of `X`, and identify which part of the
expression is responsible for the elliptical (rather than circular, in
general) shape of its contours of constant density.

(b) Explain, using the eigen-decomposition of `Sigma`, why the axes of
those elliptical contours align with the eigenvectors of `Sigma`, and
why the relative lengths of the axes are governed by the square roots of
the eigenvalues.

(c) Two variables `X1` and `X2` are jointly normal with correlation
`rho = 0`. Is it necessarily true that `X1` and `X2` are independent?
Answer this precisely (your answer should distinguish the general
jointly-normal case from a case where normality is not assumed), and
explain why this particular property of the multivariate normal is
useful when building multivariate statistical procedures.

## Question 3 (Module 3: Visualization). 10 points

A colleague shows you a 5x5 sample correlation matrix `R` computed from
five nutrient variables (one of which, vitamin A, is measured on a much
larger numeric scale than the other four) and tells you "the generalized
sample variance is dominated by vitamin A, so I am dropping vitamin A
from the analysis."

(a) Explain what it means for the generalized sample variance to be
"dominated" by one variable, and why a variable's raw measurement scale
(rather than its actual importance to the research question) can cause
this.

(b) Is dropping the variable the right fix? Propose and justify an
alternative that addresses the scale problem without discarding
information, referencing at least one specific visualization or
transformation technique from the lecture.

(c) Briefly describe one multivariate visualization (other than a single
scatterplot) that would help you decide, before doing any formal
analysis, whether vitamin A is behaving like an outlier-prone variable or
simply a large-scale one.

## Question 4 (Module 4: Multivariate Regression). 14 points

A researcher fits the multivariate regression below on the built-in
`mtcars` data set, predicting both fuel economy (`mpg`) and horsepower
(`hp`) jointly from number of cylinders (`cyl`) and transmission type
(`am`, 0 = automatic, 1 = manual):

```
                  mpg        hp
(Intercept)  34.522443 -98.54980
cyl          -2.500958  37.25338
am            2.567035  36.26341
```

A joint test of each predictor's effect across both responses (Type II
MANOVA, Pillai's trace) gives:

```
    Df test stat approx F num Df den Df   Pr(>F)
cyl  1   0.75511   43.169      2     28 2.79e-09 ***
am   1   0.36918    8.193      2     28  0.00158 **
```

(a) Interpret the `cyl` row of the coefficient table in plain language:
what does it say happens to `mpg` and to `hp` as the number of cylinders
increases by one, holding transmission type fixed, and why do the two
signs make physical sense together?

(b) Explain, in your own words, why a researcher would prefer this joint
multivariate regression and its MANOVA test over simply running two
separate simple/multiple linear regressions (one for `mpg`, one for
`hp`) and looking at each one's own p-values.

(c) Both `cyl` and `am` are statistically significant in the joint test
above. Does that guarantee that each is also significant in its own
single-response regression (the `mpg`-only model, say)? Explain why or
why not, referencing what the MANOVA test statistic is actually
aggregating across.

## Question 5 (Module 5: MANOVA). 14 points

A two-way MANOVA is fit on a real soil-chemistry data set (9 chemical
response variables: pH, nitrogen, bulk density, phosphorus, calcium,
magnesium, potassium, sodium, and electrical conductivity), with two
categorical factors: `Contour` (3 levels: depression, slope, top) and
`Depth` (4 levels of soil depth). Wilks' and Roy's statistics for each
main effect:

```
Contour:  Wilks = 0.1154, approx F(18,56) = 6.05,  p = 9.41e-08
          Roy   = 4.599,  approx F(9,29)  = 14.82, p = 1.23e-08

Depth:    Wilks = 0.00918, approx F(27,82.4) = 12.16, p = 6.86e-19
          Roy   = 34.226,  approx F(9,30)    = 114.09, p = 1.04e-20
```

(a) Both effects are significant at any reasonable alpha level, but one
effect's test statistics are far more extreme than the other's. Which
factor, `Contour` or `Depth`, has the stronger overall association with
the joint soil-chemistry profile, and how do you know from the numbers
above (point to the specific statistics, not just the p-values)?

(b) Wilks' statistic is a product-based measure (smaller means a
stronger effect) while Roy's is based on the largest eigenvalue (larger
means a stronger effect). Explain briefly why both statistics agree on
the ranking of these two effects here, and describe one kind of data
pattern where Wilks' and Roy's statistics could disagree about which of
two effects is "stronger."

(c) Suppose a follow-up univariate ANOVA on electrical conductivity
alone shows `Contour` is significant but several of the other 8
responses individually show no significant `Contour` effect. Is this
consistent with the joint MANOVA result in part (a)? Explain why running
9 separate univariate ANOVAs instead of the single MANOVA would change
your error-rate control, and why that matters for how you report these
results.

## Question 6 (Module 6: Discriminant Analysis). 14 points

A discriminant analysis is performed on Fisher's iris data (4 flower
measurements, 3 species, 50 observations per species). Box's M test for
equal covariance matrices across the three species gives chi-squared =
140.943 on 20 degrees of freedom, p < 0.001. A 10-fold cross-validation
comparing LDA and QDA on the same data gives an average held-out
accuracy of 0.98 for LDA and 0.98 for QDA.

(a) What does Box's M test's result tell you about the assumption LDA
relies on but QDA does not? State that assumption precisely.

(b) Given that Box's M firmly rejects equal covariance matrices, why
might LDA and QDA still perform essentially identically in cross-
validated accuracy here? Discuss at least one concrete reason (think
about what QDA has to estimate that LDA does not, and what that costs
when group sample sizes are only moderate).

(c) A classmate argues "Box's M rejected equality, so we should always
use QDA instead of LDA." Evaluate this argument. Is statistical
significance of Box's M, by itself, sufficient grounds for preferring
QDA in every such case? What else would you want to know before making
that recommendation?

## Question 7 (Synthesis). 16 points

MANOVA (Module 5) and discriminant analysis (Module 6) both start from
the same basic setup: several continuous response variables measured
across two or more groups.

(a) Explain the conceptual difference in what each procedure is *for*:
what question is MANOVA answering, and what question is discriminant
analysis answering, even though both make use of between-group and
within-group variation?

(b) Fisher's original derivation of the linear discriminant function
maximizes the ratio of between-group to within-group variance along a
projection direction. Explain, in your own words, how this connects to
the same between-group (`H`) and within-group (`E`) sum-of-squares-and-
cross-products matrices that appear in the MANOVA test statistics
(Wilks, Pillai, Hotelling-Lawley, Roy).

(c) If a MANOVA test on `k` groups and `p` responses comes back strongly
non-significant (the groups show no detectable difference in their mean
vectors), what does that imply, if anything, about how well a
discriminant analysis could classify new observations into those same
`k` groups? Justify your answer.

## Question 8 (Applied Scenario). 10 points

You are consulting for a university athletics department. They give you
a data set with eight performance-tracking variables (sprint speed,
vertical jump, reaction time, and five others) measured on 200 athletes
across four sports, and they ask two separate questions: (1) "Do our
four sports' athletes genuinely differ, on average, in this performance
profile, or could the differences we see just be noise?" and (2) "Given
a new athlete's eight measurements, which of our four sports is the best
fit for them?"

(a) Which of the two questions calls for MANOVA, and which calls for
discriminant analysis? Justify your answer by connecting each question's
wording to what each procedure actually tests or produces.

(b) Before running either procedure, name two multivariate assumptions
you would want to check on this data set (drawing on material from
Modules 2, 5, and 6), and briefly describe one diagnostic or test for
each.

(c) Suppose it turns out `sprint speed` is measured in two different
units across two of the four sports' data collection systems (one in
meters per second, one in miles per hour) and nobody caught this before
handing you the data. Explain concretely how this error could distort
the answer to question (1), question (2), or both.

---

**Submission:** a single PDF, typed, with each question's parts labeled
to match this document. Show derivations and reasoning for full credit;
a correct final answer with no supporting reasoning earns partial credit
at most.
