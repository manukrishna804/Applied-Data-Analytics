# K-Means Clustering and Elbow Method

## Overview

This project applies **K-Means clustering** to the built-in `USArrests` dataset in R. It demonstrates data scaling, clustering, the Elbow Method for selecting a suitable number of clusters, and visualization of the resulting clusters.

## Dataset

The project uses the built-in `USArrests` dataset, which contains arrest statistics for 50 US states across four variables:

- Murder
- Assault
- UrbanPop
- Rape

## Analysis Workflow

1. Load and explore the `USArrests` dataset.
2. Scale the variables so that differences in measurement ranges do not dominate the clustering.
3. Apply K-Means clustering with 2 and 4 clusters.
4. Use the Elbow Method to examine the within-cluster sum of squares (WSS) for values of *k* from 1 to 15.
5. Visualize the K-Means clustering result in two dimensions using PCA-based projection.
6. Review cluster assignments and cluster sizes.

## Visualizations

### Elbow Method

The Elbow Method graph shows how the total within-cluster sum of squares changes as the number of clusters increases. Look for a bend in the curve where adding more clusters produces a smaller reduction in WSS.

![Elbow Method Graph](output/elbow-method.png)

### K-Means Clustering

The cluster visualization displays the observations grouped by the K-Means algorithm. The multi-dimensional data is projected onto the first two principal components for visualization.

![K-Means Clustering Graph](output/kmeans-clustering.png)

## Requirements

- R
- RStudio (recommended)
- `ggplot2`
- `factoextra`

The R script checks for the required packages and installs them if they are missing.

## How to Run

1. Download or clone this repository.
2. Open `K-Means-Clustering-and-Elbow-Method.R` in RStudio.
3. Set the working directory to this project folder, or open the `.R` file from the project folder.
4. Run the script.
5. The two graph images will be saved in the `output/` directory.

## Project Structure

```text
Experiment-9-KMeans-Clustering/
├── README.md
├── K-Means-Clustering-and-Elbow-Method.R
└── output/
    ├── elbow-method.png
    └── kmeans-clustering.png
```

## Tools and Technologies

- R
- ggplot2
- factoextra
- K-Means Clustering
- Elbow Method
- Principal Component Analysis (PCA)
