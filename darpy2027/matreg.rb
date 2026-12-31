
@{<NOTE>
<TITLE>Matrix regression using NN</TITLE>
<HEAD1>Matrix regression using NN</HEAD1>
<HEAD2>Python</HEAD2>
<HEAD3>GENERATE A SAMPLE DATASET</HEAD3>
<PY>
# ============================================================
# MULTIVARIATE LINEAR REGRESSION USING A NEURAL NETWORK
#
# Model: y = A x + b
#
# p input nodes
# q output nodes
# No hidden layer
# No ReLU or other nonlinear activation
# Linear output layer with bias
#
# Backpropagation and gradient descent are performed
# automatically by Keras.
#
# Install:
# pip install tensorflow numpy
# ============================================================

import numpy as np
import tensorflow as tf


np.random.seed(42)
tf.random.set_seed(42)

n = 1000       # Number of observations
p = 3          # Number of input variables
q = 2          # Number of output variables

# Generate input data: n observations, p variables
X = np.random.randn(n, p)

# Specify true A and b, just for generating the example data.
# A_true has dimensions q x p.
# b_true has dimensions q.

A_true = np.array([
    [2.0, -1.0,  0.5],
    [1.0,  3.0, -2.0]
])

b_true = np.array([4.0, -2.0])

# Generate output data.
# Each row of Y is one q-dimensional response vector.

Y = X @ A_true.T + b_true

# Add some random noise.
Y += 0.1 * np.random.randn(n, q)


# ------------------------------------------------------------
# 2. CHECK DATA DIMENSIONS
# ------------------------------------------------------------

print("Input matrix X:", X.shape)
print("Output matrix Y:", Y.shape)

assert X.ndim == 2
assert Y.ndim == 2
assert X.shape[0] == Y.shape[0]

p = X.shape[1]
q = Y.shape[1]
</PY>
<HEAD3>DEFINE THE NEURAL NETWORK</HEAD3>
<PY>
# There is exactly ONE Dense layer.
#
# It has q neurons, each receiving all p inputs.
#
# activation='linear' means NO nonlinear activation.
#
# use_bias=True introduces the vector b.

model = tf.keras.Sequential([
    tf.keras.layers.Input(shape=(p,)),
    tf.keras.layers.Dense(
        q,
        activation='linear',
        use_bias=True
    )
])

# Display the architecture.

model.summary()

</PY>
<HEAD3>COMPILE THE NETWORK</HEAD3>
<PY>
# Mean squared error is the loss function.
#
# SGD = Stochastic Gradient Descent.
#
# Keras automatically calculates all gradients
# using backpropagation.

optimizer = tf.keras.optimizers.SGD(
    learning_rate=0.01
)

model.compile(
    optimizer=optimizer,
    loss='mean_squared_error'
)
</PY>
<HEAD3>TRAIN THE NETWORK</HEAD3>
<PY>
# Keras performs:
#   Forward propagation
#   Loss calculation
#   Backpropagation
#   Gradient descent updates
#
# batch_size = 32 means that each update uses 32 observations.
#
# epochs = 500 means that the entire dataset is passed
# through the network 500 times.

history = model.fit(
    X,
    Y,
    epochs=500,
    batch_size=32,
    verbose=0
)

</PY>
<HEAD3>EXTRACT THE ESTIMATED A AND b</HEAD3>
<PY>
# Keras stores the Dense-layer kernel as a p x q matrix.
# Its transpose is our estimated A (q x p).

kernel, bias = model.layers[-1].get_weights()

A_hat = kernel.T
b_hat = bias

print("\nTRUE A:")
print(A_true)

print("\nESTIMATED A:")
print(A_hat)

print("\nTRUE b:")
print(b_true)

print("\nESTIMATED b:")
print(b_hat)

</PY>
<HEAD3>Predictions</HEAD3>
<PY>
Y_pred = model.predict(X, verbose=0)

print("\nFIRST FIVE OBSERVED OUTPUTS:")
print(Y[:5])

print("\nFIRST FIVE PREDICTED OUTPUTS:")
print(Y_pred[:5])

</PY>
<HEAD3>Diagnostics</HEAD3>
<PY>
# ------------------------------------------------------------
# 8. PLOT THE LOSS DURING TRAINING
# ------------------------------------------------------------

import matplotlib.pyplot as plt

plt.figure(figsize=(8, 5))

plt.plot(history.history['loss'])

plt.xlabel("Epoch")
plt.ylabel("Mean Squared Error")
plt.title("Training Loss")
plt.grid(alpha=0.3)

plt.show()


# ------------------------------------------------------------
# 9. CALCULATE FINAL MEAN SQUARED ERROR
# ------------------------------------------------------------

mse = np.mean((Y - Y_pred)**2)

print("\nFINAL MEAN SQUARED ERROR:", mse)


# ============================================================
# END OF PROGRAM
# ============================================================
</PY>
<HEAD2>R</HEAD2>
<R>

# ============================================================
# MATRIX REGRESSION USING A NEURAL NETWORK IN R
#
# Model: y = A x + b
#
# p input nodes, q output nodes
# No hidden layer; no nonlinear activation.
# Keras performs backpropagation and gradient descent.
# ============================================================

# Install once if necessary:
# install.packages("keras3")
# library(keras3)
#
# If the required Keras backend is not installed, follow
# the keras3 installation instructions for your system.

library(keras3)


</R><HEAD3> Generate artificial data</HEAD3><R>


set.seed(42)

n = 1000       # Number of observations
p = 3          # Number of input variables
q = 2          # Number of output variables

# Each row of X is one observation
X = matrix(rnorm(n * p), nrow = n, ncol = p)

# True parameter matrix and bias vector
A_true = matrix(
  c(2, -1, 0.5,
    1,  3, -2),
  nrow = q, byrow = TRUE
)

b_true = c(4, -2)

# Generate Y = X A' + b
Y = X %*% t(A_true) +
     matrix(b_true, nrow = n, ncol = q, byrow = TRUE)

# Add a little random noise
Y = Y + matrix(rnorm(n * q, sd = 0.1), nrow = n)



</R><HEAD3> Define the neural network</HEAD3><R>


model = keras_model_sequential() |>
  layer_dense(
    units = q,
    activation = "linear",
    use_bias = TRUE,
    input_shape = c(p)
  )

# Notice:
 There is only one Dense layer.
 It has q output nodes.
 Its activation is linear.
 It includes a bias.
#
# Therefore this network represents Y = X W + b,
# where W is a p x q matrix.
#
# In our mathematical notation, A = t(W).



</R><HEAD3> Compile the model</HEAD3><R>


model |> compile(
  optimizer = optimizer_sgd(learning_rate = 0.01),
  loss = "mean_squared_error"
)



</R><HEAD3> Train the network</HEAD3><R>


history = model |> fit(
  x = X,
  y = Y,
  epochs = 500,
  batch_size = 32,
  verbose = 0
)

# batch_size = 32 means mini-batch gradient descent.
# For full-batch gradient descent, use batch_size = n.



</R><HEAD3> Extract the estimated parameters</HEAD3><R>


weights = model |> get_weights()

# First element is the p x q weight matrix
# Second element is the q-dimensional bias vector

W_hat = weights[[1]]
b_hat = as.vector(weights[[2]])

# Convert to our mathematical convention:
# y = A x + b, with A of dimension q x p

A_hat = t(W_hat)



</R><HEAD3> Display the results</HEAD3><R>


cat("\nTrue A:\n")
print(A_true)

cat("\nEstimated A:\n")
print(A_hat)

cat("\nTrue b:\n")
print(b_true)

cat("\nEstimated b:\n")
print(b_hat)



</R><HEAD3> Predictions and mean squared error</HEAD3><R>


Y_pred = predict(model, X)

final_mse = mean((Y - Y_pred)^2)

cat("\nFinal mean squared error:\n")
print(final_mse)



</R><HEAD3> Plot the training loss</HEAD3><R>


plot(
  history$metrics$loss,
  type = "l",
  xlab = "Epoch",
  ylab = "Mean squared error",
  main = "Training loss"
)

</R>
<COMMENT>
Local variables:
  cust-comp-comm: "dobookpage"
End:
</COMMENT>
</NOTE>@}
