
@{<NOTE>
<TITLE>Bootstrapping</TITLE>
<HEAD1>Bootstrapping</HEAD1>
In the modern age, we all know about generative AI. A generative
AI system is trained with, say, lots of pictures of cats. Then
you ask the system to genererate a new picture of cat, and it
produces a convincing result. The system somehow reuses the
information from the existing cat images, but its output is
indeed a new image, not one of the existing images used to train it. 

<TERM>Bootstrapping</TERM> is a primitive version of the same
idea. Think of it as a blaclbox: You give it a random sample from
some unknown distribution
and the system produces "fresh" random
samples from the same distribution.

The underlying principle is similar to that used in modern
generative AI: learn the distribution, and then generate fresh
random sample from what you have learned.

We use ECDF in the learning part. Recall that
if <M>X_1,...,X_n</M> is a random sample from some distribution
with CDF <M>F(x),</M> then the ECDF is the function
<Q>
<M>\hat F_n(x) = </M>proportion of <M>X_i</M>'s <M>\leq x.</M>
</Q>
It turns out that for large <M>n</M>, the (unknown)
function <M>F(x)</M> and the known function <M>\hat F_n(x)</M>
are surprisingly close together.

<EXM>
Generate a random sample of size 500 from <M>N(2,3^2)</M> and
plot <M>F(x)</M> and <M>\hat F_n(x)</M> on top of each
other.<SOLN/>
<CIMG web="gc1.png"></CIMG>
</EXM>
<COMMENT>
png("image/gc1.png")
data = rnorm(500,2,3)
curve(pnorm(x,2,3), xlim=c(-7,11),lwd=2,xlab="x",ylab="CDF & ECDF")
plot(ecdf(data),add=T,cex=0.3,col='red')
dev.off()
</COMMENT>

So <M>\hat F_n(x)</M> is what the system "learns"
about <M>F(x).</M> This is the first step. The second step is to
generate fresh random sample from <M>\hat F_n(x).</M>
Since <M>\hat F_n(x)</M> is just a step function with the jumps
at <M>X_i</M>'s and the amount of jumps equals
<Q><M>[[1n]]\times</M>the number
of <M>X_i</M>'s with that value,</Q>
hence generating fresh sample from <M>\hat F_n(x)</M> is the same
as drawing a resample SRSWR from the original sample.

<EXM>
Given a random sample <CODE>orig</CODE> write down R code
to generate 10 random samples of the same size from the same
distribution using bootstrapping.<SOLN/>
<R>
for(i=1:100) {
  print(sample(orig,rep=T))
}
</R>
</EXM>

<EXM>
Given a random sample <CODE>orig</CODE> write down R code
to estimate standard error of sample median using 500 bootstrap resamples.<SOLN/>
<R>
med = numeric(500)
for(i=1:500) {
  med[i] = median(sample(orig,rep=T))
}
print(sd(med))
</R>
</EXM>



<COMMENT>
Local variables:
  cust-comp-comm: "dobookpage"
End:
</COMMENT>
</NOTE>@}
