# EXPERIMENT 6: TEXT MINING AND WORD CLOUD GENERATION
# Dataset must contain: business_name, business_categories, and text columns.
# Output: output/coffee_wordcloud.png

# 1. Install and load required packages
required_packages <- c("tm", "SnowballC", "wordcloud")

for (pkg in required_packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg)
  }
}

library(tm)
library(SnowballC)
library(wordcloud)

# 2. Import and explore the dataset
dataset <- read.csv(file.choose(), stringsAsFactors = FALSE)

head(dataset)
names(dataset)
str(dataset)

# 3. Check that the required columns are available
required_columns <- c("business_name", "business_categories", "text")
missing_columns <- setdiff(required_columns, names(dataset))

if (length(missing_columns) > 0) {
  stop(
    paste(
      "The dataset is missing these required columns:",
      paste(missing_columns, collapse = ", ")
    )
  )
}

# 4. Find businesses whose categories contain the word "coffee"
coffee_count <- sum(
  grepl("coffee", dataset$business_categories, ignore.case = TRUE),
  na.rm = TRUE
)
cat("Number of coffee-related records:", coffee_count, "\n")

coffee_data <- subset(
  dataset,
  grepl("coffee", business_categories, ignore.case = TRUE)
)

head(coffee_data)
cat("Number of coffee-related rows:", nrow(coffee_data), "\n")

# Display selected columns for inspection
View(coffee_data[, c("business_name", "business_categories", "text")])

# 5. Extract review text and remove missing/empty reviews
reviews <- coffee_data$text
reviews <- reviews[!is.na(reviews) & nzchar(trimws(reviews))]

if (length(reviews) == 0) {
  stop("No non-empty review text was found for coffee-related businesses.")
}

# 6. Create a text corpus
corpus <- VCorpus(VectorSource(reviews))

# 7. Clean and preprocess the text
corpus <- tm_map(corpus, content_transformer(tolower))
corpus <- tm_map(corpus, removePunctuation)
corpus <- tm_map(corpus, removeNumbers)
corpus <- tm_map(corpus, removeWords, stopwords("english"))
corpus <- tm_map(corpus, stripWhitespace)

# Inspect one cleaned review
inspect(corpus[1])

# 8. Create a Term-Document Matrix
tdm <- TermDocumentMatrix(corpus)
tdm_matrix <- as.matrix(tdm)

# 9. Calculate and sort word frequencies
word_frequency <- rowSums(tdm_matrix)
word_frequency <- sort(word_frequency, decreasing = TRUE)

# Display the 20 most frequent words
top_20 <- head(word_frequency, 20)
print(top_20)

top20_df <- data.frame(
  word = names(top_20),
  frequency = as.numeric(top_20)
)
print(top20_df)

# 10. Generate and save the word cloud
# Create the output folder if it does not already exist
if (!dir.exists("output")) {
  dir.create("output", recursive = TRUE)
}

set.seed(123)
png(
  filename = file.path("output", "coffee_wordcloud.png"),
  width = 1600,
  height = 1000,
  res = 150
)

wordcloud(
  words = names(top_20),
  freq = as.numeric(top_20),
  min.freq = 1,
  max.words = 20,
  random.order = FALSE
)

dev.off()

cat("Word cloud saved to: output/coffee_wordcloud.png\n")
