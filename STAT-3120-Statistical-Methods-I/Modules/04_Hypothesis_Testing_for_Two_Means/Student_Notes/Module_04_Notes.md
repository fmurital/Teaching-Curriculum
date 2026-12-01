# Module 4 Notes: Hypothesis Testing for Two Means

## Deciding paired vs. independent

Ask: are the two measurements taken on the *same* subjects (before
and after, left and right), or on two *different* groups of subjects?
Same subjects -> paired. Different subjects -> independent.

## Paired (dependent) samples

H0: mu_diff = 0. Work with the differences, same as Module 2's paired
CI, then run `t.test(x, y, paired = TRUE, alternative = "...")`.

## Independent samples

H0: mu1 - mu2 = 0. Check equality of variance first
(`var.test(y ~ group)`), then use pooled (`var.equal = TRUE`) if
variances are equal, Satterthwaite (`var.equal = FALSE`) if not, same
decision rule as Module 2's independent-samples CI.

Both procedures assume (or are robust to, at a large sample size) a
reasonably normal distribution of the data (independent samples) or
the differences (paired samples) -- check it with the same evidence
checklist from Module 2's notes.

## Interpreting the result

"At the [alpha]% significance level, we [reject / fail to reject] the
null hypothesis, t([df]) = [t-stat], p = [p-value], and conclude
[plain-language conclusion]." For a one-sided test, also say which
direction was tested.
