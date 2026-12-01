# Module 3 Notes: Introduction to Hypothesis Testing

## The logic

1. State H0 (the claim being tested, always with an equality) and Ha
   (what we're trying to find evidence for).
2. Choose alpha (the significance level, usually .05).
3. Compute a test statistic and its p-value.
4. Decide: if p-value < alpha, reject H0; otherwise, fail to reject H0.
5. Interpret the decision in the context of the original question.

A small p-value is evidence against H0. Failing to reject H0 is not
the same as proving H0 true; it means there is not enough evidence
to conclude otherwise.

## Type I and Type II error

- **Type I error**: rejecting H0 when it is actually true (a false
  positive). Its probability is alpha.
- **Type II error**: failing to reject H0 when it is actually false (a
  false negative).

## One proportion

H0: p = p0. Test statistic uses a z-distribution.

In R: `prop.test(x, n, p = p0, alternative = "...", correct = FALSE)`.
`alternative` is `"two.sided"`, `"less"`, or `"greater"` depending on
Ha.

## Two proportions

H0: p1 - p2 = 0.

In R: `prop.test(x = c(x1, x2), n = c(n1, n2), alternative = "...")`.

## One mean

H0: mu = mu0. Sigma unknown uses a t-distribution with df = n - 1.

In R: `t.test(x, mu = mu0, alternative = "...", conf.level = ...)`.
As with confidence intervals, check the normality assumption first
(see Module 2's checklist) when the sample size is small.

## Interpreting a hypothesis test result

"At the [alpha]% significance level, we [reject / fail to reject] the
null hypothesis (p = [p-value]) and conclude that [plain-language
conclusion about the actual question asked]."
