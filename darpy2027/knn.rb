@{<NOTE>
<TITLE>k-nearest neighbour method</TITLE>
<HEAD1>k-nearest neighbour method</HEAD1>
<HEAD2>Python</HEAD2>
<PY>
# Install once, if necessary:
# pip install pandas scikit-learn matplotlib

import pandas as pd
import matplotlib.pyplot as plt

from sklearn.model_selection import train_test_split
from sklearn.preprocessing import StandardScaler
from sklearn.neighbors import KNeighborsClassifier

from sklearn.metrics import (
    confusion_matrix,
    classification_report,
    accuracy_score
)


</PY><HEAD3> Read the data</HEAD3><PY>


# Three columns: X1, X2, Class
data = pd.read_csv("classification_data.csv")

X = data[["X1", "X2"]]
y = data["Class"]


</PY><HEAD3> Divide into training and test samples</HEAD3><PY>


X_train, X_test, y_train, y_test = train_test_split(
    X, y,
    test_size=0.25,
    random_state=123,
    stratify=y
)


</PY><HEAD3> Standardise explanatory variables</HEAD3><PY>


scaler = StandardScaler()

X_train_scaled = scaler.fit_transform(X_train)
X_test_scaled = scaler.transform(X_test)


</PY><HEAD3> Fit KNN classifier</HEAD3><PY>


k = 5

knn_model = KNeighborsClassifier(
    n_neighbors=k,
    weights="uniform",
    metric="euclidean"
)

knn_model.fit(X_train_scaled, y_train)


</PY><HEAD3> Predict class membership</HEAD3><PY>


y_pred = knn_model.predict(X_test_scaled)


</PY><HEAD3> Classification performance</HEAD3><PY>


print("\nConfusion Matrix:")
print(confusion_matrix(y_test, y_pred))

print("\nClassification Report:")
print(classification_report(y_test, y_pred))

print("Test Accuracy:",
      accuracy_score(y_test, y_pred))


</PY><HEAD3> Predict class probabilities</HEAD3><PY>


probabilities = knn_model.predict_proba(X_test_scaled)

print("\nPredicted class probabilities:")
print(pd.DataFrame(
    probabilities,
    columns=knn_model.classes_
))


</PY><HEAD3> Try different values of k</HEAD3><PY>


print("\nAccuracy for different values of k:")

for k in range(1, 16):
    model = KNeighborsClassifier(n_neighbors=k)
    model.fit(X_train_scaled, y_train)

    predictions = model.predict(X_test_scaled)

    print(
        "k =", k,
        " Accuracy =", round(
            accuracy_score(y_test, predictions), 4
        )
    )


</PY><HEAD3> Plot accuracy against k</HEAD3><PY>


k_values = range(1, 16)
accuracies = []

for k in k_values:
    model = KNeighborsClassifier(n_neighbors=k)
    model.fit(X_train_scaled, y_train)

    predictions = model.predict(X_test_scaled)

    accuracies.append(
        accuracy_score(y_test, predictions)
    )

plt.plot(k_values, accuracies, marker="o")
plt.xlabel("Number of neighbours (k)")
plt.ylabel("Test accuracy")
plt.title("KNN: Accuracy versus k")
plt.xticks(list(k_values))
plt.grid(True)
plt.show()

</PY>
<HEAD2>R</HEAD2>
<R>

# ============================================
# K-Nearest Neighbour Classification: R
# ============================================

# Install once, if necessary
# install.packages("class")

library(class)


</R><HEAD3> Read the data</HEAD3><R>


# Three columns: X1, X2, Class
data = read.csv("classification_data.csv")

# Treat class identifiers as categorical
data$Class = as.factor(data$Class)


</R><HEAD3> Divide into training and test samples</HEAD3><R>


set.seed(123)

n = nrow(data)

train_index = sample(
  seq_len(n),
  size = floor(0.75 * n)
)

train_data = data[train_index, ]
test_data  = data[-train_index, ]


</R><HEAD3> Standardise explanatory variables</HEAD3><R>


# Calculate mean and standard deviation
# using training data only

means = sapply(train_data[, c("X1", "X2")], mean)
sds   = sapply(train_data[, c("X1", "X2")], sd)

# Standardise training data
X_train = scale(
  train_data[, c("X1", "X2")],
  center = means,
  scale = sds
)

# Standardise test data using training parameters
X_test = scale(
  test_data[, c("X1", "X2")],
  center = means,
  scale = sds
)


</R><HEAD3> Fit KNN classifier</HEAD3><R>


k = 5

predicted_class = knn(
  train = X_train,
  test = X_test,
  cl = train_data$Class,
  k = k
)


</R><HEAD3> Classification performance</HEAD3><R>


cat("\nConfusion Matrix:\n")

print(table(
  Actual = test_data$Class,
  Predicted = predicted_class
))

# Test accuracy
accuracy = mean(predicted_class == test_data$Class)

cat("\nTest Accuracy:", accuracy, "\n")


</R><HEAD3> Try different values of k</HEAD3><R>


cat("\nAccuracy for different values of k:\n")

k_values = 1:15
accuracies = numeric(length(k_values))

for (i in seq_along(k_values)) {

  k = k_values[i]

  prediction = knn(
    train = X_train,
    test = X_test,
    cl = train_data$Class,
    k = k
  )

  accuracies[i] = mean(
    prediction == test_data$Class
  )

  cat(
    "k =", k,
    " Accuracy =", round(accuracies[i], 4),
    "\n"
  )
}


</R><HEAD3> Plot accuracy against k</HEAD3><R>


plot(
  k_values,
  accuracies,
  type = "b",
  pch = 19,
  xlab = "Number of neighbours (k)",
  ylab = "Test accuracy",
  main = "KNN: Accuracy versus k"
)

grid()


</R><HEAD3> Predict class probabilities</HEAD3><R>


# Use prob = TRUE to obtain the proportion
# of neighbours voting for the winning class.

prediction_prob = knn(
  train = X_train,
  test = X_test,
  cl = train_data$Class,
  k = 5,
  prob = TRUE
)

# The attribute gives the winning-class probability
winning_class_probability = attr(
  prediction_prob, "prob"
)

cat("\nPredicted classes:\n")
print(prediction_prob)

cat("\nWinning-class probabilities:\n")
print(winning_class_probability)

</R>
<COMMENT>
Local variables:
  cust-comp-comm: "dobookpage"
End:
</COMMENT>
</NOTE>@}
