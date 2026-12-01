# Module 1 Notes: Confidence Intervals for Proportions

**Confidence interval (CI):** a range of plausible values for an unknown
population parameter, built from a sample. Form: point estimate +/-
margin of error.

**4 parts of a complete CI interpretation:** confidence level, population
of interest, interval bounds (lower, upper), sample size.

**1-sample proportion CI (normal approximation):**

p_hat +/- z* x sqrt( p_hat(1 - p_hat) / n )

z* = 1.645 (90%), 1.96 (95%), 2.576 (99%)

**2-sample proportion CI (difference, independent samples):**

(p_hat1 - p_hat2) +/- z* x sqrt( p_hat1(1-p_hat1)/n1 + p_hat2(1-p_hat2)/n2 )

**Using a CI to check a claim:** if the claimed value falls outside the
interval, the data do not support the claim.

**Using a CI to check for a difference:** if 0 falls inside the interval
for a difference, there is no significant difference between the two
groups at that confidence level. Always state which group is higher
when there is a real difference.

**Width:** higher confidence level -> wider interval. Larger sample
size -> narrower interval.

**In R:** `binom.test()` or `prop.test()` for one proportion;
`prop.test()` with counts from a contingency table for two proportions.
See `Coding_Exercise/` for worked examples.
