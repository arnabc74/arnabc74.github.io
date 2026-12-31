# Assume df is your data frame, with one row per person and columns:
#   Education: one of three educational levels
#   Income:    one of four income groups

# Optional: specify the order in which categories should appear.
education_levels <- c("School", "Undergraduate", "Postgraduate")
income_groups <- c("Low", "Lower-middle", "Upper-middle", "High")

# Convert the columns to factors with the desired order.
df$Education <- factor(df$Education, levels = education_levels)
df$Income <- factor(df$Income, levels = income_groups)

# 1. Construct the contingency table of observed frequencies.
contingency_table <- table(df$Education, df$Income)

cat("Observed contingency table:\n")
print(contingency_table)

# 2. Perform the chi-square test of independence.
test_result <- chisq.test(contingency_table, correct = FALSE)

cat("\nExpected frequencies under independence:\n")
print(test_result$expected)

cat("\nChi-square test of independence:\n")
cat("Chi-square statistic =", unname(test_result$statistic), "\n")
cat("Degrees of freedom   =", unname(test_result$parameter), "\n")
cat("p-value              =", test_result$p.value, "\n")

# 3. A conventional interpretation at the 5% significance level.
if (test_result$p.value < 0.05) {
  cat("Conclusion: reject independence at the 5% significance level.\n")
  cat("There is evidence of an association between education and income.\n")
} else {
  cat("Conclusion: do not reject independence at the 5% significance level.\n")
  cat("The sample does not provide sufficient evidence of an association.\n")
}

# Note:
# Check the expected frequencies printed above. If several are very small,
# the chi-square approximation may be unreliable. In that case, consider
# combining substantively similar categories or using an exact/Monte Carlo
# procedure appropriate for an RxC table.
