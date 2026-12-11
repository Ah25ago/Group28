raw_data <- read.csv("Data Science Salary 2021 to 2023.csv", stringsAsFactors = FALSE)

# Filter only by job_title
ds <- subset(raw_data, job_title == "Data Scientist")

# Order company_size factor levels: Small, Medium, Large
ds$company_size <- factor(
  ds$company_size,
  levels = c("S", "M", "L"),
  labels = c("Small", "Medium", "Large")
)
cat("Filtered sample size:", nrow(ds), "\n")

cat("\nNumber of records by company size:\n")
print(table(ds$company_size))

cat("\nMean annual salary (USD) by company size:\n")
print(round(tapply(ds$salary_in_usd, ds$company_size, mean)))

cat("\nMedian annual salary (USD) by company size:\n")
print(tapply(ds$salary_in_usd, ds$company_size, median))

