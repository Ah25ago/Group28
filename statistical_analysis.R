# Statistical Hypothesis Testing for Data Scientist Salaries (n = 840)
source("filter_data.R")

# Ensure company_size is cleanly ordered as Small, Medium, Large
raw_size <- trimws(as.character(ds$company_size))
if (all(raw_size %in% c("Small", "Medium", "Large"))) {
  ds$company_size <- factor(raw_size, levels = c("Small", "Medium", "Large"))
} else {
  ds$company_size <- factor(
    raw_size,
    levels = c("S", "M", "L"),
    labels = c("Small", "Medium", "Large")
  )
}

# --- Post-Hoc Pairwise t-Tests (Manoj) ---
pairwise_res <- pairwise.t.test(
  ds$salary_in_usd,
  ds$company_size,
  p.adjust.method = "bonferroni"
)

cat("\n--- Pairwise t-Test P-Values (Bonferroni Adjusted) ---\n")
print(round(pairwise_res$p.value, 6))
