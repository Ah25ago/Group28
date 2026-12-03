# Load filtered Data Scientist dataset (n = 840)
source("filter_data.R")

# Summary statistics for annual salary (USD)
salary_mean <- mean(ds$salary_in_usd)
salary_median <- median(ds$salary_in_usd)
salary_sd <- sd(ds$salary_in_usd)

cat("Overall Mean Salary (USD):", round(salary_mean, 0), "\n")
cat("Overall Median Salary (USD):", round(salary_median, 0), "\n")
cat("Overall SD Salary (USD):", round(salary_sd, 0), "\n")

# Distribution check: Histogram starting cleanly at (0, 0) with normal curve overlay
png("salary_histogram.png", width = 900, height = 550)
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

# Overlay scaled normal distribution curve from 0
x_vals <- seq(0, 420000, length.out = 300)
y_vals <- dnorm(x_vals, mean = salary_mean, sd = salary_sd)
bin_width <- diff(hist_info$breaks)[1]
lines(x_vals, y_vals * length(ds$salary_in_usd) * bin_width, col = "blue", lwd = 2)

legend("topright", legend = "Normal Curve Overlay", col = "blue", lwd = 2, bty = "n")
dev.off()