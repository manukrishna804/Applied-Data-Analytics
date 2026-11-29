# MULTIPLE LOGISTIC REGRESSION
# Dataset: default_practice.csv
# Model: Default ~ Student + Balance
# Includes an 80/20 stratified training-testing split.

# 1. Load and explore the dataset
default <- read.csv(file.choose())
head(default)
str(default)
summary(default)
table(default$Default)
table(default$Student)

# 2. Convert categorical variables to factors
default$Default <- factor(default$Default, levels = c("No", "Yes"))
default$Student <- factor(default$Student, levels = c("No", "Yes"))

# 3. Create a stratified 80/20 train-test split based on Default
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

# 4. Visualize Balance and Default status by Student category
plot(train_data$Balance,
     as.numeric(train_data$Default == "Yes"),
     xlab = "Balance",
     ylab = "Observed Default (0 = No, 1 = Yes)",
     main = "Default Status by Balance and Student Status",
     pch = ifelse(train_data$Student == "Yes", 17, 19),
     col = ifelse(train_data$Student == "Yes", "blue", "darkgreen"))
legend("topleft", legend = c("Student: No", "Student: Yes"),
       pch = c(19, 17), col = c("darkgreen", "blue"))

# 5. Train the multiple logistic regression model
model <- glm(Default ~ Student + Balance,
             family = binomial(link = "logit"),
             data = train_data)
summary(model)

# 6. Plot predicted probability curves for Student = No and Yes
balance_values <- seq(min(train_data$Balance), max(train_data$Balance),
                      length.out = 200)
prob_no <- predict(
  model,
  newdata = data.frame(
    Student = factor("No", levels = c("No", "Yes")),
    Balance = balance_values
  ),
  type = "response"
)
prob_yes <- predict(
  model,
  newdata = data.frame(
    Student = factor("Yes", levels = c("No", "Yes")),
    Balance = balance_values
  ),
  type = "response"
)
plot(balance_values, prob_no, type = "l", lwd = 2, col = "darkgreen",
     ylim = c(0, 1),
     xlab = "Balance",
     ylab = "Predicted Probability of Default",
     main = "Multiple Logistic Regression")
lines(balance_values, prob_yes, lwd = 2, col = "blue")
legend("topleft", legend = c("Student: No", "Student: Yes"),
       col = c("darkgreen", "blue"), lwd = 2)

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

# 9. Odds ratios and likelihood-ratio test
exp(coef(model))
anova(model, test = "Chisq")

# 10. Predict for a new observation
new_data <- data.frame(
  Student = factor("Yes", levels = c("No", "Yes")),
  Balance = 1000
)
new_probability <- predict(model, newdata = new_data, type = "response")
cat("Predicted probability of default:", new_probability, "\n")
cat("Predicted class:",
    ifelse(new_probability >= 0.5, "Yes", "No"), "\n")
