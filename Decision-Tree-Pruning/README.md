# Experiment 8 – Decision Tree Classification and Pruning

## Overview

This project demonstrates decision tree classification using the `Carseats` dataset from the ISLR package in R. A binary target variable is created to classify whether sales are high or low. The decision tree is trained, evaluated, pruned using the complexity parameter (CP), and evaluated again.

The project also compares model accuracy before and after pruning.

## Project Structure

```text
Experiment-8-Decision-Tree-Pruning/
├── README.md
├── Decision-Tree-Classification-and-Pruning.R
└── output/
    ├── decision-tree-before-pruning.png
    └── decision-tree-after-pruning.png
```

The two tree images are generated automatically when the R script is run.

## Dataset

The project uses the built-in `Carseats` dataset from the `ISLR` R package. No separate CSV file is required.

A new target variable named `HighSales` is created:

- `Yes` when `Sales > 8`
- `No` when `Sales <= 8`

The original `Sales` column is excluded from the predictor variables when training the classification tree.

## Workflow

1. Load and inspect the `Carseats` dataset.
2. Create the binary `HighSales` target variable.
3. Split the dataset into 70% training data and 30% testing data.
4. Train a classification tree using `rpart`.
5. Visualize the original decision tree.
6. Predict the test-set classes and calculate accuracy.
7. Select the CP value with the minimum cross-validation error (`xerror`).
8. Prune the original tree using the selected CP value.
9. Visualize and evaluate the pruned tree.
10. Compare accuracy before and after pruning.

## Decision Tree Before Pruning

The following image shows the original decision tree trained on the training dataset, before applying pruning.

![Decision Tree Before Pruning](output/decision-tree-before-pruning.png)

## Decision Tree After Pruning

The following image shows the decision tree after pruning using the selected complexity parameter.

![Decision Tree After Pruning](output/decision-tree-after-pruning.png)

## Model Evaluation

Both models are evaluated using the same test dataset.

The script displays:
- Confusion matrix before pruning
- Accuracy before pruning
- Complexity parameter table
- Selected CP value
- Confusion matrix after pruning
- Accuracy after pruning
- Accuracy comparison between both models

Pruning reduces unnecessary tree complexity. It may improve generalization, although test accuracy is not guaranteed to increase.

## Requirements

The script uses these R packages:

- `ISLR` – provides the Carseats dataset
- `rpart` – builds and prunes classification trees
- `rpart.plot` – visualizes decision trees

The script checks for these packages and installs any that are missing.

## How to Run

1. Open the project folder in RStudio.
2. Open `Decision-Tree-Classification-and-Pruning.R`.
3. Run the complete script.
4. Check the R console for model summaries, confusion matrices, and accuracy values.
5. Open the `output/` folder to view the two generated decision tree images.

## Concepts Practiced

- Classification decision trees
- Training and testing data split
- `rpart()` model building
- Confusion matrix and classification accuracy
- Complexity parameter (CP)
- Cross-validation error
- Decision tree pruning
- Model evaluation and comparison
