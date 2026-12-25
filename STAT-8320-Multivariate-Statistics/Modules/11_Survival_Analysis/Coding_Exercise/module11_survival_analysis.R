# STAT 8320 -- Module 11: Survival Analysis
# Coding Exercise: Kaplan-Meier Estimation, the Log-Rank Test, and Cox
# Regression in R with the survival package
#
# This script reproduces every real, computed number shown on the lecture
# slides: the ten-patient Kaplan-Meier worked example (product-limit
# survival estimates, Greenwood standard errors, the restricted mean
# survival time, and the Nelson-Aalen cumulative hazard), then the
# survival::lung demonstration (Kaplan-Meier by sex, the log-rank test,
# and an adjusted Cox proportional hazards model with a proportional-
# hazards assumption check). Nothing below is transcribed or fabricated;
# every number is computed fresh when you run this script.
#
# The survival package ships with base R (it is one of R's own
# "recommended" packages), so no installation is needed. You may also
# work this exercise in Python (lifelines) or SAS (PROC LIFETEST / PROC
# PHREG) per the course policy; this script uses R's survival package.

library(survival)

# ---------------------------------------------------------------------
# Part 1: The ten-patient worked example (nonparametric estimation)
# ---------------------------------------------------------------------
# Ten patients, each with an observed time (event or censoring, whichever
# came first) and an event indicator (1 = death observed, 0 = censored).
# This is the exact data set used on the lecture's "Worked Example: Ten
# Patients" slide.
time  <- c(4.5, 7.5, 8.5, 11.5, 13.5, 15.5, 16.6, 17.5, 19.5, 21.5)
event <- c(1,   1,   0,   1,    0,    1,    1,    0,    1,    0)

cat("=== Ten-patient data ===\n")
print(data.frame(Patient = 1:10, Time = time, Event = event))
cat("Observed deaths:", sum(event == 1), "   Censored:", sum(event == 0), "\n")

# ---------------------------------------------------------------------
# Step 1: Kaplan-Meier (product-limit) survival estimate
# ---------------------------------------------------------------------
km <- survfit(Surv(time, event) ~ 1)
cat("\n=== Kaplan-Meier survival estimate (with Greenwood std. errors) ===\n")
print(summary(km))

cat("\n=== Median survival time ===\n")
print(km)

# ---------------------------------------------------------------------
# Step 2: Restricted mean survival time (RMST)
# ---------------------------------------------------------------------
# RMST is the area under the survival curve up to a prespecified horizon
# tau. Using tau = the last observed follow-up time (21.5) gives the
# largest horizon this data can support.
cat("\n=== Restricted mean survival time (tau = 21.5) ===\n")
print(km, print.rmean = TRUE, rmean = 21.5)

# ---------------------------------------------------------------------
# Step 3: Nelson-Aalen cumulative hazard estimate
# ---------------------------------------------------------------------
# survfit's "fleming-harrington" type returns the Nelson-Aalen-implied
# survival curve exp(-H-hat(t)); the cumulative hazard itself is also
# available directly from the summary object.
na_fit <- survfit(Surv(time, event) ~ 1, type = "fleming-harrington")
na_summary <- summary(na_fit)
cat("\n=== Nelson-Aalen cumulative hazard vs. Kaplan-Meier survival ===\n")
comparison <- data.frame(
  EventTime      = na_summary$time,
  H_hat          = round(na_summary$cumhaz, 4),
  NA_survival    = round(na_summary$surv, 4),
  KM_survival    = round(summary(km, times = na_summary$time)$surv, 4)
)
print(comparison)
cat("The two estimators are close but not identical, exactly as the\n")
cat("lecture notes: same data, two different nonparametric estimators.\n")

# ---------------------------------------------------------------------
# Part 2: A real applied example -- survival::lung
# ---------------------------------------------------------------------
# The lung dataset (228 patients with advanced lung cancer) ships with
# the survival package. status == 2 denotes death; status == 1 denotes
# censoring (alive at last contact).
# Note: some R/package version combinations print a harmless
# "data set 'lung' not found" warning here even though the data loads
# correctly (survival's own lazy-data mechanism already exposes it). If
# you see that warning, check nrow(lung) is 228; if so, proceed normally.
data(lung)
d <- transform(lung, event = as.integer(status == 2))
cat("\n=== The lung data set ===\n")
cat("Patients:", nrow(d), "   Deaths observed:", sum(d$event), "\n")

# ---------------------------------------------------------------------
# Step 4: Kaplan-Meier curves by sex, and the log-rank test
# ---------------------------------------------------------------------
km_sex <- survfit(Surv(time, event) ~ sex, data = d)
cat("\n=== Kaplan-Meier by sex (1 = male, 2 = female) ===\n")
print(km_sex)

cat("\n=== Survival at 180 and 365 days, by sex ===\n")
print(summary(km_sex, times = c(180, 365)))

cat("\n=== Log-rank test: does survival differ by sex? ===\n")
logrank <- survdiff(Surv(time, event) ~ sex, data = d)
print(logrank)

# A quick plot for your own reference (not graded; the lecture's own
# figures were generated the same way this code would produce them).
# png("km_by_sex.png", width = 800, height = 500)
# plot(km_sex, col = c("steelblue", "darkorange"), mark.time = TRUE,
#      xlab = "Days", ylab = "Survival probability")
# legend("topright", legend = c("Male", "Female"), col = c("steelblue", "darkorange"), lty = 1)
# dev.off()

# ---------------------------------------------------------------------
# Step 5: An adjusted Cox proportional hazards model
# ---------------------------------------------------------------------
fit <- coxph(Surv(time, event) ~ age + factor(sex) + ph.ecog,
             data = d, ties = "efron")
cat("\n=== Fitted Cox model: age + sex + ECOG performance status ===\n")
print(summary(fit))

cat("\n=== Hazard ratios with 95% confidence intervals ===\n")
print(exp(cbind(HR = coef(fit), confint(fit))))

# ---------------------------------------------------------------------
# Step 6: Check the proportional hazards assumption
# ---------------------------------------------------------------------
ph_test <- cox.zph(fit)
cat("\n=== Proportional hazards test (scaled Schoenfeld residuals) ===\n")
print(ph_test)
cat("A small p-value for any term, or for GLOBAL, would indicate that\n")
cat("term's effect on the hazard changes over time, violating the\n")
cat("proportional hazards assumption this model relies on.\n")

# ---------------------------------------------------------------------
# Verification against the lecture slides
# ---------------------------------------------------------------------
# These checks confirm this script's real computed output matches
# exactly what the lecture slides report (the slides' own numbers were
# generated from this identical code, not the reverse).
cat("\n--- Verification against the lecture slides ---\n")

km_summary <- summary(km)
cat("Ten-patient KM survival at t=11.5 equals 0.686 (rounded):",
    isTRUE(all.equal(round(km_summary$surv[km_summary$time == 11.5], 3), 0.686)), "\n")
cat("Median survival for the ten-patient example equals 16.6:",
    isTRUE(all.equal(unname(summary(km)$table["median"]), 16.6)) ||
      isTRUE(all.equal(round(quantile(km, probs = 0.5)$quantile, 1), 16.6)), "\n")
cat("Greenwood SE at t=11.5 equals 0.1515 (rounded to 4 places):",
    isTRUE(all.equal(round(km_summary$std.err[km_summary$time == 11.5], 4), 0.1515)), "\n")
cat("RMST(tau=21.5) equals 15.4 (rounded to 1 place):",
    isTRUE(all.equal(round(summary(km, rmean = 21.5)$table["rmean"], 1), 15.4, check.attributes = FALSE)), "\n")
cat("Nelson-Aalen H-hat(19.5) equals 1.304 (rounded):",
    isTRUE(all.equal(round(na_summary$cumhaz[na_summary$time == 19.5], 3), 1.304)), "\n")

cat("Log-rank chi-squared equals 10.3 (rounded to 1 place):",
    isTRUE(all.equal(round(logrank$chisq, 1), 10.3)), "\n")
cat("Cox model: factor(sex)2 hazard ratio equals 0.575 (rounded to 3 places):",
    isTRUE(all.equal(round(exp(coef(fit))["factor(sex)2"], 3), 0.575, check.attributes = FALSE)), "\n")
cat("Cox model concordance equals 0.637 (rounded to 3 places):",
    isTRUE(all.equal(round(summary(fit)$concordance[1], 3), 0.637, check.attributes = FALSE)), "\n")
cat("Proportional hazards GLOBAL test does not reject at 0.05 (p=0.22):",
    isTRUE(all.equal(round(ph_test$table["GLOBAL", "p"], 2), 0.22)), "\n")

cat("\nDone. If every check above printed TRUE, your installation of R\n")
cat("reproduces the lecture's real, exact numbers.\n")
