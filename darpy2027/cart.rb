
@{<NOTE>
<TITLE>Classification tree</TITLE>
<HEAD1>Classification tree</HEAD1>
<HEAD2>Python</HEAD2>
<PY>
# Install once, if necessary:
# pip install pandas scikit-learn matplotlib

import pandas as pd
import matplotlib.pyplot as plt

from sklearn.tree import DecisionTreeClassifier, plot_tree
from sklearn.model_selection import (
    train_test_split,
    GridSearchCV
)
from sklearn.metrics import (
    confusion_matrix,
    classification_report,
    accuracy_score
)

</PY><HEAD3>Read the data</HEAD3><PY>
# Three columns: X1, X2, Class
data = pd.read_csv("classification_data.csv")

# Explanatory variables and class labels
X = data[["X1", "X2"]]
y = data["Class"]

</PY><HEAD3>Split into training and test sets</HEAD3><PY>
X_train, X_test, y_train, y_test = train_test_split(
    X, y,
    test_size=0.25,
    random_state=123,
    stratify=y
)

</PY><HEAD3>Fit CART classification tree</HEAD3><PY>
cart_model = DecisionTreeClassifier(
    criterion="gini",
    max_depth=10,
    min_samples_split=10,
    min_samples_leaf=5,
    random_state=123
)

cart_model.fit(X_train, y_train)

</PY><HEAD3>Display the tree</HEAD3><PY>
plt.figure(figsize=(14, 8))

plot_tree(
    cart_model,
    feature_names=["X1", "X2"],
    class_names=[str(c) for c in cart_model.classes_],
    filled=True,
    rounded=True,
    proportion=True
)

plt.title("CART Classification Tree")
plt.show()

</PY><HEAD3>Predictions on test data</HEAD3><PY>
y_pred = cart_model.predict(X_test)

</PY><HEAD3>Confusion matrix</HEAD3><PY>
print("\nConfusion Matrix:")
print(confusion_matrix(y_test, y_pred))

</PY><HEAD3>Classification report</HEAD3><PY>
print("\nClassification Report:")
print(classification_report(y_test, y_pred))

</PY><HEAD3>Test accuracy</HEAD3><PY>
print("Test Accuracy:", accuracy_score(y_test, y_pred))
</PY>
<HEAD2>R</HEAD2>
<R>

library(rpart)
library(rpart.plot)

</R><HEAD3>Read the data</HEAD3><R>
# Three columns: X1, X2, Class
data <- read.csv("classification_data.csv")

# Make sure Class is treated as a categorical variable
data$Class <- as.factor(data$Class)

</R><HEAD3>Fit CART classification tree</HEAD3><R>
set.seed(123)

cart_model <- rpart(
  Class ~ X1 + X2,
  data = data,
  method = "class",
  parms = list(split = "gini"),
  control = rpart.control(
    minsplit = 10,
    minbucket = 5,
    cp = 0.01,
    maxdepth = 10
  )
)

</R><HEAD3>Display the fitted tree</HEAD3><R>
print(cart_model)

</R><HEAD3>Plot the tree</HEAD3><R>
rpart.plot(
  cart_model,
  type = 3,
  extra = 104,
  fallen.leaves = TRUE,
  main = "CART Classification Tree"
)

</R><HEAD3>Predict class membership</HEAD3><R>
predicted_class <- predict(
  cart_model,
  newdata = data,
  type = "class"
)

</R><HEAD3>Confusion matrix</HEAD3><R>
cat("\nConfusion Matrix:\n")
print(table(
  Actual = data$Class,
  Predicted = predicted_class
))

</R><HEAD3>Training classification accuracy</HEAD3><R>
accuracy <- mean(predicted_class == data$Class)

cat("\nTraining Accuracy:", accuracy, "\n")

            </R>

<COMMENT>
Local variables:
  cust-comp-comm: "dobookpage"
End:
</COMMENT>
</NOTE>@}
