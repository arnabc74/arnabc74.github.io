
@{<NOTE>
<TITLE>Monte Carlo techniques</TITLE>
<HEAD1>Monte Carlo techniques</HEAD1>
A computer is a deterministic machine. Yet it can produce
(pseudo)-random numbers. We shall not go into the "pseudo" part
here. 

<HEAD2>Generating random numbers</HEAD2>
<HEAD3>Python</HEAD3>
We shall always start with these. 
<PY>
import numpy as np

rng = np.random.default_rng(seed=12345)
</PY>

<PY>
x = rng.choice(population, sampleSize,replace = TRUE, prob = probs)
x = rng.binomial(n=10, p=0.4, size=1000)
x = rng.poisson(lam=4, size=1000)
x = rng.geometric(p=0.3, size=1000) #number of trials until first success
x = rng.uniform(low=0, high=1, size=1000)
x = rng.normal(loc=0, scale=1, size=1000) #scale is sd
x = rng.exponential(scale=1, size=1000) #scale = mean = 1/rate
x = rng.gamma(shape=2, scale=2, size=1000)
x = rng.beta(a=2, b=5, size=1000)
x = rng.chisquare(df=5, size=1000)
x = rng.standard_t(df=5, size=1000)
</PY>

<HEAD3>R</HEAD3>


<R>
set.seed(12345)
x = sample(...)
x = rbinom(1000, size = 1, prob = 0.4)
x = rbinom(1000, size = 10, prob = 0.3)
x = rpois(1000, lambda = 4)
x = rgeom(1000, prob = 0.3) + 1,
x = runif(1000, min = 0, max = 1)
x = rnorm(1000, mean = 0, sd = 1)
x = rexp(1000, rate = 1)
x = rgamma(1000, shape = 2, scale = 2)
x = rbeta(1000, shape1 = 2, shape2 = 5)
x = rchisq(1000, df = 5)
x = rt(1000, df = 5)
</R>

<HEAD2>Plotting barplot or histogram</HEAD2>
<HEAD3>Python</HEAD3>
<PY>

  # ------------------------------------------------------------
  # 4. Plot bar charts / histograms and ECDFs
  # ------------------------------------------------------------

  def plot_distribution(name, x):

      is_discrete = name in discrete_distributions

      fig, axes = plt.subplots(1, 2, figsize=(11, 4))

      # --------------------------------------------------------
      # Left plot: bar chart for discrete distributions,
      #            histogram for continuous distributions
      # --------------------------------------------------------

      if is_discrete:

          values, counts = np.unique(x, return_counts=True)

          # Relative frequencies
          proportions = counts / len(x)

          axes[0].bar(
              values,
              proportions,
              width=0.8,
              edgecolor="black"
          )

          axes[0].set_xlabel("Value")
          axes[0].set_ylabel("Relative frequency")
          axes[0].set_title(name + " - Bar chart")

      else:

          axes[0].hist(
              x,
              bins=40,
              density=True,
              edgecolor="black",
              alpha=0.7
          )

          axes[0].set_xlabel("Value")
          axes[0].set_ylabel("Density")
          axes[0].set_title(name + " - Histogram")
</PY>
<HEAD3>R</HEAD3>

<R>
frequencies = table(x)
proportions = frequencies / length(x)

barplot(proportions,names.arg = names(frequencies),
  ylab = "Relative frequency")

hist(x,breaks = 40,probability = TRUE)
</R>

<HEAD2>Using <M>Unif(0,1)</M> random numbers</HEAD2>
R and Python are loaded with functions to generate random numbers
from standard distributions. But what if you have to generate
random numbers from a non-standard distribution?

It is a surprising fact that you can simulate from any
distribution starting from <M>Unif(0,1)</M> random numbers. If
the target distribution has CDF <M>F(x),</M> then you first
compute its inverse <M>F ^{-1}(x).</M> If <M>F(x)</M> happens to
be non-invertible, then work with <M>F^-(x) = \min\{t:F(t)\geq x\}.</M>

Now generate <M>U\sim Unif(0,1).</M> Then <M>F^-(U)</M> will have
CDF <M>F(x).</M>


<EXM>
Use this technique to generate random numbers with
density <M>f(x) = 2x</M> for <M>x\in[0,1]</M> (and 0 else).
</EXM>

<HEAD2>Empirical Cumulative Distribution Function</HEAD2>
<HEAD3>Python</HEAD3>
<PY>
sorted_x = np.sort(x)

ecdf_y = np.arange(1, len(x) + 1) / len(x)

axes[1].step(
    sorted_x,
    ecdf_y,
    where="post"
)

axes[1].set_xlabel("Value")
axes[1].set_ylabel("Empirical cumulative probability")
axes[1].set_title(name + " - ECDF")

axes[1].set_ylim(0, 1.02)
axes[1].grid(alpha=0.3)

plt.tight_layout()
plt.show()
</PY>



<HEAD3>R</HEAD3>
<R>
plot(ecdf(x))
</R>

<HEAD2>Sampling distribution</HEAD2>
Suppose we have a random sample <M>X_1,...,X_n</M> from some
underlying distribution. If we compute some
statiatic <M>T(X_1,...,X_n)</M> based on this random sample,
then <M>T(X_1,...,X_n)</M> is a random variable. Its distribution
is called its <TERM>sampling distribution</TERM>. In particular
its standard deviation is called the <TERM>standard error</TERM>
of <M>T.</M> Simulation is one possible way to estimate the
standard error of a statistic if the underlying distribution can
be simulated from.

<EXM>Estimate the standard error of the sample median of a
random sample of size 10 from the <M>Poi(2)</M>
distribution.<SOLN/>
<R>
vals = numeric(500)
for(i in 1:500) {
  vals[i] = median(rpois(10,lam=2))
}
print(sd(vals))
</R>
</EXM>
<COMMENT>
Local variables:
  cust-comp-comm: "dobookpage"
End:
</COMMENT>
</NOTE>@}
