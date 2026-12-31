
@{<NOTE>
  <TITLE>Working with contingency tables</TITLE>
  <HEAD1>Working with contingency tables</HEAD1>
  <PY>
    import pandas as pd
    from scipy.stats import chi2_contingency

    # Assume df is your data frame, with one row per person and columns:
    #   Education: one of three educational levels
    #   Income:    one of four income groups

    # Optional: specify the order in which categories should appear.
    education_levels = ["School", "Undergraduate", "Postgraduate"]
    income_groups = ["Low", "Lower-middle", "Upper-middle", "High"]

    # Convert the columns to categorical variables so the table has a
    # consistent row/column order, even if a category has zero observations.
    df["Education"] = pd.Categorical(
    df["Education"], categories=education_levels, ordered=True
    )
    df["Income"] = pd.Categorical(
    df["Income"], categories=income_groups, ordered=True
    )

    # 1. Construct the contingency table of observed frequencies.
    contingency_table = pd.crosstab(
    df["Education"], df["Income"], dropna=False
    )

    print("Observed contingency table:")
    print(contingency_table)

    # 2. Perform the chi-square test of independence.
    # correction=False is immaterial for a 3 x 4 table, but makes the
    # choice explicit (Yates' continuity correction is for 2 x 2 tables).
    chi2, p_value, degrees_of_freedom, expected = chi2_contingency(
    contingency_table, correction=False
    )

    print("\nExpected frequencies under independence:")
    print(pd.DataFrame(
    expected,
    index=contingency_table.index,
    columns=contingency_table.columns
    ))

    print("\nChi-square test of independence:")
    print(f"Chi-square statistic = {chi2:.4f}")
    print(f"Degrees of freedom   = {degrees_of_freedom}")
    print(f"p-value              = {p_value:.6g}")

    # 3. A conventional interpretation at the 5% significance level.
    if p_value < 0.05:
                 print("Conclusion: reject independence at the 5% significance level.")
                 print("There is evidence of an association between education and income.")
                 else:
                 print("Conclusion: do not reject independence at the 5% significance level.")
                 print("The sample does not provide sufficient evidence of an association.")

                 # Note:
                 # Check the expected frequencies printed above. If several are very small,
                 # the chi-square approximation may be unreliable. In that case, consider
                 # combining substantively similar categories or using an exact/Monte Carlo
                 # procedure appropriate for an RxC table.

                 </PY>

  <R>
    # Assume df is your data frame, with one row per person and columns:
    #   Education: one of three educational levels
    #   Income:    one of four income groups

    # Optional: specify the order in which categories should appear.
    education_levels = c("School", "Undergraduate", "Postgraduate")
    income_groups = c("Low", "Lower-middle", "Upper-middle", "High")

    # Convert the columns to factors with the desired order.
    df$Education = factor(df$Education, levels = education_levels)
    df$Income = factor(df$Income, levels = income_groups)

    # 1. Construct the contingency table of observed frequencies.
    contingency_table = table(df$Education, df$Income)

    cat("Observed contingency table:\n")
    print(contingency_table)

    # 2. Perform the chi-square test of independence.
    test_result = chisq.test(contingency_table, correct = FALSE)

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

                              </R>
  <COMMENT>
    Local variables:
    cust-comp-comm: "dobookpage"
    End:
  </COMMENT>
</NOTE>@}
