# Close any open graphics devices before starting
while (!is.null(dev.list())) dev.off()

# Load filtered Data Scientist dataset (n = 840)
source("filter_data.R")

# Ensure company_size has clean display order
ds$company_size <- factor(ds$company_size, levels = c("Small", "Medium", "Large"))

# Overall summary statistics for annual salary (USD)
salary_mean   <- mean(ds$salary_in_usd)
salary_median <- median(ds$salary_in_usd)
salary_sd     <- sd(ds$salary_in_usd)

cat("Overall Mean Salary (USD):", round(salary_mean, 0), "\n")
cat("Overall Median Salary (USD):", round(salary_median, 0), "\n")
cat("Overall SD Salary (USD):", round(salary_sd, 0), "\n")

# -------------------------------------------------------------------------
# 1. Supplementary Plot: Overall Salary Histogram + Normal Curve Overlay
# -------------------------------------------------------------------------
png("salary_histogram.png", width = 1800, height = 1100, res = 150, type = "cairo")
par(mar = c(5, 5, 4, 2) + 0.1)

breaks_vec <- seq(0, 420000, by = 20000)
bin_width  <- 20000

hist_info <- hist(
  ds$salary_in_usd,
  breaks = breaks_vec,
  col = "#A8DFB5",
  border = "black",
  main = "Distribution of Data Scientist Annual Salaries (n = 840)",
  xlab = "Annual Salary (USD $)",
  ylab = "Frequency (Number of Data Scientists)",
  xlim = c(0, 420000),
  ylim = c(0, 160),
  xaxs = "i",
  yaxs = "i",
  axes = FALSE
)

axis(1, at = seq(0, 420000, by = 60000), labels = paste0("$", formatC(seq(0, 420000, by = 60000), format = "d", big.mark = ",")))
axis(2, at = seq(0, 160, by = 40), las = 1)
box()

# Overlay scaled normal density curve aligned to frequency counts
x_grid <- seq(0, 420000, length.out = 500)
y_norm <- dnorm(x_grid, mean = salary_mean, sd = salary_sd) * length(ds$salary_in_usd) * bin_width
lines(x_grid, y_norm, col = "#0044CC", lwd = 2.5)

legend(
  "topright",
  legend = c("Salary Frequency", "Normal Curve Overlay"),
  fill = c("#A8DFB5", NA),
  border = c("black", NA),
  lty = c(NA, 1),
  lwd = c(NA, 2.5),
  col = c("black", "#0044CC"),
  bty = "n"
)

dev.off()

# -------------------------------------------------------------------------
# appendix-b-git-log
# 2. Main Plot: Annual Salary (USD) by Company Size (Sahil)
# -------------------------------------------------------------------------
png("salary_by_company_size.png", width = 1800, height = 1100, res = 150, type = "cairo")
par(mar = c(5.5, 6.5, 4, 2) + 0.1)

group_counts <- table(ds$company_size)
group_labels <- paste0(names(group_counts), "\n(n = ", as.numeric(group_counts), ")")
group_means  <- tapply(ds$salary_in_usd, ds$company_size, mean)
#appendix-b-git-log
box_colors   <- c("#F4B183", "#A9D18E", "#9DC3E6")  # Distinct colours for Small, Medium, Large
=======
box_colors   <- c("#F4B183", "#A9D18E", "#9DC3E6")


boxplot(
  salary_in_usd ~ company_size,
  data = ds,
  col = box_colors,
  border = "#1F4E78",
  main = "Data Scientist Annual Salary by Company Size (n = 840)",
  xlab = "",
  ylab = "",
  ylim = c(0, 450000),
  yaxs = "i",
  axes = FALSE
)

axis(1, at = 1:3, labels = group_labels, padj = 0.5, cex.axis = 1.05)
axis(
  2,
  at = seq(0, 450000, by = 75000),
  labels = paste0("$", formatC(seq(0, 450000, by = 75000), format = "d", big.mark = ",")),
  las = 1,
  cex.axis = 1.05
)
title(xlab = "Company Size", line = 4.0, cex.lab = 1.1)
title(ylab = "Annual Salary (USD $)", line = 5.0, cex.lab = 1.1)
box()

# Plot group means as red diamonds
points(1:3, as.numeric(group_means), pch = 18, col = "red", cex = 1.7)

legend(
  "topright",
  legend = c("Small (n = 28)", "Medium (n = 713)", "Large (n = 99)", "Group Mean"),
  fill = c(box_colors, NA),
  border = c("#1F4E78", "#1F4E78", "#1F4E78", NA),
  pch = c(NA, NA, NA, 18),
  col = c(NA, NA, NA, "red"),
  pt.cex = c(NA, NA, NA, 1.7),
  bty = "n",
  cex = 1.0
)

#appendix-b-git-log
dev.off()
=======
dev.off()
