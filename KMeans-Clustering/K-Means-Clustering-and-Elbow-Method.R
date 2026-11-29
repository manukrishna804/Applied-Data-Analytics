# ============================================================
# K-Means Clustering and Elbow Method
# Dataset: USArrests (built-in R dataset)
# ============================================================

# Install required packages if they are not already installed
required_packages <- c("ggplot2", "factoextra")

for (pkg in required_packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg)
  }
}

library(ggplot2)
library(factoextra)

# 1. Load and explore the dataset
data("USArrests")
head(USArrests)
str(USArrests)
summary(USArrests)
dim(USArrests)

# 2. Scale the data
# Scaling is important because the variables use different ranges.
data_scaled <- scale(USArrests)

# 3. Apply K-Means clustering with k = 2
set.seed(123)
k2 <- kmeans(data_scaled, centers = 2, nstart = 25)

print(k2)
print(k2$cluster)
print(k2$centers)

# 4. Apply K-Means clustering with k = 4 for comparison
set.seed(123)
k4 <- kmeans(data_scaled, centers = 4, nstart = 25)

print(k4)
print(table(k2$cluster))
print(table(k4$cluster))

# 5. Elbow Method: calculate total within-cluster sum of squares
set.seed(123)
wss <- numeric(15)

for (k in 1:15) {
  set.seed(123)
  wss[k] <- kmeans(
    data_scaled,
    centers = k,
    nstart = 25
  )$tot.withinss
}

# Save the Elbow Method graph
elbow_plot <- fviz_nbclust(
  data_scaled,
  kmeans,
  method = "wss",
  k.max = 15
) +
  labs(
    title = "Elbow Method for Optimal Number of Clusters",
    x = "Number of Clusters (k)",
    y = "Total Within-Cluster Sum of Squares"
  ) +
  theme_minimal()

print(elbow_plot)

ggsave(
  filename = "output/elbow-method.png",
  plot = elbow_plot,
  width = 8,
  height = 5,
  dpi = 300
)

# 6. Visualize K-Means clusters
# factoextra uses PCA to display the multi-dimensional data in 2D.
kmeans_plot <- fviz_cluster(
  k2,
  data = data_scaled,
  geom = "point",
  ellipse.type = "convex",
  ggtheme = theme_minimal()
) +
  labs(
    title = "K-Means Clustering of USArrests (k = 2)",
    x = "Principal Component 1",
    y = "Principal Component 2"
  )

print(kmeans_plot)

ggsave(
  filename = "output/kmeans-clustering.png",
  plot = kmeans_plot,
  width = 8,
  height = 6,
  dpi = 300
)

# 7. Principal Component Analysis (PCA) and cluster assignments
pca <- prcomp(data_scaled)
summary(pca)

plot_data <- data.frame(
  State = rownames(USArrests),
  PC1 = pca$x[, 1],
  PC2 = pca$x[, 2],
  Cluster2 = factor(k2$cluster),
  Cluster4 = factor(k4$cluster)
)

head(plot_data)

# Print cluster membership counts
cat("\nCluster sizes for k = 2:\n")
print(table(plot_data$Cluster2))

cat("\nCluster sizes for k = 4:\n")
print(table(plot_data$Cluster4))

cat("\nGraphs saved in the output folder.\n")
