## Functions for the linear models (used in 51_Models.Rmd).


## Makes a table of monthly deaths for the models.
## Input: df, the data; cause, a death count column; group_var, a factor column or "none"; level, the group to keep.
## Output: a table with the log of deaths, the month and the period.
model_data <- function(df, cause, group_var = "none", level = "none") {
  totals <- monthly_totals(df, cause, group_var, level)
  totals$log_deaths <- log(totals$deaths)
  totals$month  <- factor(totals$month)
  totals$period <- factor(ifelse(totals$time_index >= 15, "Pandemic",
                                 "Pre-pandemic"),
                          levels = c("Pre-pandemic", "Pandemic"))
  return(totals)
}


## Fits a linear model of log monthly deaths on the period and the month.
## Input: df, cause, group_var and level as in model_data(); with_period, FALSE to leave the period out.
## Output: the fitted model.
fit_pandemic_model <- function(df, cause, group_var = "none", level = "none",
                               with_period = TRUE) {
  data <- model_data(df, cause, group_var, level)
  if (with_period) {
    mod <- lm(log_deaths ~ period + month, data = data)
  } else {
    mod <- lm(log_deaths ~ month, data = data)
  }
  return(mod)
}


## Fits the model for each group and finds the effect of the pandemic.
## Input: df, the data; cause, a death count column; group_var, a factor column.
## Output: a table with the percent increase, p-value and R-squared for each group.
pandemic_effect_table <- function(df, cause, group_var) {
  groups  <- levels(df[, group_var])
  b       <- rep(NA, length(groups))
  p_value <- rep(NA, length(groups))
  r2      <- rep(NA, length(groups))
  r2_base <- rep(NA, length(groups))

  for (g in 1:length(groups)) {
    mod      <- fit_pandemic_model(df, cause, group_var, groups[g])
    mod_base <- fit_pandemic_model(df, cause, group_var, groups[g],
                                   with_period = FALSE)
    coefs      <- summary(mod)$coefficients
    b[g]       <- coefs["periodPandemic", "Estimate"]
    p_value[g] <- coefs["periodPandemic", "Pr(>|t|)"]
    r2[g]      <- summary(mod)$r.squared
    r2_base[g] <- summary(mod_base)$r.squared
  }

  result <- data.frame(group = groups,
                       coefficient = round(b, 3),
                       pct_increase = round(100 * (exp(b) - 1), 1),
                       p_value = p_value,
                       r_squared = round(r2, 2),
                       r_squared_no_period = round(r2_base, 2))
  return(result)
}
