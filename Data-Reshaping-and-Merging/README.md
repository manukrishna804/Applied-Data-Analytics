# Data Reshaping and Merging Using dplyr and tidyr

## Overview

This project explores data manipulation, transformation, reshaping, and merging in R using the **dplyr** and **tidyr** packages. It demonstrates how to filter, arrange, select, modify, summarize, and restructure datasets to make them suitable for analysis.

The exercises use the `nycflights13` dataset to perform practical data manipulation operations.

## Dataset

**Dataset:** `nycflights13`

The `flights` dataset contains information about flights departing from New York City airports in 2013.

Some of the important variables include:

- `year`, `month`, `day` – Flight date
- `dep_time`, `arr_time` – Departure and arrival times
- `dep_delay`, `arr_delay` – Departure and arrival delays
- `carrier` – Airline carrier
- `flight` – Flight number
- `origin`, `dest` – Origin and destination airports
- `distance` – Flight distance
- `air_time` – Time spent in the air

## Topics Covered

### 1. Data Manipulation Using dplyr

- Filtering rows using `filter()`
- Arranging data using `arrange()`
- Selecting columns using `select()`
- Selecting columns with helpers:
  - `starts_with()`
  - `ends_with()`
  - `contains()`
  - `matches()`
  - `num_range()`
- Creating and modifying columns using `mutate()`
- Creating selected columns using `transmute()`
- Calculating summary statistics using `summarise()`
- Grouping data using `group_by()`

### 2. Data Reshaping Using tidyr

- Understanding tidy data principles
- Converting wide data into long format using `gather()`
- Converting long data into wide format using `spread()`
- Splitting columns using `separate()`
- Combining columns using `unite()`

### 3. Data Merging

- Combining datasets using `left_join()`
- Combining datasets using `inner_join()`

## Project Structure

```text
Data-Reshaping-and-Merging/
├── README.md
└── Data-Reshaping-and-Merging-dplyr-tidyr.R
```

## Tools and Technologies

- **Programming Language:** R
- **IDE:** RStudio
- **Packages:** dplyr, tidyr, nycflights13

## Key Learning Outcomes

- Perform data filtering, sorting, and selection.
- Create new variables and transform existing data.
- Generate grouped summaries and descriptive statistics.
- Understand and apply tidy data principles.
- Reshape datasets between wide and long formats.
- Split and combine columns.
- Merge datasets using different join operations.

## How to Run

1. Clone or download this repository.
2. Open the `Data-Reshaping-and-Merging` folder in RStudio.
3. Open `Data-Reshaping-and-Merging-dplyr-tidyr.R`.
4. Install the required packages if they are not already installed.
5. Run the script to explore the data manipulation and reshaping operations.
