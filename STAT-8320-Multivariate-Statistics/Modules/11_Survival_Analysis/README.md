# Module 11: Survival Analysis

Week 11. A single lecture deck covering time-to-event data from first
principles through applied Cox regression.

The module opens with what makes time-to-event data different from an
ordinary regression or classification target: the timing of an event
matters, not simply whether it happened, and some event times are only
partially observed through censoring. It defines the observed data
formally (Y = min(T, C), the censoring indicator), distinguishes right,
left, and interval censoring, and states the independent-censoring
assumption that the rest of the module relies on. It then builds up the
survival function, the hazard function, and the cumulative hazard,
including the exponential-distribution special case, and derives the
likelihood contribution of a right-censored observation.

The nonparametric estimation section works a real ten-patient data set by
hand from start to finish: the Kaplan-Meier product-limit estimator is
derived from first principles (the chain rule for conditional survival),
then applied step by step across all ten observed times, with a dedicated
slide continuing the calculation past the first four updates so students
see the full build rather than a jump to a finished table. Greenwood's
formula for the standard error of the Kaplan-Meier estimate, the median
and restricted mean survival time, and the Nelson-Aalen cumulative hazard
estimator are each introduced with a real worked-number slide applying the
formula to the same ten-patient data, so every formula in this section is
followed immediately by its own real computed example rather than staying
abstract.

The group-comparison section builds the log-rank test from a single
event time's arithmetic (observed versus expected events) up to the full
test statistic, then grounds the abstract formula with a real applied
result: the `survival::lung` data set split by sex, showing the actual
log-rank chi-squared statistic from a live R run.

The regression section covers the Cox proportional hazards model, hazard
ratio interpretation, the partial likelihood (including tied-event-time
handling), and the connection from a fitted hazard ratio back to an
absolute survival prediction. The proportional hazards assumption itself
is illustrated with a real figure and checked with a real worked example:
the actual `cox.zph()` output from the Cox model fit later in the module's
own computational lab, so students see a concrete "what a pass looks
like" before running the check themselves.

The computational lab shows the real R code for both the Kaplan-Meier/
log-rank demonstration and the Cox regression demonstration on the lung
data set, each immediately followed by a dedicated slide showing the
actual console output from a live run (median survival by sex, the
log-rank result, the fitted hazard ratios, and the concordance), rather
than leaving the code's output to students' imagination.

- `Lecture_Slides/`: one 45-slide deck, built in the classic template used
  throughout this course. The native source for this module
  (`Introduction_to_Survival_Analysis.pptx`) is the one module in this
  course whose original file was not already in the classic orange/
  black-bar template, so this module's rebuild is a template migration of
  real content (the same situation Module 2 was in), not a direct visual
  port. All 24 formulas are rendered as real typeset mathematics; the
  four real statistical-graphic figures in the native deck (a staggered-
  entry calendar-time-versus-subject-time diagram, three contrasting
  hazard-shape survival curves, the ten-patient Kaplan-Meier step curve,
  and a proportional-hazards illustration) are reused directly, since
  none of them is a copyrighted or photographic image. Eight slides
  beyond the native 37 add a worked-numbers bridge wherever the course's
  standing minimum-standard rule calls for one: continuing the Kaplan-
  Meier calculation past the first four events, and real worked
  applications of Greenwood's formula, the restricted mean survival time,
  the Nelson-Aalen estimator, the log-rank test, the proportional-hazards
  check, and the two real-output console slides in the computational lab.
- `Coding_Exercise/`: `module11_survival_analysis.R`, run end to end in R
  and verified against the numbers shown on the slides. It reproduces the
  ten-patient Kaplan-Meier table, Greenwood standard errors, restricted
  mean survival time, and Nelson-Aalen comparison, then fits the real
  `survival::lung` Kaplan-Meier-by-sex, log-rank, and adjusted Cox models
  shown in the lecture's computational lab, with a proportional-hazards
  check. The `survival` package ships with base R, so no installation is
  needed. Students may use R, Python (`lifelines`), or SAS (`PROC
  LIFETEST` / `PROC PHREG`) per the course policy; this script shows the
  R version.
