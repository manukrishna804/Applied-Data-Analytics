# MULTIPLE LINEAR REGRESSION
# Dataset: advertisement.csv
# Model: Sales ~ TV + Radio + Newspaper
# Includes an 80/20 training-testing split.

# 1. Load and explore the dataset
ad <- read.csv(file.choose())
head(ad)
str(ad)
summary(ad)

# 2. Split the data into training (80%) and testing (20%) sets
set.seed(123)
train_rows <- sample(seq_len(nrow(ad)), size = floor(0.80 * nrow(ad)))
train_data <- ad[train_rows, ]
test_data  <- ad[-train_rows, ]

cat("Training rows:", nrow(train_data), "\n")
cat("Testing rows:", nrow(test_data), "\n")

# 3. Train the multiple linear regression model
model <- lm(Sales ~ TV + Radio + Newspaper, data = train_data)
summary(model)

# 4. Predict Sales for the test data
test_predictions <- predict(model, newdata = test_data)
results <- data.frame(
  Actual = test_data$Sales,
  Predicted = test_predictions,
  Residual = test_data$Sales - test_predictions
)
print(results)

# 5. Evaluate model performance on unseen test data
rmse <- sqrt(mean((test_data$Sales - test_predictions)^2))
mae <- mean(abs(test_data$Sales - test_predictions))
r_squared_test <- 1 - sum((test_data$Sales - test_predictions)^2) /
  sum((test_data$Sales - mean(test_data$Sales))^2)

cat("Test RMSE:", rmse, "\n")
cat("Test MAE:", mae, "\n")
cat("Test R-squared:", r_squared_test, "\n")

# 6. Actual vs Predicted plot
plot(test_data$Sales, test_predictions,
     xlab = "Actual Sales",
     ylab = "Predicted Sales",
     main = "Multiple Linear Regression: Test Set",
     pch = 19)
abline(0, 1, col = "red", lwd = 2)

# 7. Residuals vs Fitted plot (training model)
plot(fitted(model), residuals(model),
     xlab = "Fitted Values",
     ylab = "Residuals",
     main = "Residuals vs Fitted",
     pch = 19)
abline(h = 0, col = "red", lwd = 2)

# 8. Regression diagnostic plots
par(mfrow = c(2, 2))
plot(model)
par(mfrow = c(1, 1))

# 9. Predict Sales for a new observation
new_data <- data.frame(TV = 100, Radio = 30, Newspaper = 20)
predict(model, newdata = new_data)
