@{<NOTE>
<TITLE>Multiple regression</TITLE>
<HEAD1>Multiple regression</HEAD1>
<HEAD2>Python</HEAD2>
<HEAD3>Imports</HEAD3>
<PY>
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
import statsmodels.formula.api as smf
import statsmodels.api as sm
</PY>
<HEAD3>Load data</HEAD3>
<PY>
df = pd.read_csv("mydata.csv")

# Name of response variable
response = "y"

# Make sure df is already defined.
# Numerical columns are treated as numerical regressors.
# String/categorical columns are treated as categorical regressors.
</PY>

<HEAD3>Exploration</HEAD3>
<PY>
# ------------------------------------------------------------
# 8. SCATTERPLOT MATRIX
# ------------------------------------------------------------

# Includes response and all numerical regressors.
# For very large datasets, consider sampling observations.

numeric_df = df.select_dtypes(include=np.number)

pd.plotting.scatter_matrix(
    numeric_df,
    figsize=(12, 12),
    diagonal="hist",
    alpha=0.6
)
plt.suptitle("Scatterplot Matrix", y=1.02)
plt.show()

</PY>

<HEAD3>Fit multiple regression</HEAD3>
<PY>
# Construct formula using all columns except response.
predictors = [c for c in df.columns if c != response]

# Q() allows column names containing spaces or special characters.
formula = (
    'Q("' + response + '") ~ ' +
    " + ".join('Q("' + c + '")' for c in predictors)
)

model = smf.ols(formula, data=df).fit()

print("\nREGRESSION SUMMARY")
print(model.summary())
</PY>

<HEAD3>COEFFICIENT TABLE AND CONFIDENCE INTERVALS</HEAD3>
<PY>
coef_table = pd.DataFrame({
    "Coefficient": model.params,
    "Std Error": model.bse,
    "t statistic": model.tvalues,
    "p value": model.pvalues,
    "Lower 95% CI": model.conf_int()[0],
    "Upper 95% CI": model.conf_int()[1]
})

print("\nCOEFFICIENT TABLE")
print(coef_table)
</PY>

<HEAD3>GOODNESS OF FIT</HEAD3>
<PY>
print("\nGOODNESS OF FIT")
print("R-squared          :", model.rsquared)
print("Adjusted R-squared :", model.rsquared_adj)
print("Residual std. error:", np.sqrt(model.mse_resid))
print("F statistic        :", model.fvalue)
print("F-test p-value     :", model.f_pvalue)
print("Number of observations:", int(model.nobs))
</PY>
<HEAD3>Diagnosic plots</HEAD3>
<PY>
# ------------------------------------------------------------
# 4. OBSERVED VERSUS FITTED VALUES
# ------------------------------------------------------------

fitted = model.fittedvalues
residuals = model.resid
observed = model.model.endog

plt.figure(figsize=(7, 6))
plt.scatter(observed, fitted, alpha=0.7)
low = min(observed.min(), fitted.min())
high = max(observed.max(), fitted.max())
plt.plot([low, high], [low, high], "r--")
plt.xlabel("Observed values")
plt.ylabel("Fitted values")
plt.title("Observed versus Fitted Values")
plt.grid(alpha=0.3)
plt.show()
</PY>

<PY>
# ------------------------------------------------------------
# 5. RESIDUALS VERSUS FITTED VALUES
# ------------------------------------------------------------

plt.figure(figsize=(7, 5))
plt.scatter(fitted, residuals, alpha=0.7)
plt.axhline(0, color="red", linestyle="--")
plt.xlabel("Fitted values")
plt.ylabel("Residuals")
plt.title("Residuals versus Fitted Values")
plt.grid(alpha=0.3)
plt.show()

# ------------------------------------------------------------
# 6. NORMAL Q-Q PLOT OF RESIDUALS
# ------------------------------------------------------------

sm.qqplot(residuals, line="45", fit=True)
plt.title("Normal Q-Q Plot of Residuals")
plt.show()
</PY>

<PY>
# ------------------------------------------------------------
# 7. HISTOGRAM OF RESIDUALS
# ------------------------------------------------------------

plt.figure(figsize=(7, 5))
sns.histplot(residuals, kde=True)
plt.xlabel("Residuals")
plt.title("Histogram of Residuals")
plt.show()
</PY>


<PY>
# ------------------------------------------------------------
# 13. COOK'S DISTANCE AND INFLUENTIAL OBSERVATIONS
# ------------------------------------------------------------

influence = model.get_influence()
cooks_d = influence.cooks_distance[0]

plt.figure(figsize=(9, 5))
plt.stem(
    np.arange(len(cooks_d)),
    cooks_d
)
plt.xlabel("Observation number")
plt.ylabel("Cook's distance")
plt.title("Cook's Distance")
plt.show()
</PY>

<PY>
# ------------------------------------------------------------
# 15. RESIDUALS AGAINST EACH NUMERICAL REGRESSOR
# ------------------------------------------------------------

for col in numeric_df.columns:
    if col == response:
        continue

    plt.figure(figsize=(6, 4))
    plt.scatter(df.loc[model.model.data.row_labels, col],
                residuals, alpha=0.6)
    plt.axhline(0, color="red", linestyle="--")
    plt.xlabel(col)
    plt.ylabel("Residuals")
    plt.title(f"Residuals versus {col}")
    plt.grid(alpha=0.3)
    plt.show()
</PY>


<HEAD2>R</HEAD2>
<R>
install.packages(c("car", "lmtest"))


# ============================================================
# MULTIPLE LINEAR REGRESSION: COMPLETE ANALYSIS IN R
# ============================================================

library(car)
library(lmtest)

# ------------------------------------------------------------
# 0. LOAD DATA
# ------------------------------------------------------------

# Example:
# df <- read.csv("mydata.csv")

# Name of response variable
response <- "y"

# All remaining columns are regressors
predictors <- setdiff(names(df), response)

# Construct formula automatically
form <- reformulate(predictors, response = response)

# ------------------------------------------------------------
# 1. FIT MULTIPLE LINEAR REGRESSION
# ------------------------------------------------------------

model <- lm(form, data = df)

cat("\nREGRESSION SUMMARY\n")
print(summary(model))

# ------------------------------------------------------------
# 2. COEFFICIENT TABLE AND CONFIDENCE INTERVALS
# ------------------------------------------------------------

cat("\nCOEFFICIENT TABLE\n")
print(coef(summary(model)))

cat("\n95% CONFIDENCE INTERVALS\n")
print(confint(model))

# ------------------------------------------------------------
# 3. GOODNESS OF FIT
# ------------------------------------------------------------

s <- summary(model)

cat("\nGOODNESS OF FIT\n")
cat("R-squared          :", s$r.squared, "\n")
cat("Adjusted R-squared :", s$adj.r.squared, "\n")
cat("Residual std. error:", s$sigma, "\n")
cat("F statistic        :", s$fstatistic[1], "\n")

f <- s$fstatistic

cat("F-test p-value     :",
    pf(f[1], f[2], f[3], lower.tail = FALSE), "\n")

cat("Number of observations:",
    nobs(model), "\n")

# ------------------------------------------------------------
# 4. OBSERVED VERSUS FITTED VALUES
# ------------------------------------------------------------

observed <- model.response(model.frame(model))
fitted <- fitted(model)

plot(
  observed, fitted,
  xlab = "Observed values",
  ylab = "Fitted values",
  main = "Observed versus Fitted Values",
  pch = 19,
  col = "blue"
)

abline(0, 1, col = "red", lty = 2)

# ------------------------------------------------------------
# 5. RESIDUALS VERSUS FITTED VALUES
# ------------------------------------------------------------

plot(
  fitted(model), residuals(model),
  xlab = "Fitted values",
  ylab = "Residuals",
  main = "Residuals versus Fitted Values",
  pch = 19
)

abline(h = 0, col = "red", lty = 2)

# ------------------------------------------------------------
# 6. NORMAL Q-Q PLOT
# ------------------------------------------------------------

qqnorm(
  residuals(model),
  main = "Normal Q-Q Plot of Residuals"
)

qqline(residuals(model), col = "red")

# ------------------------------------------------------------
# 7. HISTOGRAM OF RESIDUALS
# ------------------------------------------------------------

hist(
  residuals(model),
  breaks = 20,
  probability = TRUE,
  main = "Histogram of Residuals",
  xlab = "Residuals",
  col = "lightblue"
)

lines(
  density(residuals(model)),
  col = "red",
  lwd = 2
)

# ------------------------------------------------------------
# 8. SCATTERPLOT MATRIX
# ------------------------------------------------------------

# Include response and numerical regressors.
# Categorical regressors are excluded.

numeric_df <- df[
  sapply(df, is.numeric)
]

pairs(
  numeric_df,
  main = "Scatterplot Matrix",
  pch = 19,
  col = rgb(0, 0, 1, 0.4)
)

# ------------------------------------------------------------
# 13. COOK'S DISTANCE
# ------------------------------------------------------------

cook <- cooks.distance(model)

plot(
  cook,
  type = "h",
  xlab = "Observation number",
  ylab = "Cook's distance",
  main = "Cook's Distance"
)

abline(
  h = 4 / nobs(model),
  col = "red",
  lty = 2
)


# ------------------------------------------------------------
# 15. RESIDUALS AGAINST EACH NUMERICAL REGRESSOR
# ------------------------------------------------------------

mf <- model.frame(model)

for (col in predictors) {

  if (is.numeric(mf[[col]])) {

    plot(
      mf[[col]],
      residuals(model),
      xlab = col,
      ylab = "Residuals",
      main = paste("Residuals versus", col),
      pch = 19
    )

    abline(h = 0, col = "red", lty = 2)
  }
}
</R>

<HEAD2>categorical regressors</HEAD2>
<HEAD3>Python</HEAD3>
<PY>
# All columns other than the response are regressors.

predictors = [c for c in df.columns if c != response]

# Treat strings, categorical columns and Boolean columns
# as categorical regressors.
#
# IMPORTANT:
# If an integer column represents categories rather than
# a quantitative variable, explicitly include it in
# categorical_columns below.

categorical_columns = []

# Example:
# categorical_columns = ["education_level", "region"]

terms = []

for c in predictors:

    is_categorical = (
        pd.api.types.is_object_dtype(df[c])
        or isinstance(df[c].dtype, pd.CategoricalDtype)
        or pd.api.types.is_bool_dtype(df[c])
        or c in categorical_columns
    )

    if is_categorical:
        terms.append(f'C(Q("{c}"))')
    else:
        terms.append(f'Q("{c}")')


# ------------------------------------------------------------
# 2. FIT MULTIPLE LINEAR REGRESSION
# ------------------------------------------------------------

# C() instructs statsmodels to use dummy-variable coding.
# By default, treatment coding is used, with one category
# serving as the reference category.

formula = f'Q("{response}") ~ ' + ' + '.join(terms)

model = smf.ols(formula, data=df).fit()

print("\nREGRESSION SUMMARY")
print(model.summary())
</PY>
<HEAD3>R</HEAD3>

<R>

# ============================================================
# MULTIPLE LINEAR REGRESSION: COMPLETE R PROGRAM
#
# Covers:
# 1. Loading data
# 2. Numerical and categorical regressors
# 3. OLS regression
# 4. Coefficients, tests and confidence intervals
# 5. Observed versus fitted plot
# 6. Residual diagnostic plots
# 7. Scatterplot matrix
# 8. Multicollinearity (VIF)
# 9. Heteroscedasticity tests
# 10. Normality test
# 11. Autocorrelation test
# 12. Cook's distance
# 13. Residuals against individual regressors
# 14. Robust standard errors
#
# Required additional packages:
# install.packages(c("car", "lmtest", "sandwich"))
# ============================================================


# ------------------------------------------------------------
# 0. LOAD PACKAGES AND DATA
# ------------------------------------------------------------

library(car)
library(lmtest)
library(sandwich)

# Load your data.
# Example:
# df <- read.csv("mydata.csv")

# Name of continuous response variable.
response <- "y"

# ------------------------------------------------------------
# 1. IDENTIFY NUMERICAL AND CATEGORICAL REGRESSORS
# ------------------------------------------------------------

# All columns other than response are regressors.

predictors <- setdiff(names(df), response)

# R automatically treats factor variables as categorical.
# Character variables are converted to factors automatically
# by model.matrix() and lm().

# IMPORTANT:
# If an integer column represents categories rather than
# a quantitative variable, explicitly convert it to factor.

categorical_columns <- c()

# Example:
# categorical_columns <- c("education_level", "region")

for (col in categorical_columns) {
  df[[col]] <- factor(df[[col]])
}

# Convert character regressors to factors explicitly.

for (col in predictors) {
  if (is.character(df[[col]])) {
    df[[col]] <- factor(df[[col]])
  }
}

# ------------------------------------------------------------
# 2. FIT MULTIPLE LINEAR REGRESSION
# ------------------------------------------------------------

# lm() automatically generates dummy variables for factors.
# By default, the first factor level is the reference category.

form <- reformulate(
  predictors,
  response = response
)

model <- lm(form, data = df)

cat("\nREGRESSION SUMMARY\n")
print(summary(model))


# ------------------------------------------------------------
# 3. COEFFICIENT TABLE AND CONFIDENCE INTERVALS
# ------------------------------------------------------------

cat("\nCOEFFICIENT TABLE\n")
print(coef(summary(model)))

cat("\n95% CONFIDENCE INTERVALS\n")
print(confint(model))


# ------------------------------------------------------------
# 4. GOODNESS OF FIT
# ------------------------------------------------------------

s <- summary(model)

cat("\nGOODNESS OF FIT\n")

cat("R-squared          :", s$r.squared, "\n")
cat("Adjusted R-squared :", s$adj.r.squared, "\n")
cat("Residual std. error:", s$sigma, "\n")
cat("F statistic        :", s$fstatistic[1], "\n")

f <- s$fstatistic

cat(
  "F-test p-value     :",
  pf(f[1], f[2], f[3], lower.tail = FALSE),
  "\n"
)

cat("Number of observations:", nobs(model), "\n")


# ------------------------------------------------------------
# 5. OBSERVED VERSUS FITTED VALUES
# ------------------------------------------------------------

observed <- model.response(model.frame(model))
fitted_values <- fitted(model)

plot(
  observed,
  fitted_values,
  xlab = "Observed values",
  ylab = "Fitted values",
  main = "Observed versus Fitted Values",
  pch = 19,
  col = "blue"
)

abline(0, 1, col = "red", lty = 2)


# ------------------------------------------------------------
# 6. RESIDUALS VERSUS FITTED VALUES
# ------------------------------------------------------------

plot(
  fitted(model),
  residuals(model),
  xlab = "Fitted values",
  ylab = "Residuals",
  main = "Residuals versus Fitted Values",
  pch = 19
)

abline(h = 0, col = "red", lty = 2)


# ------------------------------------------------------------
# 7. NORMAL Q-Q PLOT
# ------------------------------------------------------------

qqnorm(
  residuals(model),
  main = "Normal Q-Q Plot of Residuals"
)

qqline(residuals(model), col = "red")


# ------------------------------------------------------------
# 8. HISTOGRAM OF RESIDUALS
# ------------------------------------------------------------

hist(
  residuals(model),
  breaks = 20,
  probability = TRUE,
  main = "Histogram of Residuals",
  xlab = "Residuals",
  col = "lightblue"
)

lines(
  density(residuals(model)),
  col = "red",
  lwd = 2
)


# ------------------------------------------------------------
# 9. SCATTERPLOT MATRIX
# ------------------------------------------------------------

# Includes response and numerical regressors.
# Categorical regressors are omitted.

numeric_df <- df[
  sapply(df, is.numeric)
]

pairs(
  numeric_df,
  main = "Scatterplot Matrix",
  pch = 19,
  col = rgb(0, 0, 1, 0.4)
)


# ------------------------------------------------------------
# 10. MULTICOLLINEARITY: VARIANCE INFLATION FACTORS
# ------------------------------------------------------------

cat("\nVARIANCE INFLATION FACTORS\n")

print(vif(model))

# For categorical regressors with multiple degrees of freedom,
# car::vif() may report GVIF rather than ordinary VIF.
# Adjusted GVIF is also provided.


# ------------------------------------------------------------
# 11. BREUSCH-PAGAN TEST FOR HETEROSCEDASTICITY
# ------------------------------------------------------------

cat("\nBREUSCH-PAGAN TEST\n")

print(bptest(model))


# ------------------------------------------------------------
# 12. WHITE TEST FOR HETEROSCEDASTICITY
# ------------------------------------------------------------

# White's test can be obtained by allowing the auxiliary
# variance regression to include squares and cross-products.

cat("\nWHITE TEST\n")

print(bptest(model, ~ fitted(model) + I(fitted(model)^2)))


# ------------------------------------------------------------
# 13. NORMALITY TEST: SHAPIRO-WILK
# ------------------------------------------------------------

# Shapiro-Wilk accepts between 3 and 5000 observations.
# For larger datasets, take a random sample.

r <- residuals(model)

if (length(r) >= 3) {

  set.seed(123)

  r_sample <- if (length(r) > 5000) {
    sample(r, 5000)
  } else {
    r
  }

  cat("\nSHAPIRO-WILK TEST\n")

  print(shapiro.test(r_sample))
}


# ------------------------------------------------------------
# 14. DURBIN-WATSON TEST
# ------------------------------------------------------------

cat("\nDURBIN-WATSON TEST\n")

print(dwtest(model))

# Particularly relevant for time-ordered observations.
# The observation order must be meaningful.


# ------------------------------------------------------------
# 15. COOK'S DISTANCE
# ------------------------------------------------------------

cook <- cooks.distance(model)

plot(
  cook,
  type = "h",
  xlab = "Observation number",
  ylab = "Cook's distance",
  main = "Cook's Distance"
)

# Common screening threshold: 4/n.
# This is a heuristic, not a formal significance test.

abline(
  h = 4 / nobs(model),
  col = "red",
  lty = 2
)

influential <- which(cook > 4 / nobs(model))

cat("\nPOTENTIALLY INFLUENTIAL OBSERVATIONS\n")

print(influential)


# ------------------------------------------------------------
# 16. SCALE-LOCATION PLOT
# ------------------------------------------------------------

plot(
  fitted(model),
  sqrt(abs(rstandard(model))),
  xlab = "Fitted values",
  ylab = "Sqrt(|Standardized residuals|)",
  main = "Scale-Location Plot",
  pch = 19
)


# ------------------------------------------------------------
# 17. RESIDUALS AGAINST INDIVIDUAL NUMERICAL REGRESSORS
# ------------------------------------------------------------

mf <- model.frame(model)

for (col in predictors) {

  if (is.numeric(mf[[col]])) {

    plot(
      mf[[col]],
      residuals(model),
      xlab = col,
      ylab = "Residuals",
      main = paste("Residuals versus", col),
      pch = 19
    )

    abline(h = 0, col = "red", lty = 2)
  }
}


# ------------------------------------------------------------
# 18. HETEROSCEDASTICITY-ROBUST STANDARD ERRORS
# ------------------------------------------------------------

# HC3 provides heteroscedasticity-robust standard errors.
# The OLS coefficient estimates remain unchanged.

cat("\nREGRESSION WITH HC3 ROBUST STANDARD ERRORS\n")

robust_results <- coeftest(
  model,
  vcov. = vcovHC(model, type = "HC3")
)

print(robust_results)


# ============================================================
# END OF PROGRAM
# ============================================================

</R>
<COMMENT>
Local variables:
  cust-comp-comm: "dobookpage"
End:
</COMMENT>
</NOTE>@}
