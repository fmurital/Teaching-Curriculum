# Module 6 Notes: Categorical Variable Associations

## Describing two categorical variables

A clustered (side-by-side) bar chart compares raw counts across
groups; a stacked bar chart shows the same counts stacked instead of
side by side; a 100% stacked bar chart rescales each bar to
percentages, which is the easiest version for comparing the
*distribution* of one variable across levels of the other.

## Chi-square test of independence (two categorical variables)

H0: the two variables are independent (not associated). Ha: they are
associated.

In R: build the table with `table()` or `xtabs()`, then
`chisq.test(table)`. Compare the observed counts to the test's
`$expected` counts; the cell-by-cell contribution to the test
statistic is `(observed - expected)^2 / expected`, and the cells with
the largest values are driving the association (or lack of one).

## Chi-square goodness-of-fit test (one categorical variable)

H0: the category proportions equal some claimed set of values (often,
but not always, equal proportions). Ha: at least one proportion
differs.

In R: `chisq.test(x = counts, p = c(...))`, where `p` is the
hypothesized proportion for each category, in the same order as the
counts.

## Relative risk and odds ratio (2x2 table only)

Set the table up with the exposure/group of interest in the rows and
the outcome in the columns, "yes/exposed" first in each.

- **Risk** (in a group) = (count with the outcome) / (total in that
  group).
- **Relative risk (RR)** = risk in the exposed/treatment group /
  risk in the unexposed/comparison group. RR = 1 means no difference
  in risk; RR > 1 means higher risk in the first group.
- **Odds** (in a group) = (count with the outcome) / (count without
  the outcome).
- **Odds ratio (OR)** = odds in the exposed/treatment group / odds in
  the unexposed/comparison group. Same interpretation direction as
  RR, but OR is always farther from 1 than RR.

Interpretation template: "[Group A] is [RR/OR] times as likely to
[outcome] compared to [Group B]."

In R: `epi.2by2()` from package `epiR`, given a 2x2 table built with
`xtabs()`, reports RR and OR with confidence intervals directly - but
it's worth being able to compute both by hand from the raw counts too
(risk and odds are just ratios of counts), since that's how the
in-class activity asks for them.
