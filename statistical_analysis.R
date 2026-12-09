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

p_mat <- pairwise_res$p.value

format_p <- function(p) {
  if (is.na(p)) return("NA")
  if (p < 1e-6) return("< 0.000001")
  formatC(p, format = "f", digits = 6)
}

cat("\n--- Pairwise t-Test P-Values (Bonferroni Adjusted) ---\n")
cat("Small vs Medium: p =", format_p(p_mat["Medium", "Small"]), "\n")
cat("Small vs Large : p =", format_p(p_mat["Large", "Small"]), "\n")
cat("Medium vs Large: p =", format_p(p_mat["Large", "Medium"]), "\n")

# --- Group Summary Statistics by Company Size (Amulya) ---
group_summary <- data.frame(
  Count = as.numeric(table(ds$company_size)),
  Mean_USD = round(tapply(ds$salary_in_usd, ds$company_size, mean), 0),
  SD_USD = round(tapply(ds$salary_in_usd, ds$company_size, sd), 0),
  Median_USD = round(tapply(ds$salary_in_usd, ds$company_size, median), 0)
)
rownames(group_summary) <- names(table(ds$company_size))

cat("\n--- Group Summary Statistics by Company Size (USD) ---\n")
print(group_summary)
