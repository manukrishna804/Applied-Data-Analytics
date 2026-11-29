# ============================================================
# EXPERIMENT 2: BASIC CONCEPTS OF R
# Covers loops, file handling, vectors, matrices, data frames,
# data inspection, subsetting, factors, tables, type conversion,
# statistics, apply functions, normal distribution, missing data
# and normalization.
#
# Run this complete script in RStudio.
# Files created by this script are saved in the current working
# directory. Check the folder using getwd().
# ============================================================


# ------------------------------------------------------------
# 1. EVEN NUMBERS USING A FOR LOOP
# ------------------------------------------------------------

cat("\n1. EVEN NUMBERS USING FOR LOOP\n")

start <- as.integer(readline("Enter the starting number: "))
end <- as.integer(readline("Enter the ending number: "))

cat("Even numbers:\n")
for (i in start:end) {
  if (i %% 2 == 0) {
    print(i)
  }
}


# ------------------------------------------------------------
# 2. EVEN NUMBERS USING A WHILE LOOP
# ------------------------------------------------------------

cat("\n2. EVEN NUMBERS USING WHILE LOOP\n")

start <- as.integer(readline("Enter the starting number: "))
end <- as.integer(readline("Enter the ending number: "))

i <- start
cat("Even numbers:\n")
while (i <= end) {
  if (i %% 2 == 0) {
    print(i)
  }
  i <- i + 1
}


# ------------------------------------------------------------
# 3. DO-WHILE STYLE LOOP USING REPEAT
# R does not have a native do-while loop. repeat + break
# provides the equivalent: the body executes at least once.
# ------------------------------------------------------------

cat("\n3. DO-WHILE STYLE LOOP USING REPEAT\n")

start <- as.integer(readline("Enter the starting number: "))
end <- as.integer(readline("Enter the ending number: "))

i <- start
cat("Even numbers:\n")
repeat {
  if (i > end) {
    break
  }
  if (i %% 2 == 0) {
    print(i)
  }
  i <- i + 1
}


# ------------------------------------------------------------
# 4. DEMONSTRATION OF break
# ------------------------------------------------------------

cat("\n4. BREAK STATEMENT\n")

for (i in 1:10) {
  if (i == 6) {
    break
  }
  print(i)
}


# ------------------------------------------------------------
# 5. DEMONSTRATION OF next
# ------------------------------------------------------------

cat("\n5. NEXT STATEMENT\n")

for (i in 1:10) {
  if (i == 5) {
    next
  }
  print(i)
}


# ------------------------------------------------------------
# 6. CREATE A SAMPLE DATA FRAME
# This data is reused in the file-handling and data-frame
# sections below.
# ------------------------------------------------------------

cat("\n6. CREATE SAMPLE STUDENT DATA\n")

student <- data.frame(
  Name = c("Anu", "Riya", "Akhil"),
  Age = c(20, 21, 20),
  Mark = c(85, 90, 78)
)

print(student)


# ------------------------------------------------------------
# 7. CSV FILE: WRITE AND READ
# ------------------------------------------------------------

cat("\n7. CSV FILE: WRITE AND READ\n")

write.csv(student, "student.csv", row.names = FALSE)
csv_data <- read.csv("student.csv")

cat("Contents of student.csv:\n")
print(csv_data)


# ------------------------------------------------------------
# 8. EXCEL FILE: WRITE AND READ
# The openxlsx package is installed only if it is not already
# available. Internet access may be required for installation.
# ------------------------------------------------------------

cat("\n8. EXCEL FILE: WRITE AND READ\n")

if (!requireNamespace("openxlsx", quietly = TRUE)) {
  install.packages("openxlsx")
}
library(openxlsx)

write.xlsx(student, "student.xlsx", overwrite = TRUE)
excel_data <- read.xlsx("student.xlsx")

cat("Contents of student.xlsx:\n")
print(excel_data)


# ------------------------------------------------------------
# 9. TEXT FILE: WRITE AND READ
# ------------------------------------------------------------

cat("\n9. TEXT FILE: WRITE AND READ\n")

text_lines <- c(
  "Welcome to R Programming",
  "This is a text file",
  "Reading and writing files in R"
)

writeLines(text_lines, "sample.txt")
text_data <- readLines("sample.txt")

cat("Contents of sample.txt:\n")
print(text_data)


# ------------------------------------------------------------
# 10. READ DATA FROM A URL
# Internet connection is required for this section.
# ------------------------------------------------------------

cat("\n10. READ CSV DATA FROM A URL\n")

iris_url <- "https://raw.githubusercontent.com/mwaskom/seaborn-data/master/iris.csv"

tryCatch(
  {
    url_data <- read.csv(iris_url)
    print(head(url_data))
  },
  error = function(e) {
    cat("Could not read the URL. Check your internet connection.\n")
  }
)


# ------------------------------------------------------------
# 11. READ A FILE USING read.table()
# read.table() reads tabular data. Here, the CSV file is read
# with comma as the separator.
# ------------------------------------------------------------

cat("\n11. READ FILE USING read.table()\n")

table_data <- read.table(
  "student.csv",
  header = TRUE,
  sep = ",",
  stringsAsFactors = FALSE
)

print(table_data)


# ------------------------------------------------------------
# 12. VECTOR CREATION AND OPERATIONS
# ------------------------------------------------------------

cat("\n12. VECTOR CREATION AND OPERATIONS\n")

x <- c(10, 20, 30, 40, 50)
y <- c(2, 4, 6, 8, 10)

cat("Vector x:\n")
print(x)
cat("Vector y:\n")
print(y)

cat("Addition:\n")
print(x + y)

cat("Subtraction:\n")
print(x - y)

cat("Multiplication:\n")
print(x * y)

cat("Division:\n")
print(x / y)

cat("Sum, mean, maximum, minimum and length of x:\n")
print(sum(x))
print(mean(x))
print(max(x))
print(min(x))
print(length(x))

cat("Accessing vector elements:\n")
print(x[1])
print(x[3])


# ------------------------------------------------------------
# 13. MATRIX CREATION AND OPERATIONS
# ------------------------------------------------------------

cat("\n13. MATRIX CREATION AND OPERATIONS\n")

A <- matrix(c(1, 2, 3, 4), nrow = 2, byrow = TRUE)
B <- matrix(c(5, 6, 7, 8), nrow = 2, byrow = TRUE)

cat("Matrix A:\n")
print(A)

cat("Matrix B:\n")
print(B)

cat("Addition:\n")
print(A + B)

cat("Subtraction:\n")
print(A - B)

cat("Element-wise multiplication:\n")
print(A * B)

cat("Matrix multiplication:\n")
print(A %*% B)

cat("Transpose of A:\n")
print(t(A))

cat("Dimensions, number of rows and columns:\n")
print(dim(A))
print(nrow(A))
print(ncol(A))

cat("Accessing matrix elements, row and column:\n")
print(A[1, 1])
print(A[2, 1])
print(A[1, ])
print(A[, 1])


# ------------------------------------------------------------
# 14. DATA FRAME CREATION
# ------------------------------------------------------------

cat("\n14. DATA FRAME CREATION\n")

student_df <- data.frame(
  Name = c("Anu", "Riya", "Akhil"),
  Age = c(20, 21, 20),
  Mark = c(85, 90, 78)
)

print(student_df)


# ------------------------------------------------------------
# 15. OPEN CSV, DISPLAY CONTENTS AND INSPECT DATA
# ------------------------------------------------------------

cat("\n15. OPEN AND INSPECT CSV DATA\n")

data <- read.csv("student.csv")

cat("Complete dataset:\n")
print(data)

cat("Structure of the dataset:\n")
str(data)

cat("First six observations:\n")
print(head(data))

cat("Summary of the dataset:\n")
print(summary(data))

# View(data) opens the data viewer in RStudio.
# Uncomment the next line when running interactively in RStudio:
# View(data)


# ------------------------------------------------------------
# 16. DISPLAY STRUCTURE OF ARBITRARY R OBJECTS
# ------------------------------------------------------------

cat("\n16. STRUCTURE OF R OBJECTS\n")

sample_vector <- c(10, 20, 30)
sample_list <- list(Name = "Anu", Age = 20, Marks = c(85, 90))

cat("Structure of a vector:\n")
str(sample_vector)

cat("Structure of a list:\n")
str(sample_list)

cat("Structure of a data frame:\n")
str(student_df)


# ------------------------------------------------------------
# 17. ADD A NEW VARIABLE AND SUBSETTING
# ------------------------------------------------------------

cat("\n17. ADD A NEW VARIABLE AND SUBSETTING\n")

data$Result <- ifelse(data$Mark >= 50, "Pass", "Fail")

cat("Dataset after adding Result:\n")
print(data)

cat("Select the Name column:\n")
print(data$Name)

cat("Select the first row:\n")
print(data[1, ])

cat("Select Name and Mark columns:\n")
print(data[, c("Name", "Mark")])

cat("Select students with marks greater than 80:\n")
print(data[data$Mark > 80, ])

cat("Subsetting using subset():\n")
print(subset(data, Age >= 21))

write.csv(data, "modified_student.csv", row.names = FALSE)
cat("Modified dataset saved as modified_student.csv\n")


# ------------------------------------------------------------
# 18. GET AND SET WORKING DIRECTORY
# ------------------------------------------------------------

cat("\n18. WORKING DIRECTORY\n")

cat("Current working directory:\n")
print(getwd())

# To change the working directory, replace the example path
# with a folder path that exists on your computer.
# Example for Windows:
# setwd("C:/Users/YourName/Documents/R-Projects")
#
# Example for Linux/macOS:
# setwd("~/Documents/R-Projects")
#
# After setting it, run:
# getwd()


# ------------------------------------------------------------
# 19. FACTORS
# Factors represent categorical data.
# ------------------------------------------------------------

cat("\n19. FACTORS\n")

gender <- factor(c("Male", "Female", "Female", "Male"))
print(gender)
print(levels(gender))


# ------------------------------------------------------------
# 20. TABLE CREATION
# ------------------------------------------------------------

cat("\n20. TABLE CREATION\n")

gender_values <- c("Male", "Female", "Female", "Male", "Female")
gender_table <- table(gender_values)

print(gender_table)


# ------------------------------------------------------------
# 21. DATA TYPE CONVERSION
# ------------------------------------------------------------

cat("\n21. DATA TYPE CONVERSION\n")

value <- "100"
cat("Original value and data type:\n")
print(value)
print(class(value))

numeric_value <- as.numeric(value)
cat("After converting to numeric:\n")
print(numeric_value)
print(class(numeric_value))

character_value <- as.character(numeric_value)
cat("After converting to character:\n")
print(character_value)
print(class(character_value))


# ------------------------------------------------------------
# 22. CORRELATION
# ------------------------------------------------------------

cat("\n22. CORRELATION\n")

x <- c(10, 20, 30, 40, 50)
y <- c(15, 25, 35, 45, 55)

correlation_value <- cor(x, y)
print(correlation_value)


# ------------------------------------------------------------
# 23. COVARIANCE
# ------------------------------------------------------------

cat("\n23. COVARIANCE\n")

covariance_value <- cov(x, y)
print(covariance_value)


# ------------------------------------------------------------
# 24. APPLY A FUNCTION OVER A VECTOR AND A LIST
# ------------------------------------------------------------

cat("\n24. APPLY FUNCTION USING lapply()\n")

numbers <- c(10, 20, 30, 40, 50)

cat("Square roots using lapply:\n")
print(lapply(numbers, sqrt))

cat("Multiply each value by 10:\n")
print(lapply(numbers, function(a) a * 10))

sample_list <- list(first = c(1, 2), second = c(3, 4))
cat("Apply sum to each list element:\n")
print(lapply(sample_list, sum))


# ------------------------------------------------------------
# 25. INTERQUARTILE RANGE (IQR)
# ------------------------------------------------------------

cat("\n25. INTERQUARTILE RANGE\n")

values <- c(10, 20, 30, 40, 50, 60, 70)
print(IQR(values))


# ------------------------------------------------------------
# 26. NORMAL DISTRIBUTION WITH HISTOGRAM
# ------------------------------------------------------------

cat("\n26. NORMAL DISTRIBUTION\n")

set.seed(123)
normal_data <- rnorm(1000, mean = 50, sd = 10)

cat("First six generated values:\n")
print(head(normal_data))

hist(
  normal_data,
  main = "Normal Distribution",
  xlab = "Values",
  ylab = "Frequency",
  col = "lightblue",
  border = "black"
)


# ------------------------------------------------------------
# 27. MISSING DATA AND HANDLING MISSING VALUES
# ------------------------------------------------------------

cat("\n27. MISSING DATA\n")

marks <- c(85, 90, NA, 78, 88)

cat("Vector containing missing data:\n")
print(marks)

cat("Identify missing values:\n")
print(is.na(marks))

cat("Number of missing values:\n")
print(sum(is.na(marks)))

cat("Remove missing values using na.omit():\n")
print(na.omit(marks))

cat("Mean after ignoring missing values:\n")
print(mean(marks, na.rm = TRUE))


# ------------------------------------------------------------
# 28. DATA NORMALIZATION (MIN-MAX NORMALIZATION)
# Formula: (x - minimum) / (maximum - minimum)
# ------------------------------------------------------------

cat("\n28. DATA NORMALIZATION\n")

values <- c(10, 20, 30, 40, 50)

normalized_values <- (values - min(values)) /
  (max(values) - min(values))

cat("Original values:\n")
print(values)

cat("Normalized values:\n")
print(normalized_values)


# ------------------------------------------------------------
# END OF EXPERIMENT 2
# ------------------------------------------------------------

cat("\nExperiment 2 - Basic Concepts of R completed.\n")
cat("Generated files are available in:\n")
print(getwd())
