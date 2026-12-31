
@{<NOTE>
<TITLE>Logistic and Probit regression</TITLE>
<HEAD1>Logistic and Probit regression</HEAD1>
<HEAD2>Python</HEAD2>
<PY>


import numpy as np
import pandas as pd
import statsmodels.api as sm


</PY><HEAD3> Generate an illustrative dataset</HEAD3><PY>


np.random.seed(123)

n = 500

Age = np.random.uniform(20, 75, n)
BMI = np.random.uniform(18, 40, n)

# Generate the probability using a probit model
z = -4.5 + 0.035*Age + 0.09*BMI

from scipy.stats import norm

prob = norm.cdf(z)

# Generate binary observations
Hypertension = np.random.binomial(1, prob, n)

# Create the data frame
df = pd.DataFrame({
    'Hypertension': Hypertension,
    'Age': Age,
    'BMI': BMI
})

print(df.head())


</PY><HEAD3> Specify dependent and independent variables</HEAD3><PY>


X = df[['Age', 'BMI']]
X = sm.add_constant(X)

y = df['Hypertension']


</PY><HEAD3> Estimate probit regression</HEAD3><PY>


probit_model = sm.Probit(y, X)
probit_result = probit_model.fit()

# Display estimation results
print(probit_result.summary())


</PY><HEAD3> Calculate marginal effects</HEAD3><PY>


marginal_effects = probit_result.get_margeff()

print("\nMarginal Effects:")
print(marginal_effects.summary())


</PY><HEAD3> Obtain predicted probabilities</HEAD3><PY>


df['Predicted_Probability'] = probit_result.predict(X)

print("\nFirst few predicted probabilities:")
print(df[['Hypertension',
          'Predicted_Probability']].head())

</PY>

<HEAD3>For logistic regression</HEAD3>
<PY>
probit_model = sm.Probit(y, X)
probit_result = probit_model.fit()

</PY>
<HEAD2>R</HEAD2>
<R>


</R><HEAD3> Generate an illustrative dataset</HEAD3><R>


set.seed(123)

n = 500

Age = runif(n, 20, 75)
BMI = runif(n, 18, 40)

# Generate probabilities using a probit model

z = -4.5 + 0.035*Age + 0.09*BMI

prob = pnorm(z)

# Generate binary observations

Hypertension = rbinom(n, 1, prob)

# Create data frame

df = data.frame(
  Hypertension = Hypertension,
  Age = Age,
  BMI = BMI
)

head(df)


</R><HEAD3> Estimate probit regression</HEAD3><R>


probit_model = glm(
  Hypertension ~ Age + BMI,
  data = df,
  family = binomial(link = "probit")
)

# Display results

summary(probit_model)


</R><HEAD3> Calculate marginal effects</HEAD3><R>


# Marginal effects at the sample means

mean_age = mean(df$Age)
mean_bmi = mean(df$BMI)

z_mean = coef(probit_model)[1] +
          coef(probit_model)[2]*mean_age +
          coef(probit_model)[3]*mean_bmi

density_mean = dnorm(z_mean)

ME_age = coef(probit_model)[2] * density_mean
ME_bmi = coef(probit_model)[3] * density_mean

cat("\nMarginal effects at means:\n")
cat("Age:", ME_age, "\n")
cat("BMI:", ME_bmi, "\n")


</R><HEAD3> Predicted probabilities</HEAD3><R>


df$Predicted_Probability = predict(
  probit_model,
  type = "response"
)

head(df[, c("Hypertension", "Predicted_Probability")])
</R>
<HEAD3>For logistic regression</HEAD3>                            
To switch to logistic just change ~link = "probit"~ to ~link = "logit"~.

<COMMENT>
Local variables:
  cust-comp-comm: "dobookpage"
End:
</COMMENT>
</NOTE>@}
