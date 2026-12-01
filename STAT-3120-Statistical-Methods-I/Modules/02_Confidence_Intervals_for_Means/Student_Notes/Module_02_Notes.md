# Module 2 Notes: Confidence Intervals for Means

## One mean, sigma known

x_bar +/- z* (sigma / sqrt(n))

Use the normal critical value z*. Rare in practice (sigma is almost
never known), but it is the starting point for the logic of a CI.

## One mean, sigma unknown (the usual case)

x_bar +/- t*(df = n-1) (s / sqrt(n))

In R: `t.test(x, conf.level = ...)`. Add `mu = <claim>` to also get a
hypothesis test of that claim in the same output.

## Paired (dependent) samples

Work with the differences (time 2 - time 1, or vice versa, just be
consistent) and build a one-sample t CI on the differences.

In R: `t.test(x, y, paired = TRUE, conf.level = ...)`.

## Independent samples

x_bar1 - x_bar2 +/- t* x SE(difference)

Two versions, depending on whether the two groups' variances are
equal:

- **Pooled** (`var.equal = TRUE`): used when the equality-of-variance
  test does not reject equal variances.
- **Satterthwaite / Welch** (`var.equal = FALSE`, R's default): used
  when variances are not equal. When in doubt, Satterthwaite is the
  safer default; it is very close to pooled when variances really are
  equal.

In R: `var.test(y ~ group)` for the equality-of-variance test, then
`t.test(y ~ group, var.equal = TRUE/FALSE)` for the CI.

## Checking the normality assumption

Every CI procedure above assumes the data (or the paired differences)
are reasonably normal, especially at small sample sizes. No single
piece of evidence decides this alone; look at the whole body of
evidence:

- **Histogram**: roughly symmetric, bell-shaped.
- **Boxplot**: roughly symmetric, no extreme outliers.
- **Q-Q plot**: points fall close to the diagonal line.
- **Skewness**: close to 0 (roughly between -1 and 1 is usually fine).
- **Kurtosis**: close to 3 (a normal distribution's kurtosis).
- **Formal tests** (Shapiro-Wilk, Anderson-Darling,
  Kolmogorov-Smirnov): a small p-value is evidence against normality,
  but with a large sample size these tests flag even trivial, harmless
  departures from normality, so do not rely on a test alone.
- **Sample size**: with a large enough sample (rule of thumb: 30+),
  the Central Limit Theorem makes the procedure fairly robust to
  non-normality even if some other pieces of evidence look off.
- **Outliers**: a few extreme values can distort a small sample's mean
  and standard deviation more than they would a large sample's.

## Interpreting a confidence interval

"We are [confidence level]% confident that the true [parameter] is
between [lower] and [upper], based on a sample of [n]." For a
difference, also say which group is higher when 0 is not in the
interval, and note that a difference interval containing 0 means no
statistically significant difference was found.
