\# Regression Analysis Using R



\## Overview



This project demonstrates four regression techniques using R programming:



1\. Simple Linear Regression

2\. Multiple Linear Regression

3\. Simple Logistic Regression

4\. Multiple Logistic Regression



It covers data preprocessing, visualization, model training, testing, prediction, and performance evaluation.



\## Project Structure



```text

Regression-Analysis/

│

├── README.md

│

├── Simple-Linear-Regression.R

├── Multiple-Linear-Regression.R

├── Simple-Logistic-Regression.R

├── Multiple-Logistic-Regression.R

│

├── data/

│   ├── advertisement.csv

│   └── default\_practice.csv

│

└── output/

&#x20;   ├── simple-linear-regression.png

&#x20;   ├── multiple-linear-regression.png

&#x20;   ├── simple-logistic-regression.png

&#x20;   └── multiple-logistic-regression.png

```



\## Datasets



\### 1. Advertisement Dataset



\*\*File:\*\* `advertisement.csv`



Used for Simple Linear Regression and Multiple Linear Regression.



| Attribute | Description |

|---|---|

| TV | TV advertising expenditure |

| Radio | Radio advertising expenditure |

| Newspaper | Newspaper advertising expenditure |

| Sales | Product sales |



\### 2. Default Dataset



\*\*File:\*\* `default\_practice.csv`



Used for Simple Logistic Regression and Multiple Logistic Regression.



| Attribute | Description |

|---|---|

| Default | Whether the customer defaults (Yes/No) |

| Student | Whether the customer is a student (Yes/No) |

| Balance | Customer's account balance |

| Income | Customer's income |



\## 1. Simple Linear Regression



Simple Linear Regression examines the relationship between one independent variable and one dependent variable.



\*\*Model:\*\* `Sales \~ TV`



```r

model <- lm(Sales \~ TV, data = train\_data)

```



\### Visualization



!\[Simple Linear Regression](./output/simple-linear-regression.png)



\*\*Topics Covered:\*\*

\- Scatter plot visualization.

\- Regression line fitting.

\- Model building using `lm()`.

\- Training and testing data split.

\- Sales prediction.

\- Model evaluation using RMSE, MAE, and R-squared.



\## 2. Multiple Linear Regression



Multiple Linear Regression examines the relationship between multiple independent variables and one dependent variable.



\*\*Model:\*\* `Sales \~ TV + Radio + Newspaper`



```r

model <- lm(Sales \~ TV + Radio + Newspaper, data = train\_data)

```



\### Visualization



!\[Multiple Linear Regression](./output/multiple-linear-regression.png)



\*\*Topics Covered:\*\*

\- Multiple independent variables.

\- Model building using `lm()`.

\- Regression coefficient analysis.

\- Training and testing data split.

\- Actual vs. predicted visualization.

\- Residual analysis.

\- Model evaluation using RMSE, MAE, and R-squared.



\## 3. Simple Logistic Regression



Simple Logistic Regression is used for binary classification problems involving one independent variable.



\*\*Model:\*\* `Default \~ Balance`



```r

model <- glm(Default \~ Balance,

&#x20;            family = binomial(link = "logit"),

&#x20;            data = train\_data)

```



\### Visualization



!\[Simple Logistic Regression](./output/simple-logistic-regression.png)



\*\*Topics Covered:\*\*

\- Binary classification.

\- Factor conversion.

\- Logistic regression using `glm()`.

\- Probability prediction.

\- Classification using a 0.5 threshold.

\- Confusion matrix.

\- Accuracy, sensitivity, and specificity.

\- Odds ratio analysis.



\## 4. Multiple Logistic Regression



Multiple Logistic Regression uses multiple independent variables to predict a binary outcome.



\*\*Model:\*\* `Default \~ Student + Balance`



```r

model <- glm(Default \~ Student + Balance,

&#x20;            family = binomial(link = "logit"),

&#x20;            data = train\_data)

```



\### Visualization



!\[Multiple Logistic Regression](./output/multiple-logistic-regression.png)



\*\*Topics Covered:\*\*

\- Multiple independent variables.

\- Logistic regression using `glm()`.

\- Probability prediction.

\- Odds ratio analysis.

\- Likelihood-ratio test.

\- Confusion matrix.

\- Accuracy, sensitivity, and specificity.



\## Model Training and Testing



All four programs implement an \*\*80:20 training-testing split\*\*.



\- \*\*80% Training Data:\*\* Used to train the model.

\- \*\*20% Testing Data:\*\* Used to evaluate the model using unseen observations.



Stratified sampling is used for logistic regression to help maintain the distribution of the target classes.



\## Model Evaluation



| Regression Technique | Evaluation Metrics |

|---|---|

| Simple Linear Regression | RMSE, MAE, R-squared |

| Multiple Linear Regression | RMSE, MAE, R-squared |

| Simple Logistic Regression | Accuracy, Sensitivity, Specificity, Confusion Matrix |

| Multiple Logistic Regression | Accuracy, Sensitivity, Specificity, Confusion Matrix |



\## Technologies Used



\- \*\*Programming Language:\*\* R

\- \*\*IDE:\*\* RStudio

\- \*\*Libraries:\*\* Base R and statistical modeling functions.



\## How to Run



1\. Clone or download the repository.

2\. Open the `Regression-Analysis` folder in RStudio.

3\. Open any one of the four R scripts.

4\. Run the script.

5\. Select the corresponding CSV dataset when the file chooser appears.

6\. View the plots, model summaries, predictions, and evaluation metrics.



\## Learning Outcomes



Through this project, I gained practical experience in:



\- Understanding linear and logistic regression.

\- Building simple and multiple regression models.

\- Training and testing machine learning models.

\- Making predictions using regression models.

\- Evaluating model performance.

\- Visualizing relationships and model results.

\- Applying statistical modeling techniques to real-world datasets.

