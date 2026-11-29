# SIMPLE LINEAR REGRESSION
# Dataset: advertisement.csv
# Model: Sales ~ TV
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

# 3. Visualize the relationship using the training data
plot(train_data$TV, train_data$Sales,
     xlab = "TV Advertising",
     ylab = "Sales",
     main = "TV Advertising vs Sales (Training Data)",
     pch = 19)
abline(lm(Sales ~ TV, data = train_data), col = "red", lwd = 2)

# 4. Train the simple linear regression model
model <- lm(Sales ~ TV, data = train_data)
summary(model)

# 5. Predict Sales for the test data
test_predictions <- predict(model, newdata = test_data)
results <- data.frame(
  Actual = test_data$Sales,
  Predicted = test_predictions
)
print(results)

# 6. Evaluate model performance on unseen test data
rmse <- sqrt(mean((test_data$Sales - test_predictions)^2))
mae <- mean(abs(test_data$Sales - test_predictions))
r_squared_test <- 1 - sum((test_data$Sales - test_predictions)^2) /
  sum((test_data$Sales - mean(test_data$Sales))^2)

cat("Test RMSE:", rmse, "\n")
cat("Test MAE:", mae, "\n")
cat("Test R-squared:", r_squared_test, "\n")

# 7. Actual vs Predicted plot for test data
plot(test_data$Sales, test_predictions,
     xlab = "Actual Sales",
     ylab = "Predicted Sales",
     main = "Simple Linear Regression: Test Set",
     pch = 19)
abline(0, 1, col = "red", lwd = 2)

# 8. Regression diagnostic plots
par(mfrow = c(2, 2))
plot(model)
par(mfrow = c(1, 1))

# 9. Predict Sales for a new observation
new_data <- data.frame(TV = 200)
predict(model, newdata = new_data)
