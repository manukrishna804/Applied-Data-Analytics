# ============================================================
# EXPERIMENT 3: DATA VISUALIZATION USING GGPLOT2
#
# This script demonstrates five types of graphs using one
# common dataset (mtcars):
# 1. Bar Plot
# 2. Box Plot
# 3. Histogram
# 4. Line Plot
# 5. Scatter Plot
#
# The same data frame, graph_data, is reused in all five plots.
# Run the sections one by one in RStudio to view each graph.
# ============================================================


# ------------------------------------------------------------
# 1. LOAD REQUIRED PACKAGE AND COMMON DATASET
# ------------------------------------------------------------

# Install ggplot2 only if it is not already installed.
if (!requireNamespace("ggplot2", quietly = TRUE)) {
  install.packages("ggplot2")
}

library(ggplot2)

# Load the built-in mtcars dataset.
data("mtcars")

# Create one common data structure for all graphs.
# All five visualizations use this same data frame.
graph_data <- mtcars

# Inspect the dataset.
cat("First six observations:\n")
print(head(graph_data))

cat("\nStructure of the dataset:\n")
str(graph_data)

cat("\nSummary of the dataset:\n")
print(summary(graph_data))


# ------------------------------------------------------------
# 2. BAR PLOT
# Displays the number of cars in each cylinder category.
# ------------------------------------------------------------

bar_plot <- ggplot(
  graph_data,
  aes(x = factor(cyl))
) +
  geom_bar(fill = "orange") +
  labs(
    title = "Bar Plot",
    x = "Number of Cylinders",
    y = "Frequency"
  ) +
  theme_minimal()

print(bar_plot)


# ------------------------------------------------------------
# 3. BOX PLOT
# Shows the distribution of mileage for each cylinder category.
# ------------------------------------------------------------

box_plot <- ggplot(
  graph_data,
  aes(x = factor(cyl), y = mpg)
) +
  geom_boxplot(fill = "lightgreen") +
  labs(
    title = "Box Plot",
    x = "Number of Cylinders",
    y = "Miles per Gallon (mpg)"
  ) +
  theme_minimal()

print(box_plot)


# ------------------------------------------------------------
# 4. HISTOGRAM
# Shows the frequency distribution of miles per gallon.
# ------------------------------------------------------------

histogram_plot <- ggplot(
  graph_data,
  aes(x = mpg)
) +
  geom_histogram(
    binwidth = 5,
    fill = "skyblue",
    color = "black"
  ) +
  labs(
    title = "Histogram",
    x = "Miles per Gallon (mpg)",
    y = "Frequency"
  ) +
  theme_minimal()

print(histogram_plot)


# ------------------------------------------------------------
# 5. LINE PLOT
# Shows the relationship between car weight and mileage.
# Points are connected with a line.
# ------------------------------------------------------------

line_plot <- ggplot(
  graph_data,
  aes(x = wt, y = mpg)
) +
  geom_point(color = "green", size = 5) +
  geom_line(color = "red") +
  labs(
    title = "Line Plot",
    x = "Weight (1000 lbs)",
    y = "Miles per Gallon (mpg)"
  ) +
  theme_minimal()

print(line_plot)


# ------------------------------------------------------------
# 6. SCATTER PLOT
# Displays the relationship between car weight and mileage.
# ------------------------------------------------------------

scatter_plot <- ggplot(
  graph_data,
  aes(x = wt, y = mpg)
) +
  geom_point(color = "red", size = 3) +
  labs(
    title = "Scatter Plot",
    x = "Weight (1000 lbs)",
    y = "Miles per Gallon (mpg)"
  ) +
  theme_minimal()

print(scatter_plot)


# ------------------------------------------------------------
# END OF EXPERIMENT 3
# ------------------------------------------------------------

cat("\nExperiment 3 - Data Visualization completed.\n")
