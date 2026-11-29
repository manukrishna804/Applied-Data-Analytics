\# Experiment 2 – Basic Concepts of R



\## Overview



This section demonstrates the fundamental concepts of R programming through practical programs. It covers control structures, file handling, data structures, data manipulation, statistical operations, and basic data preprocessing techniques.



All programs are organized into a single R script.



\## Topics Covered



\### 1. Control Structures

\- Even number generation using `for` and `while` loops

\- Do-while style loop using `repeat`

\- Use of `break` and `next` statements



\### 2. File Handling

\- Reading and writing CSV files

\- Reading and writing Excel files using `openxlsx`

\- Reading and writing text files

\- Importing datasets from URLs

\- Reading tabular data using `read.table()`



\### 3. Data Structures

\- Vector creation and arithmetic operations

\- Matrix creation and operations

\- Data frame creation and manipulation

\- Factor creation

\- Table creation



\### 4. Data Inspection and Manipulation

\- Reading and displaying CSV files

\- Inspecting dataset structure using `str()`

\- Displaying the first six observations using `head()`

\- Generating summaries using `summary()`

\- Adding new variables

\- Data subsetting and filtering

\- Writing modified datasets

\- Getting and setting the working directory



\### 5. Statistical Operations

\- Data type conversion

\- Correlation and covariance

\- Applying functions using `lapply()`

\- Interquartile Range (IQR)



\### 6. Data Preprocessing

\- Normal distribution generation and visualization

\- Identifying and handling missing values

\- Min-Max normalization



\## Visualization



\### Normal Distribution



A histogram generated using the `rnorm()` function to visualize randomly generated data following a normal distribution.



!\[Normal Distribution](./output/normal-distribution.png)



\## Technologies Used



\- R Programming

\- RStudio

\- `openxlsx` package for Excel file handling



\## Key Learning Outcomes



\- Understanding loops and control statements in R.

\- Working with different file formats.

\- Creating and manipulating vectors, matrices, and data frames.

\- Exploring and transforming datasets.

\- Performing basic statistical operations.

\- Handling missing values and normalizing data.

\- Visualizing data using R.



\## How to Run



1\. Open `Basic-Concepts-of-R.R` in RStudio.

2\. Install the required package if prompted.

3\. Run the script section by section or execute the entire file.

4\. Enter the requested input values when prompted.



\*\*Note:\*\* Internet access is required for URL-based data import and package installation. R does not have a native `do-while` loop, so `repeat` with `break` is used as an equivalent.

