# Experiment 7 – Statistical Analysis of Resting Heart Rates

## Overview

This project performs a statistical analysis of a sample of 20 resting heart-rate observations using R. It combines descriptive statistics, data visualization, IQR-based outlier detection, and interpretation in a single R script.

## Project Structure

```text
Experiment-7-Statistical-Analysis/
├── README.md
├── Statistical-Analysis-of-Heart-Rates.R
└── output/
    ├── heart-rate-histogram.png
    └── heart-rate-boxplot.png
```

The `output/` images are generated when the R script is executed.

## Dataset

The heart-rate dataset contains 20 observations measured in beats per minute (bpm). The values are included directly in the R script, so no external dataset is required.

## Analysis Performed

### 1. Descriptive Statistics
The script calculates:
- Mean
- Median
- Mode
- Minimum and maximum
- Range
- Variance
- Standard deviation

### 2.Visualizations

a)Histogram of Resting Heart Rates

![Histogram of Resting Heart Rates](output/heart-rate-histogram.png)

b)Boxplot of Resting Heart Rates

![Boxplot of Resting Heart Rates](output/heart-rate-boxplot.png)

### 3. Outlier Detection
Potential outliers are identified using the Interquartile Range (IQR) method:

- IQR = Q3 − Q1
- Lower bound = Q1 − 1.5 × IQR
- Upper bound = Q3 + 1.5 × IQR

Values outside these bounds are identified as potential outliers.

### 4. Interpretation
The script prints an interpretation of central tendency, variability, and the outlier analysis in the R console.

## Key Results

For the supplied dataset:

| Statistic | Result |
|---|---:|
| Number of observations | 20 |
| Mean | 80.80 bpm |
| Median | 80.50 bpm |
| Mode | 72 bpm |
| Minimum | 72 bpm |
| Maximum | 92 bpm |
| Range | 20 bpm |
| Sample variance | 38.91 bpm² |
| Sample standard deviation | 6.24 bpm |
| Q1 | 75.75 bpm |
| Q3 | 85.25 bpm |
| IQR | 9.50 bpm |
| Lower outlier bound | 61.50 bpm |
| Upper outlier bound | 99.50 bpm |
| Outliers | None |

## Requirements

- R (base R functions only; no additional packages are required)

## How to Run

1. Clone or download this repository.
2. Open the `Experiment-7-Statistical-Analysis` folder in RStudio.
3. Open `Statistical-Analysis-of-Heart-Rates.R`.
4. Set the working directory to the experiment folder if it is not already set.
5. Run the complete script.

The two plot images will be saved in the `output/` folder.

## Concepts Practiced

- Descriptive statistics
- Measures of central tendency
- Measures of dispersion
- Histogram and boxplot
- Quartiles and interquartile range
- IQR-based outlier detection
- Interpreting statistical results
