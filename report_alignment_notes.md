# Group 28 Alignment & Section 5.6 Draft

## Amulya's Verified Dataset Filter (job_title == "Data Scientist") - filter.R
- Sample size: n = 840
- Counts by company_size: Small = 28, Medium = 713, Large = 99
- Mean annual salary (USD): Small = $58,168, Medium = $148,883, Large = $106,550

## 5.6 Comment on the GitHub log output 
The full GitHub log output is placed in Appendix B. It records collaborative branching, pull requests, and iterative commits across Group 28 for data filtering, visualisations, statistical testing, and report alignment, providing a transparent audit trail of each team member's contributions and code updates throughout the project.

1. Commit Message: Filter dataset by Data Scientist role (n=840) and add .gitignore
   Broader impact: Established repository hygiene by ignoring R/Windows temporary files and created a reproducible Data Scientist sample (n = 840) for all downstream plots and hypothesis tests.


## Krathik's Verified Outputs (`normality-histogram` / `Analysis.R`)
- Overall sample size: n = 840 (Data Scientist role only)
- Overall Mean Annual Salary (USD): $140,870
- Overall Median Annual Salary (USD): $141,525
- Visual alignment checklist:
  - [x] Axes start flush at (0, 0) with USD formatting
  - [x] Histogram bins set to $20,000 width up to $420,000
  - [x] High-resolution anti-aliased normal curve overlay (`#0044CC`) and legend included

## Updated Section 5.6 Entry #2
2. Commit Message: Add summary statistics and normal-curve salary histogram to Analysis.R
   Broader impact: Established overall Data Scientist salary benchmarks (mean $140,870, median $141,525) and a normal-curve distribution plot in R, supporting distribution assessment prior to company-size comparisons.

## Sahil's Verified Outputs (`company-size-boxplot` / `Analysis.R`)
- Group sample sizes & mean annual salaries (USD):
  - Small: n = 28, mean = $58,168
  - Medium: n = 713, mean = $148,883
  - Large: n = 99, mean = $106,550
- Boxplot (`salary_by_company_size.png`) alignment checklist:
  - [x] Ordered categories (`Small`, `Medium`, `Large`) with sample counts on x-axis
  - [x] Formatted USD y-axis starting at $0 up to $450,000
  - [x] Group mean markers (red diamonds) and legend included

## Section 5.6 Commit Entry (Sahil)
- Commit Message: Add company-size salary boxplot with group means and legend to Analysis.R
  Broader impact: Visualized median, interquartile range, and group mean salaries across Small ($58,168), Medium ($148,883), and Large ($106,550) companies, making cross-group salary disparities clear prior to pairwise hypothesis testing.

## Manoj's Verified Outputs (`pairwise-t-tests` / `statistical_analysis.R`)
- Script & dataset: `statistical_analysis.R` sourcing `filter_data.R` (n = 840 Data Scientists across `Small`, `Medium`, and `Large` company sizes)
- Statistical test & formatting configuration:
  - [x] `company_size` ordered cleanly as `Small` (n = 28), `Medium` (n = 713), and `Large` (n = 99)
  - [x] Pairwise comparisons executed via `pairwise.t.test(ds$salary_in_usd, ds$company_size, p.adjust.method = "bonferroni")`
  - [x] Formatted p-value output (`formatC(..., format = "f", digits = 6)` with `< 0.000001` threshold for p < 1e-6) avoids misleading `0` or `0.000000` values
- Pairwise t-test p-values (Bonferroni-adjusted):
  - Small vs Medium: p < 0.000001
  - Small vs Large: p = 0.000251
  - Medium vs Large: p < 0.000001

## Section 5.6 Commit Entry (Manoj)
- Commit Message: Create statistical_analysis.R with Bonferroni-adjusted pairwise t-tests
  Broader impact: Separated hypothesis testing into a dedicated script (`statistical_analysis.R`) and implemented Bonferroni-adjusted pairwise t-tests with clear p-value formatting across company sizes, providing objective evidence to evaluate salary differences in the report and presentation.

## Manoj's Verified Outputs (`pairwise-t-tests` / `statistical_analysis.R`)
- Script & dataset: `statistical_analysis.R` sourcing `filter_data.R` (n = 840 Data Scientists across `Small`, `Medium`, and `Large` company sizes)
- Statistical test & formatting configuration:
  - [x] `company_size` ordered cleanly as `Small` (n = 28), `Medium` (n = 713), and `Large` (n = 99)
  - [x] Pairwise comparisons executed via `pairwise.t.test(ds$salary_in_usd, ds$company_size, p.adjust.method = "bonferroni")`
  - [x] Formatted p-value output (`formatC(..., format = "f", digits = 6)` with `< 0.000001` threshold for p < 1e-6) avoids misleading `0` or `0.000000` values
- Pairwise t-test p-values (Bonferroni-adjusted):
  - Small vs Medium: p < 0.000001
  - Small vs Large: p = 0.000251
  - Medium vs Large: p < 0.000001

## Section 5.6 Commit Entry (Manoj)
- Commit Message: Create statistical_analysis.R with Bonferroni-adjusted pairwise t-tests
  Broader impact: Separated hypothesis testing into a dedicated script (`statistical_analysis.R`) and implemented Bonferroni-adjusted pairwise t-tests with clear p-value formatting across company sizes, providing objective evidence to evaluate salary differences in the report and presentation.

## Manoj's Verified Outputs (`pairwise-t-tests` / `statistical_analysis.R`)
- Script & dataset: `statistical_analysis.R` sourcing `filter_data.R` (n = 840 Data Scientists across `Small`, `Medium`, and `Large` company sizes)
- Statistical test & formatting configuration:
  - [x] `company_size` ordered cleanly as `Small` (n = 28), `Medium` (n = 713), and `Large` (n = 99)
  - [x] Pairwise comparisons executed via `pairwise.t.test(ds$salary_in_usd, ds$company_size, p.adjust.method = "bonferroni")`
  - [x] Formatted p-value output (`formatC(..., format = "f", digits = 6)` with `< 0.000001` threshold for p < 1e-6) avoids misleading `0` or `0.000000` values
- Pairwise t-test p-values (Bonferroni-adjusted):
  - Small vs Medium: p < 0.000001
  - Small vs Large: p = 0.000251
  - Medium vs Large: p < 0.000001

## Section 5.6 Commit Entry (Manoj)
- Commit Message: Create statistical_analysis.R with Bonferroni-adjusted pairwise t-tests
  Broader impact: Separated hypothesis testing into a dedicated script (`statistical_analysis.R`) and implemented Bonferroni-adjusted pairwise t-tests with clear p-value formatting across company sizes, providing objective evidence to evaluate salary differences in the report and presentation.
