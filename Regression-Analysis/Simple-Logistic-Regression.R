# SIMPLE LOGISTIC REGRESSION
# Dataset: default_practice.csv
# Model: Default ~ Balance
# Includes an 80/20 stratified training-testing split.

# 1. Load and explore the dataset
default <- read.csv(file.choose())
head(default)
str(default)
table(default$Default)

# 2. Convert response variable to a factor
default$Default <- factor(default$Default, levels = c("No", "Yes"))

# 3. Create a stratified 80/20 train-test split
# Stratification helps retain both outcome classes in each set.
set.seed(123)
class_rows <- split(seq_len(nrow(default)), default$Default)
train_rows <- unlist(lapply(class_rows, function(rows) {
  sample(rows, size = max(1, floor(0.80 * length(rows))))
}))
train_data <- default[sort(train_rows), ]
test_data <- default[-train_rows, ]

cat("Training rows:", nrow(train_data), "\n")
cat("Testing rows:", nrow(test_data), "\n")
cat("Training class counts:\n")
print(table(train_data$Default))
cat("Testing class counts:\n")
print(table(test_data$Default))

# 4. Visualize the training data
plot(jitter(as.numeric(train_data$Default)), train_data$Balance,
     xlab = "Default (1 = No, 2 = Yes)",
     ylab = "Balance",
     main = "Default Status vs Balance (Training Data)",
     pch = 19, col = "steelblue")

# 5. Train the simple logistic regression model
model <- glm(Default ~ Balance, family = binomial(link = "logit"),
             data = train_data)
summary(model)

# 6. Plot the fitted probability curve
balance_values <- seq(min(train_data$Balance), max(train_data$Balance),
                      length.out = 200)
probability_values <- predict(
  model, newdata = data.frame(Balance = balance_values),
  type = "response"
)
plot(train_data$Balance, as.numeric(train_data$Default == "Yes"),
     xlab = "Balance",
     ylab = "Observed Default (0 = No, 1 = Yes)",
     main = "Simple Logistic Regression",
     pch = 19, col = "gray50")
lines(balance_values, probability_values, col = "red", lwd = 2)

# 7. Predict probabilities and classes for the test data
test_probabilities <- predict(model, newdata = test_data, type = "response")
test_predictions <- factor(
  ifelse(test_probabilities >= 0.5, "Yes", "No"),
  levels = c("No", "Yes")
)
results <- data.frame(
  Actual = test_data$Default,
  Probability = test_probabilities,
  Predicted = test_predictions
)
print(results)

# 8. Confusion matrix and test metrics
cm <- table(Actual = test_data$Default, Predicted = test_predictions)
print(cm)

TN <- cm["No", "No"]
FP <- cm["No", "Yes"]
FN <- cm["Yes", "No"]
TP <- cm["Yes", "Yes"]

accuracy <- (TP + TN) / sum(cm)
sensitivity <- if ((TP + FN) > 0) TP / (TP + FN) else NA
specificity <- if ((TN + FP) > 0) TN / (TN + FP) else NA

cat("Test Accuracy:", accuracy, "\n")
cat("Test Sensitivity:", sensitivity, "\n")
cat("Test Specificity:", specificity, "\n")

# 9. Odds ratios
exp(coef(model))

# 10. Predict the probability for a new observation
new_data <- data.frame(Balance = 1000)
new_probability <- predict(model, newdata = new_data, type = "response")
cat("Predicted probability of default:", new_probability, "\n")
cat("Predicted class:",
    ifelse(new_probability >= 0.5, "Yes", "No"), "\n")
