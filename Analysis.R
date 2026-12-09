# Load filtered Data Scientist dataset (n = 840)
source("filter_data.R")

# Summary statistics for annual salary (USD)
salary_mean <- mean(ds$salary_in_usd)
salary_median <- median(ds$salary_in_usd)
salary_sd <- sd(ds$salary_in_usd)

cat("Overall Mean Salary (USD):", round(salary_mean, 0), "\n")
cat("Overall Median Salary (USD):", round(salary_median, 0), "\n")
cat("Overall SD Salary (USD):", round(salary_sd, 0), "\n")

# Distribution check: High-resolution anti-aliased histogram starting at (0, 0)
png("salary_histogram.png", width = 1800, height = 1100, res = 150, type = "cairo")
par(mar = c(5, 5, 4, 2) + 0.1)

hist_info <- hist(
  ds$salary_in_usd,
  breaks = seq(0, 420000, by = 20000),
  col = "#A8DFB5",
  border = "black",
  main = "Distribution of Data Scientist Annual Salaries (n = 840)",
  xlab = "Annual Salary (USD $)",
  ylab = "Frequency (Number of Data Scientists)",
  xlim = c(0, 420000),
  ylim = c(0, 150),
  xaxs = "i",
  yaxs = "i",
  axes = FALSE
)

# Draw x-axis and y-axis starting flush at 0
x_ticks <- seq(0, 420000, by = 60000)
axis(1, at = x_ticks, labels = format(x_ticks, big.mark = ",", scientific = FALSE))
axis(2, at = seq(0, 150, by = 30), las = 1)
box()

# Smooth normal distribution curve overlay
x_vals <- seq(0, 420000, length.out = 2000)
y_vals <- dnorm(x_vals, mean = salary_mean, sd = salary_sd)
bin_width <- diff(hist_info$breaks)[1]
lines(x_vals, y_vals * length(ds$salary_in_usd) * bin_width, col = "#0044CC", lwd = 2.5)

legend("topright", legend = "Normal Curve Overlay", col = "#0044CC", lwd = 2.5, bty = "n")
dev.off()
# --- Company-Size Comparison: Boxplot (Sahil) ---
ds$company_size <- factor(ds$company_size, levels = c("S", "M", "L"), labels = c("Small", "Medium", "Large"))

png("salary_by_company_size.png", width = 1800, height = 1100, res = 150, type = "cairo")
par(mar = c(5, 6, 4, 2) + 0.1)

group_cols <- c("#9ECAE1", "#A8DFB5", "#FDD0A2")
boxplot(
  salary_in_usd ~ company_size,
  data = ds,
  col = group_cols,
  border = "black",
  main = "Data Scientist Annual Salaries by Company Size (n = 840)",
  xlab = "Company Size Category",
  ylab = "",
  axes = FALSE
)

# Formatted axes and horizontal y-axis labels
axis(1, at = 1:3, labels = c("Small (n = 28)", "Medium (n = 713)", "Large (n = 99)"))
y_ticks <- seq(0, 450000, by = 50000)
axis(2, at = y_ticks, labels = format(y_ticks, big.mark = ",", scientific = FALSE), las = 1)
mtext("Annual Salary (USD $)", side = 2, line = 4.5)
box()

# Mark group means ($58,168, $148,883, $106,550) on the boxplot
group_means <- tapply(ds$salary_in_usd, ds$company_size, mean)
points(1:3, group_means, pch = 18, col = "red", cex = 1.5)

legend(
  "topleft",
  legend = c("Small", "Medium", "Large", "Group Mean (USD)"),
  fill = c(group_cols, NA),
  border = c("black", "black", "black", NA),
  pch = c(NA, NA, NA, 18),
  col = c(NA, NA, NA, "red"),
  pt.cex = 1.5,
  bty = "n"
)
dev.off()
