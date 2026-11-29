# ============================================================
# Experiment 8: Decision Tree Classification and Pruning
# Dataset: Carseats (ISLR package)
# ============================================================
# Workflow:
# 1. Load and inspect the Carseats dataset
# 2. Create a binary HighSales target
# 3. Split data into training and testing sets (70:30)
# 4. Train and visualize the original decision tree
# 5. Evaluate the original tree
# 6. Select the best complexity parameter using cross-validation
# 7. Prune and visualize the decision tree
# 8. Evaluate the pruned tree and compare accuracy
# ============================================================


# -------------------------------
# 1. Install and load packages
# -------------------------------

required_packages <- c("ISLR", "rpart", "rpart.plot")

for (pkg in required_packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg)
  }
}

library(ISLR)
library(rpart)
library(rpart.plot)


# -------------------------------
# 2. Load and inspect dataset
# -------------------------------

data("Carseats")

cat("=== DATASET INFORMATION ===\n")
print(head(Carseats))
str(Carseats)
cat("Dataset dimensions:", dim(Carseats), "\n\n")


# -------------------------------
# 3. Create classification target
# -------------------------------
# HighSales = Yes when Sales > 8, otherwise No.

Carseats$HighSales <- factor(
  ifelse(Carseats$Sales > 8, "Yes", "No"),
  levels = c("No", "Yes")
)

cat("=== HIGH SALES CLASS DISTRIBUTION ===\n")
print(table(Carseats$HighSales))
cat("\n")


# -------------------------------
# 4. Split into training and testing data
# -------------------------------

set.seed(123)

sample_index <- sample(
  seq_len(nrow(Carseats)),
  size = floor(0.7 * nrow(Carseats))
)

train_data <- Carseats[sample_index, ]
test_data <- Carseats[-sample_index, ]

cat("Training observations:", nrow(train_data), "\n")
cat("Testing observations:", nrow(test_data), "\n\n")


# -------------------------------
# 5. Train the original decision tree
# -------------------------------

tree_model <- rpart(
  HighSales ~ . - Sales,
  data = train_data,
  method = "class"
)

cat("=== ORIGINAL DECISION TREE ===\n")
print(tree_model)
printcp(tree_model)
cat("\n")


# -------------------------------
# 6. Visualize original decision tree
# -------------------------------

if (!dir.exists("output")) {
  dir.create("output", recursive = TRUE)
}

png(
  filename = "output/decision-tree-before-pruning.png",
  width = 1200,
  height = 900,
  res = 120
)

rpart.plot(
  tree_model,
  type = 2,
  extra = 104,
  fallen.leaves = TRUE,
  main = "Decision Tree Before Pruning"
)

dev.off()


# -------------------------------
# 7. Evaluate original decision tree
# -------------------------------

predictions <- predict(
  tree_model,
  newdata = test_data,
  type = "class"
)

original_confusion_matrix <- table(
  Actual = test_data$HighSales,
  Predicted = predictions
)

original_accuracy <- mean(
  predictions == test_data$HighSales
)

cat("=== ORIGINAL TREE EVALUATION ===\n")
cat("Confusion Matrix:\n")
print(original_confusion_matrix)
cat(
  "Original tree accuracy:",
  round(original_accuracy * 100, 2),
  "%\n\n"
)


# -------------------------------
# 8. Select the optimal CP value
# -------------------------------
# Choose the CP value corresponding to the minimum
# cross-validation error (xerror) in the complexity table.

cp_table <- tree_model$cptable

cat("=== COMPLEXITY PARAMETER TABLE ===\n")
print(cp_table)

best_cp <- cp_table[
  which.min(cp_table[, "xerror"]),
  "CP"
]

cat("\nSelected CP value:", best_cp, "\n\n")


# -------------------------------
# 9. Prune the decision tree
# -------------------------------

pruned_tree <- prune(
  tree_model,
  cp = best_cp
)

cat("=== PRUNED DECISION TREE ===\n")
print(pruned_tree)


# -------------------------------
# 10. Visualize pruned decision tree
# -------------------------------

png(
  filename = "output/decision-tree-after-pruning.png",
  width = 1200,
  height = 900,
  res = 120
)

rpart.plot(
  pruned_tree,
  type = 2,
  extra = 104,
  fallen.leaves = TRUE,
  main = "Decision Tree After Pruning"
)

dev.off()


# -------------------------------
# 11. Evaluate pruned decision tree
# -------------------------------

pruned_predictions <- predict(
  pruned_tree,
  newdata = test_data,
  type = "class"
)

pruned_confusion_matrix <- table(
  Actual = test_data$HighSales,
  Predicted = pruned_predictions
)

pruned_accuracy <- mean(
  pruned_predictions == test_data$HighSales
)

cat("=== PRUNED TREE EVALUATION ===\n")
cat("Confusion Matrix:\n")
print(pruned_confusion_matrix)
cat(
  "Pruned tree accuracy:",
  round(pruned_accuracy * 100, 2),
  "%\n\n"
)


# -------------------------------
# 12. Compare model performance
# -------------------------------

accuracy_comparison <- data.frame(
  Model = c("Before Pruning", "After Pruning"),
  Accuracy_Percentage = c(
    round(original_accuracy * 100, 2),
    round(pruned_accuracy * 100, 2)
  )
)

cat("=== ACCURACY COMPARISON ===\n")
print(accuracy_comparison)

cat("\n=== ANALYSIS COMPLETED ===\n")
cat("Decision tree plots saved in the output/ folder.\n")
