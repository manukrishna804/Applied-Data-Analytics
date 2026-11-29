# Text Mining and Word Cloud Generation Using R

## Overview

This project applies basic text mining techniques to business review data. It filters records related to coffee businesses, extracts customer review text, preprocesses the text, calculates word frequencies, and generates a word cloud showing the 20 most frequent words.

## Project Structure

```text
Text-Mining-and-Word-Cloud/
│
├── README.md
├── Text-Mining-and-Word-Cloud.R
├── data/
│   └── your-dataset.csv
└── output/
    └── coffee_wordcloud.png
```

> Keep the dataset provided for this experiment inside the `data/` folder. The R script uses `file.choose()`, so you will select the CSV when the script runs.

## Dataset Requirements

The input CSV must contain these columns:

| Column | Purpose |
|---|---|
| `business_name` | Name of the business |
| `business_categories` | Business category information used to identify coffee-related businesses |
| `text` | Customer review text used for text mining |


## Dataset

The dataset used in this project contains business information and customer reviews. Due to its large file size, it is hosted on Google Drive.

**Download Dataset:** [Yelp Training Dataset](https://drive.google.com/file/d/1tGL84IGUI8PJ9rXsJHcaNX9ynH7JPmuM/view?usp=sharing)

### Instructions
1. Download the dataset using the link above.
2. Create a `data` folder inside `Text-Mining-and-Word-Cloud`.
3. Place `yelp_training_set_flattened.csv` inside the `data` folder.
4. Run the R script.

## Workflow

1. Import and explore the CSV dataset.
2. Search `business_categories` for records containing the word **coffee** (case-insensitive).
3. Extract non-empty customer reviews from the `text` column.
4. Create a text corpus using `tm`.
5. Convert text to lowercase and remove punctuation, numbers, English stop words, and extra whitespace.
6. Create a Term-Document Matrix.
7. Calculate and sort word frequencies.
8. Select the 20 most frequent words.
9. Generate and save the word cloud.

## Output

The script saves the generated word cloud as:

`output/coffee_wordcloud.png`

### Word Cloud

After running the R script, the image will appear here:

![Coffee Review Word Cloud](./output/coffee_wordcloud.png)

## R Packages Used

- `tm` – Text mining and corpus preprocessing.
- `SnowballC` – Text-processing support.
- `wordcloud` – Word cloud visualization.

The script checks for these packages and installs any that are missing.

## How to Run

1. Open the project folder in RStudio.
2. Open `Text-Mining-and-Word-Cloud.R`.
3. Run the script.
4. When the file chooser appears, select the experiment's CSV dataset from the `data/` folder.
5. The script filters coffee-related businesses, processes the reviews, and generates the word cloud.
6. Find the saved image in the `output/` folder.

## Learning Outcomes

- Importing and exploring text datasets.
- Filtering records using pattern matching with `grepl()`.
- Extracting and cleaning review text.
- Creating and preprocessing a text corpus.
- Building a Term-Document Matrix.
- Calculating word frequencies.
- Visualizing frequent terms using a word cloud.
