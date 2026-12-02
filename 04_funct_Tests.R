## Functions for the hypothesis tests (used in 41_Tests.Rmd).


## Finds the excess deaths in each pandemic month, compared with 2019.
## Input: df, the data; cause, a death count column; group_var, a factor column or "none"; level, the group to keep.
## Output: a table with the deaths, excess deaths and percent excess.
monthly_excess <- function(df, cause, group_var = "none", level = "none") {
  totals   <- monthly_totals(df, cause, group_var, level)
  baseline <- totals$deaths[1:12]
  pandemic <- totals[totals$time_index >= 15, ]

  pandemic$baseline   <- baseline[pandemic$month]
  pandemic$excess     <- pandemic$deaths - pandemic$baseline
  pandemic$pct_excess <- 100 * pandemic$excess / pandemic$baseline
  return(pandemic)
}


## Tests whether the mean of x is 0 with a t-test.
## Input: x, a vector of numbers; name, a label for the test.
## Output: a table with the mean, confidence interval and p-value.
ttest_mean_zero <- function(x, name) {
  test_res <- t.test(x = x, mu = 0)
  result <- data.frame(test = name,
                       n = length(x),
                       mean = round(test_res$estimate, 2),
                       ci_lower = round(test_res$conf.int[1], 2),
                       ci_upper = round(test_res$conf.int[2], 2),
                       p_value = test_res$p.value)
  return(result)
}


## Tests whether each race/ethnicity group had a different percent excess than White people.
## Input: df, the data; cause, a death count column.
## Output: a table with the mean difference, confidence interval and p-value for each group.
compare_with_white <- function(df, cause) {
  white  <- monthly_excess(df, cause, "race_ethnicity", "Non-Hispanic White")
  groups <- levels(df$race_ethnicity)
  groups <- groups[groups != "Non-Hispanic White"]

  mean_diff <- rep(NA, length(groups))
  ci_lower  <- rep(NA, length(groups))
  ci_upper  <- rep(NA, length(groups))
  p_value   <- rep(NA, length(groups))
  for (g in 1:length(groups)) {
    group_excess <- monthly_excess(df, cause, "race_ethnicity", groups[g])
    difference   <- group_excess$pct_excess - white$pct_excess
    test_res     <- ttest_mean_zero(difference, groups[g])
    mean_diff[g] <- test_res$mean
    ci_lower[g]  <- test_res$ci_lower
    ci_upper[g]  <- test_res$ci_upper
    p_value[g]   <- test_res$p_value
  }

  result <- data.frame(group = groups, mean_diff = mean_diff,
                       ci_lower = ci_lower, ci_upper = ci_upper,
                       p_value = p_value)
  return(result)
}


## Finds COVID-19 deaths and excess deaths from other causes in each pandemic month.
## Input: df, the data.
## Output: a table with COVID-19 deaths and excess deaths from other causes.
covid_vs_other <- function(df) {
  all_excess <- monthly_excess(df, "all_cause")
  covid      <- monthly_totals(df, "covid_underlying")
  covid      <- covid$deaths[covid$time_index >= 15]

  result <- data.frame(time_index = all_excess$time_index,
                       covid = covid,
                       other_excess = all_excess$excess - covid)
  return(result)
}
