# ============================================================
# EXPERIMENT 4: DATA RESHAPING AND MERGING USING dplyr AND tidyr
#
# This script demonstrates:
# PART A - dplyr:
#   View, filter, arrange, select, mutate, transmute,
#   summarize, group_by
#
# PART B - tidyr:
#   Tidy data, gather, spread, separate, unite
#
# Datasets:
#   - flights from nycflights13
#   - small sample datasets created in this script
#
# Run this script section by section in RStudio.
# ============================================================


# ------------------------------------------------------------
# 1. INSTALL AND LOAD REQUIRED PACKAGES
# ------------------------------------------------------------

required_packages <- c("dplyr", "tidyr", "nycflights13")

for (package in required_packages) {
  if (!requireNamespace(package, quietly = TRUE)) {
    install.packages(package)
  }
}

library(dplyr)
library(tidyr)
library(nycflights13)


# ------------------------------------------------------------
# 2. LOAD AND EXPLORE THE FLIGHTS DATASET
# ------------------------------------------------------------

data("flights")

cat("\nFIRST SIX ROWS OF FLIGHTS DATASET\n")
print(head(flights))

cat("\nDATASET STRUCTURE\n")
str(flights)

cat("\nDATASET SUMMARY\n")
print(summary(flights))

cat("\nNUMBER OF ROWS AND COLUMNS\n")
print(dim(flights))

# In RStudio, uncomment this line to open the data viewer.
# View(flights)


# ============================================================
# PART A - DATA MANIPULATION USING dplyr
# ============================================================


# ------------------------------------------------------------
# 3. FILTER: SELECT ROWS BASED ON CONDITIONS
# ------------------------------------------------------------

cat("\n3. FILTER\n")

cat("\nFlights in January:\n")
january_flights <- filter(flights, month == 1)
print(head(january_flights))

cat("\nFlights on January 1st:\n")
january_first <- filter(flights, month == 1, day == 1)
print(head(january_first))


# ------------------------------------------------------------
# 4. ARRANGE: SORT ROWS
# ------------------------------------------------------------

cat("\n4. ARRANGE\n")

cat("\nFlights arranged by departure delay (ascending):\n")
departure_sorted <- arrange(flights, dep_delay)
print(head(departure_sorted))

cat("\nFlights arranged by arrival delay (descending):\n")
arrival_sorted <- arrange(flights, desc(arr_delay))
print(head(arrival_sorted))


# ------------------------------------------------------------
# 5. SELECT: CHOOSE COLUMNS
# ------------------------------------------------------------

cat("\n5. SELECT\n")

cat("\nSelect year, month and day:\n")
print(head(select(flights, year, month, day)))

cat("\nColumns starting with 'dep':\n")
print(head(select(flights, starts_with("dep"))))

cat("\nColumns ending with 'delay':\n")
print(head(select(flights, ends_with("delay"))))

cat("\nColumns containing 'time':\n")
print(head(select(flights, contains("time"))))

cat("\nColumns matching 'delay':\n")
print(head(select(flights, matches("delay"))))

# Demonstration of num_range(): selects x1, x2 and x3.
numbered_data <- data.frame(
  x1 = c(10, 20),
  x2 = c(30, 40),
  x3 = c(50, 60),
  y = c(70, 80)
)

cat("\nnum_range() example:\n")
print(select(numbered_data, num_range("x", 1:3)))


# ------------------------------------------------------------
# 6. MUTATE: CREATE NEW COLUMNS WHILE KEEPING EXISTING COLUMNS
# ------------------------------------------------------------

cat("\n6. MUTATE\n")

flights_sml <- select(
  flights,
  year,
  month,
  day,
  ends_with("delay"),
  distance,
  air_time
)

flights_with_gain_speed <- mutate(
  flights_sml,
  gain = arr_delay - dep_delay,
  air_time_hours = air_time / 60,
  speed_mph = distance / air_time_hours
)

cat("\nFlights with gain, air time in hours and speed:\n")
print(head(flights_with_gain_speed))


# ------------------------------------------------------------
# 7. TRANSMUTE: CREATE AND KEEP ONLY NEW COLUMNS
# ------------------------------------------------------------

cat("\n7. TRANSMUTE\n")

flight_calculations <- transmute(
  flights,
  gain = arr_delay - dep_delay,
  air_time_hours = air_time / 60,
  speed_mph = distance / air_time_hours
)

cat("\nOnly the newly calculated columns:\n")
print(head(flight_calculations))


# ------------------------------------------------------------
# 8. SUMMARIZE: CALCULATE A SUMMARY VALUE
# ------------------------------------------------------------

cat("\n8. SUMMARIZE\n")

average_departure_delay <- summarize(
  flights,
  average_delay = mean(dep_delay, na.rm = TRUE)
)

cat("\nAverage departure delay:\n")
print(average_departure_delay)


# ------------------------------------------------------------
# 9. GROUP_BY AND SUMMARIZE
# ------------------------------------------------------------

cat("\n9. GROUP_BY AND SUMMARIZE\n")

cat("\nAverage departure delay for each month:\n")
monthly_average <- flights %>%
  group_by(month) %>%
  summarize(
    average_delay = mean(dep_delay, na.rm = TRUE),
    .groups = "drop"
  )

print(monthly_average)

cat("\nMultiple delay summaries for each month:\n")
monthly_summary <- flights %>%
  group_by(month) %>%
  summarize(
    average_delay = mean(dep_delay, na.rm = TRUE),
    maximum_delay = max(dep_delay, na.rm = TRUE),
    minimum_delay = min(dep_delay, na.rm = TRUE),
    .groups = "drop"
  )

print(monthly_summary)


# ============================================================
# PART B - DATA RESHAPING USING tidyr
# ============================================================


# ------------------------------------------------------------
# 10. TIDY DATA
# ------------------------------------------------------------

cat("\n10. TIDY DATA\n")

cat(
  "Tidy data principles:\n",
  "1. Each variable forms a column.\n",
  "2. Each observation forms a row.\n",
  "3. Each observational unit forms a table.\n"
)


# ------------------------------------------------------------
# 11. GATHER: CONVERT WIDE DATA INTO LONG DATA
# ------------------------------------------------------------

cat("\n11. GATHER: WIDE TO LONG\n")

stocks <- data.frame(
  day = c("Monday", "Tuesday"),
  AMZN = c(100, 105),
  MSFT = c(200, 210),
  AAPL = c(150, 155)
)

cat("\nOriginal wide-format stocks data:\n")
print(stocks)

stocks_long <- gather(
  stocks,
  key = "stock",
  value = "price",
  AMZN:AAPL
)

cat("\nConverted long-format stocks data:\n")
print(stocks_long)

# Modern equivalent: pivot_longer()
# stocks_long <- pivot_longer(
#   stocks,
#   cols = AMZN:AAPL,
#   names_to = "stock",
#   values_to = "price"
# )


# ------------------------------------------------------------
# 12. SPREAD: CONVERT LONG DATA INTO WIDE DATA
# ------------------------------------------------------------

cat("\n12. SPREAD: LONG TO WIDE\n")

stocks_long_sample <- data.frame(
  day = c(
    "Monday", "Monday", "Monday",
    "Tuesday", "Tuesday", "Tuesday"
  ),
  stock = c(
    "AMZN", "MSFT", "AAPL",
    "AMZN", "MSFT", "AAPL"
  ),
  price = c(100, 200, 150, 105, 210, 155)
)

cat("\nOriginal long-format data:\n")
print(stocks_long_sample)

stocks_wide <- spread(
  stocks_long_sample,
  key = "stock",
  value = "price"
)

cat("\nConverted wide-format data:\n")
print(stocks_wide)

# Modern equivalent: pivot_wider()
# stocks_wide <- pivot_wider(
#   stocks_long_sample,
#   names_from = "stock",
#   values_from = "price"
# )


# ------------------------------------------------------------
# 13. SEPARATE: SPLIT ONE COLUMN INTO MULTIPLE COLUMNS
# ------------------------------------------------------------

cat("\n13. SEPARATE\n")

name_data <- data.frame(
  Name = c("Manu-Krishna", "Arun-Kumar", "Rahul-Raj")
)

cat("\nOriginal name data:\n")
print(name_data)

separated_names <- separate(
  name_data,
  col = Name,
  into = c("First_Name", "Last_Name"),
  sep = "-"
)

cat("\nNames after separation:\n")
print(separated_names)


# ------------------------------------------------------------
# 14. SEPARATE: SPLIT A RATE COLUMN
# ------------------------------------------------------------

cat("\n14. SEPARATE RATE COLUMN\n")

table3 <- data.frame(
  country = c("India", "USA"),
  rate = c("10/100", "20/200")
)

cat("\nOriginal data:\n")
print(table3)

separated_rate <- separate(
  table3,
  col = rate,
  into = c("cases", "population"),
  sep = "/",
  convert = TRUE
)

cat("\nData after separating rate:\n")
print(separated_rate)


# ------------------------------------------------------------
# 15. UNITE: COMBINE MULTIPLE COLUMNS INTO ONE COLUMN
# ------------------------------------------------------------

cat("\n15. UNITE\n")

student <- data.frame(
  First_Name = c("Manu", "Arun", "Rahul"),
  Last_Name = c("Krishna", "Kumar", "Raj")
)

cat("\nOriginal student data:\n")
print(student)

student_full_name <- unite(
  student,
  col = "Full_Name",
  First_Name,
  Last_Name,
  sep = " "
)

cat("\nStudent data after combining names:\n")
print(student_full_name)


# ------------------------------------------------------------
# 16. UNITE: COMBINE YEAR, MONTH AND DAY INTO A DATE COLUMN
# ------------------------------------------------------------

cat("\n16. UNITE DATE COLUMNS\n")

date_data <- data.frame(
  Year = c(2026, 2026),
  Month = c(8, 8),
  Day = c(21, 22)
)

cat("\nOriginal date data:\n")
print(date_data)

combined_date <- unite(
  date_data,
  col = "Date",
  Year,
  Month,
  Day,
  sep = "-"
)

cat("\nData after combining date columns:\n")
print(combined_date)


# ------------------------------------------------------------
# 17. MERGING DATASETS USING dplyr JOINS
# The original experiment notes focus mainly on reshaping.
# These join examples are added to demonstrate data merging,
# which is also mentioned in the experiment title.
# ------------------------------------------------------------

cat("\\n17. MERGING DATASETS USING dplyr JOINS\\n")

# Select a small set of flight records for clear output.
sample_flights <- flights %>%
  select(year, month, day, carrier, flight) %>%
  head(10)

cat("\\nSample flight records:\\n")
print(sample_flights)

cat("\\nLEFT JOIN: Add airline names using carrier code:\\n")
flights_with_airlines <- left_join(
  sample_flights,
  airlines,
  by = "carrier"
)
print(flights_with_airlines)

cat("\\nINNER JOIN: Keep only records with matching airline details:\\n")
flights_airline_matches <- inner_join(
  sample_flights,
  airlines,
  by = "carrier"
)
print(flights_airline_matches)

# Other commonly used joins:
# right_join(x, y, by = "key") - keep all rows from y
# full_join(x, y, by = "key")  - keep all rows from x and y


# ------------------------------------------------------------
# 18. QUICK REVISION
# ------------------------------------------------------------

cat("\\n18. QUICK REVISION\\n")

cat("
dplyr:
filter()     - Select rows
arrange()    - Sort rows
select()     - Select columns
mutate()     - Add new columns
transmute()  - Keep only newly created columns
group_by()   - Group data
summarize()  - Calculate summaries

tidyr:
gather()     - Wide to long
spread()     - Long to wide
separate()   - Split a column
unite()      - Combine columns
")


# ------------------------------------------------------------
# END OF EXPERIMENT 4
# ------------------------------------------------------------

cat("\nExperiment 4 - Data Reshaping and Merging completed.\n")
