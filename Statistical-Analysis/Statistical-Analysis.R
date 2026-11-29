# ============================================================
# Experiment 7: Statistical Analysis of Resting Heart Rates
# ============================================================
# This script combines:
# 1. Descriptive statistics
# 2. Histogram and boxplot visualizations
# 3. IQR-based outlier detection
# 4. Interpretation of the results
#
# Dataset: Resting heart rates (beats per minute) for 20 people
# ============================================================


# -------------------------------
# 1. Create the dataset
# -------------------------------

heart_rates <- c(
  72, 75, 78, 72, 80, 85, 90, 76, 74, 79,
  88, 92, 72, 85, 87, 84, 77, 81, 83, 86
)

cat("=== RESTING HEART RATE DATA ===\n")
print(heart_rates)
cat("\nNumber of observations:", length(heart_rates), "\n\n")


# -------------------------------
# 2. Descriptive statistics
# -------------------------------

# Function to calculate the mode
get_mode <- function(x) {
  values <- unique(x)
  values[which.max(tabulate(match(x, values)))]
}

mean_rate <- mean(heart_rates)
median_rate <- median(heart_rates)
mode_rate <- get_mode(heart_rates)
rate_range <- range(heart_rates)
range_width <- diff(rate_range)
variance_rate <- var(heart_rates)
sd_rate <- sd(heart_rates)

cat("=== DESCRIPTIVE STATISTICS ===\n")
cat("Mean:", mean_rate, "bpm\n")
cat("Median:", median_rate, "bpm\n")
cat("Mode:", mode_rate, "bpm\n")
cat("Minimum:", rate_range[1], "bpm\n")
cat("Maximum:", rate_range[2], "bpm\n")
cat("Range:", range_width, "bpm\n")
cat("Variance:", variance_rate, "bpm^2\n")
cat("Standard Deviation:", sd_rate, "bpm\n\n")


# -------------------------------
# 3. Data visualization
# -------------------------------

# Create output folder if it does not exist
if (!dir.exists("output")) {
  dir.create("output", recursive = TRUE)
}

# Histogram
png(
  filename = "output/heart-rate-histogram.png",
  width = 1000,
  height = 700,
  res = 120
)

hist(
  heart_rates,
  main = "Histogram of Resting Heart Rates",
  xlab = "Heart Rate (bpm)",
  ylab = "Frequency",
  col = "lightblue",
  border = "white"
)

dev.off()

# Boxplot
png(
  filename = "output/heart-rate-boxplot.png",
  width = 800,
  height = 700,
  res = 120
)

boxplot(
  heart_rates,
  main = "Boxplot of Resting Heart Rates",
  ylab = "Heart Rate (bpm)",
  col = "lightgreen"
)

dev.off()

# Also display plots in the R plotting window
hist(
  heart_rates,
  main = "Histogram of Resting Heart Rates",
  xlab = "Heart Rate (bpm)",
  ylab = "Frequency",
  col = "lightblue",
  border = "white"
)

boxplot(
  heart_rates,
  main = "Boxplot of Resting Heart Rates",
  ylab = "Heart Rate (bpm)",
  col = "lightgreen"
)


# -------------------------------
# 4. Outlier detection using IQR
# -------------------------------

q1 <- as.numeric(quantile(heart_rates, 0.25))
q3 <- as.numeric(quantile(heart_rates, 0.75))

iqr_val <- IQR(heart_rates)

lower_bound <- q1 - 1.5 * iqr_val
upper_bound <- q3 + 1.5 * iqr_val

outliers <- heart_rates[
  heart_rates < lower_bound | heart_rates > upper_bound
]

cat("=== OUTLIER ANALYSIS ===\n")
cat("First Quartile (Q1):", q1, "\n")
cat("Third Quartile (Q3):", q3, "\n")
cat("Interquartile Range (IQR):", iqr_val, "\n")
cat("Lower Bound:", lower_bound, "\n")
cat("Upper Bound:", upper_bound, "\n")

if (length(outliers) == 0) {
  cat("Outliers identified: None\n\n")
} else {
  cat("Outliers identified:", outliers, "\n\n")
}


# -------------------------------
# 5. Interpretation of results
# -------------------------------

cat("=== INTERPRETATION ===\n")

cat("1. Central Tendency:\n")
cat(
  "   - The mean is", round(mean_rate, 2),
  "bpm and the median is", round(median_rate, 2), "bpm.\n"
)
cat(
  "   - The mode is", mode_rate,
  "bpm, showing the most frequent value in the sample.\n\n"
)

cat("2. Variability:\n")
cat(
  "   - The data spans a range of", range_width,
  "bpm (", rate_range[1], "to", rate_range[2], "bpm).\n"
)
cat(
  "   - The standard deviation is", round(sd_rate, 2),
  "bpm and the variance is", round(variance_rate, 2), "bpm^2.\n"
)
cat("   - The IQR-based outlier bounds are ",
    round(lower_bound, 2), " to ", round(upper_bound, 2), " bpm.\n",
    sep = "")

if (length(outliers) == 0) {
  cat("   - No potential outliers were detected using the 1.5 x IQR rule.\n")
} else {
  cat("   - Potential outlier value(s):", outliers, "\n")
}

cat("\n=== ANALYSIS COMPLETED ===\n")
cat("Plots saved in the output/ folder.\n")
