@{<NOTE>
<TITLE>Clustering</TITLE>
<HEAD1>Clustering</HEAD1>
<HEAD2>Python</HEAD2>
<PY>


# ============================================
# Bivariate data generation and K-means
# Three clusters, 100 observations
# ============================================

import numpy as np
import pandas as pd
import matplotlib.pyplot as plt

from sklearn.cluster import KMeans


</PY><HEAD3> Generate bivariate data</HEAD3><PY>


np.random.seed(123)

# Cluster 1: clearly separated
C1 = np.random.multivariate_normal(
    mean=[0, 0],
    cov=[[0.25, 0], [0, 0.25]],
    size=35
)

# Cluster 2: close to cluster 3
C2 = np.random.multivariate_normal(
    mean=[5, 0],
    cov=[[1.44, 0], [0, 1.44]],
    size=33
)

# Cluster 3: slightly overlapping with cluster 2
C3 = np.random.multivariate_normal(
    mean=[7, 0.5],
    cov=[[1.44, 0], [0, 1.44]],
    size=32
)

# Combine observations
X = np.vstack((C1, C2, C3))

# True labels (used only for comparison)
true_labels = np.array(
    [1]*35 + [2]*33 + [3]*32
)

data = pd.DataFrame(X, columns=["X1", "X2"])
data["TrueCluster"] = true_labels

print("First few observations:")
print(data.head())

print("\nDataset size:", data.shape)


</PY><HEAD3> Plot the original data</HEAD3><PY>


plt.figure(figsize=(8, 6))

for c in [1, 2, 3]:
    subset = data[data["TrueCluster"] == c]
    plt.scatter(
        subset["X1"],
        subset["X2"],
        label=f"True cluster {c}"
    )

plt.xlabel("X1")
plt.ylabel("X2")
plt.title("Original Bivariate Data")
plt.legend()
plt.grid(True)
plt.show()


</PY><HEAD3> Perform K-means clustering</HEAD3><PY>


# IMPORTANT:
# TrueCluster is NOT supplied to K-means.

kmeans = KMeans(
    n_clusters=3,
    init="k-means++",
    n_init=20,
    random_state=123
)

kmeans.fit(X)

# Estimated cluster membership
predicted_labels = kmeans.labels_

# Add estimated labels to dataframe
data["KMeansCluster"] = predicted_labels + 1

# Estimated cluster centres
centres = kmeans.cluster_centers_

print("\nEstimated cluster centres:")
print(centres)

print("\nCluster membership:")
print(data["KMeansCluster"].value_counts().sort_index())

print("\nInertia (within-cluster sum of squares):")
print(kmeans.inertia_)


</PY><HEAD3> Plot K-means clustering results</HEAD3><PY>


plt.figure(figsize=(8, 6))

plt.scatter(
    X[:, 0],
    X[:, 1],
    c=predicted_labels,
    cmap="viridis",
    s=45
)

plt.scatter(
    centres[:, 0],
    centres[:, 1],
    marker="X",
    color="red",
    s=200,
    label="Cluster centres"
)

plt.xlabel("X1")
plt.ylabel("X2")
plt.title("K-means Clustering (k=3)")
plt.legend()
plt.grid(True)
plt.show()


</PY><HEAD3> Compare true and estimated clusters</HEAD3><PY>


print("\nTrue versus estimated cluster membership:")
print(pd.crosstab(
    data["TrueCluster"],
    data["KMeansCluster"]
))</PY>
<HEAD2>R</HEAD2>
<R>

# ============================================
# Bivariate data generation and K-means
# Three clusters, 100 observations
# ============================================


</R><HEAD3> Generate bivariate data</HEAD3><R>


set.seed(123)

# Cluster 1: clearly separated
C1 <- matrix(
  rnorm(35 * 2),
  ncol = 2
) %*% chol(matrix(c(0.25, 0, 0, 0.25), 2, 2)) +
  matrix(c(0, 0), nrow = 35, ncol = 2, byrow = TRUE)

# Cluster 2: close to cluster 3
C2 <- matrix(
  rnorm(33 * 2),
  ncol = 2
) %*% chol(matrix(c(1.44, 0, 0, 1.44), 2, 2)) +
  matrix(c(5, 0), nrow = 33, ncol = 2, byrow = TRUE)

# Cluster 3: slightly overlapping with cluster 2
C3 <- matrix(
  rnorm(32 * 2),
  ncol = 2
) %*% chol(matrix(c(1.44, 0, 0, 1.44), 2, 2)) +
  matrix(c(7, 0.5), nrow = 32, ncol = 2, byrow = TRUE)

# Combine observations
X <- rbind(C1, C2, C3)

# True cluster labels (for comparison only)
true_labels <- factor(
  c(rep(1, 35), rep(2, 33), rep(3, 32))
)

data <- data.frame(
  X1 = X[, 1],
  X2 = X[, 2],
  TrueCluster = true_labels
)

cat("First few observations:\n")
print(head(data))

cat("\nDataset dimensions:\n")
print(dim(data))


</R><HEAD3> Plot the original data</HEAD3><R>


plot(
  data$X1, data$X2,
  col = as.integer(data$TrueCluster),
  pch = 19,
  xlab = "X1",
  ylab = "X2",
  main = "Original Bivariate Data"
)

legend(
  "topright",
  legend = paste("True cluster", 1:3),
  col = 1:3,
  pch = 19
)


</R><HEAD3> Perform K-means clustering</HEAD3><R>


# TrueCluster is NOT supplied to K-means.

set.seed(123)

kmeans_model <- kmeans(
  X,
  centers = 3,
  nstart = 20,
  iter.max = 100
)

# Estimated cluster membership
data$KMeansCluster <- factor(kmeans_model$cluster)

# Estimated cluster centres
cat("\nEstimated cluster centres:\n")
print(kmeans_model$centers)

cat("\nCluster membership:\n")
print(table(data$KMeansCluster))

cat("\nWithin-cluster sum of squares:\n")
print(kmeans_model$tot.withinss)


</R><HEAD3> Plot K-means clustering results</HEAD3><R>


plot(
  X[, 1], X[, 2],
  col = kmeans_model$cluster,
  pch = 19,
  xlab = "X1",
  ylab = "X2",
  main = "K-means Clustering (k=3)"
)

points(
  kmeans_model$centers[, 1],
  kmeans_model$centers[, 2],
  col = "red",
  pch = 8,
  cex = 2,
  lwd = 3
)

legend(
  "topright",
  legend = c(
    paste("Cluster", 1:3),
    "Cluster centres"
  ),
  col = c(1:3, "red"),
  pch = c(19, 19, 19, 8)
)


</R><HEAD3> Compare true and estimated clusters</HEAD3><R>


cat("\nTrue versus estimated cluster membership:\n")

print(table(
  True = data$TrueCluster,
  Estimated = data$KMeansCluster
))


</R><HEAD3> Experiment: Try k = 2 and k = 4</HEAD3><R>


for (k in c(2, 4)) {

  set.seed(123)

  model <- kmeans(
    X,
    centers = k,
    nstart = 20
  )

  cat("\nResults for k =", k, "\n")
  print(table(model$cluster))

  plot(
    X[, 1], X[, 2],
    col = model$cluster,
    pch = 19,
    xlab = "X1",
    ylab = "X2",
    main = paste("K-means with k =", k)
  )

  points(
    model$centers[, 1],
    model$centers[, 2],
    col = "red",
    pch = 8,
    cex = 2,
    lwd = 3
  )
}</R>
<COMMENT>
Local variables:
  cust-comp-comm: "dobookpage"
End:
</COMMENT>
</NOTE>@}
