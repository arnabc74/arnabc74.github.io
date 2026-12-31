@{<NOTE>
<M>\newcommand{\calA}{\mathcal A}
\newcommand{\calB}{\mathcal B}
\newcommand{\t}[1]{^{(#1)}}
\newcommand{\ldie}{\ell_{die}}
\newcommand{\ello}{\ell_{observed}}
\newcommand{\hello}{\hat\ell_{observed}}
\newcommand{\ellc}{\ell_{complete}}
\newcommand{\v}[1]{\boldsymbol{#1}}
</M>
<TITLE>Project 1: EM algorithm for language translation</TITLE>
<HEAD1>Project 1: EM algorithm for language translation</HEAD1>
Here we shall deal with two languages <M>\calA</M>
and <M>\calB.</M> We already know <M>\calA.</M>,
while <M>\calB</M> is a new language.  We want to build a system
that will create a <TERM>stochastic dictionary</TERM> from <M>\calA</M>
to <M>\calB</M>  based on
a <TERM>parallel corpus</TERM>. Let us understand these two
terms.

A <TERM>stochastic dictionary</TERM> gives for each 
word in <M>\calA</M> all the possible translations in <M>\calB,</M> along
with probabilities (denoting how commonly the translations are
used).



A <TERM>parallel corpus</TERM> is a set of sentences
in <M>\calA</M> and their translations in <M>\calB.</M>
If <M>\calA</M> is English and <M>\calB</M> is Bengali a pair of
sentences could be
<UL>
<LI>("I love you very much","@}Ami tomAke bhISaN bhAlobAsi.@{)"</LI>
<LI>("I also love my country","@}Ami AmAr deshkeo bhAlobAsi.@{)"</LI>
<LI>("I do not love selfish people","@}Ami swArthapar mAnuSder
bhAlobAsi nA.@{)"</LI>
</UL>

<HEAD2>The basic idea</HEAD2>
Let's see how we may construct a stochastic dictionary from the
parallel corpus above.  Just by looking at these
sentences you can see that the words "I" and "love" occur in all
the first three English sentences, and the words "@}Ami@{" and
"@}bhAlobAsi@{" occur in the corresponding Bengali sentences. So
possibly these two pairs of words mean the same thing.


This is captured in the following  dictionary:
<UL>
<LI>"I" <M>\to</M>  {"@}Ami@{":0.5, "@}bhAlobAsi@{":0.5}.</LI>
<LI>"love" <M>\to</M>  {"@}Ami@{":0.5, "@}bhAlobAsi@{":0.5}.</LI>
</UL>
Of course, as you encounter more paired sentences like
<UL>
<LI>("I am hungry", @}Ami xudhAr+ta@{)</LI>
<LI>("Chirst said, 'Love all'", "@}khrISTa balechhen, 'sabAike bhAlobAso@{")</LI>
<LI>("The tennis umpire  shouted, 'Love all'", "@}Teniser AmpAyAr
h,nAklen, 'sabAi shUnya@{")</LI>
</UL>
your stochastic dictionary will eventually update to something
like:
<UL>
<LI>"I" <M>\to</M>  {"@}Ami@{":1}.</LI>
<LI>"love" <M>\to</M>  {"@}bhAlobAso@{":0.49,
"@}bhAlobAsi@{":0.49, @}shUnya@{:0.02}.</LI>
</UL>


 IBM used the <TERM>EM algorithm</TERM> to implement this intuitive approach
in a computer. Let us take a quick look at this algorithm before
proceeding further.

<HEAD2>The EM algorithm</HEAD2>
Consider this die:
<CIMG web="die.png"></CIMG>
Here the probabilities of the different faces are all known
functions of a single unknown parameter. We want to estimate that
parameter.

We roll the die 8 times to get  2, 6, 1, 6, 5, 3, 1, 6.

Then we can use maximum likelihood estimation to
estimate <M>\theta </M> by maximising the
likelihood, <M>L_{\small die}(\theta),</M> or, equivalently, the log-likelihood, <M>\ell_{\small die}(\theta).</M>
<MULTILINE>
L_{\small die}(\theta) & = & p_1(\theta)^2 p_2(\theta) p_3(\theta)^1
p_4(\theta)^0p_5(\theta)^1p_6(\theta)^3\\
\ell_{\small die}(\theta) & = & 2 \log(p_1(\theta))+  \cdots + 3
\log(p_6(\theta)).
</MULTILINE>
Now suppose our vision is blurred, and we can only see the
parities. 
In other words, the die has now been flattened into a coin.
<CIMG web="die2coin.png"/>
<TABLE>
<TR><TH>Was</TH> <TD> 2 </TD><TD> 6 </TD><TD> 1 </TD><TD> 6 </TD><TD> 5 </TD><TD> 3 </TD><TD> 1 </TD><TD> 6</TD></TR>
<TR><TH>Becomes</TH> <TD> ev </TD><TD> ev </TD><TD> od </TD><TD> ev </TD><TD> od </TD><TD> od </TD><TD> od </TD><TD> ev
</TD></TR>
</TABLE>
Can we estimate <M>\theta </M> now?

You can of course maximise the new log-likelihood:
<MULTILINE>
\ell_{\small coin}(\theta) & = & 5
\log(p_1(\theta)+p_3(\theta)+p_5(\theta))+\\
& & \quad 3
\log(p_2(\theta)+p_4(\theta)+p_6(\theta))
</MULTILINE>
But a sum inside a log is difficult to manipulate
analytically. So, instead we may use a different strategy called
the EM algorithm. It is an iterative algorithm that will
update <M>\theta </M> step by step. We shall start with an
initial guess <M>\theta_0.</M> Using this we shall compute
<D>
E(\ldie(\theta)|{\mathrm data}),
</D>
and maximise that. The maximising <M>\theta</M> will be
called <M>\theta_1,</M> and we shall proceed like this.

Let us compute this conditional
expectation. In <M>\ldie(\theta)</M> we need the frequency of
occurence of each face. So we shall need to find conditional
expectations of these face-frequencies given the
parity-frequencies. As an example, let us
find <M>E(X_6|n_{even}).</M> It is
<D>
[[p_6(\theta_0)][p_2(\theta_0)+p_4(\theta_0)+p_6(\theta_0)]]\times n_{even}.
</D>
Indeed, it is a remarkable fact that the EM algorithm will
eventually converge to the maximiser
of <M>\ell_{coin}(\theta).</M> If the <M>p_i(\cdot)</M>'s are not
too complicated, then direct maximisation
of <M>\ell_{coin}(\theta)</M> is probably easier. But for more
complicated examples (like the stochastic dictionary problem),
the EM algorithm is much easier to implement.

<HEAD2>Back to stochastic dictionary</HEAD2>
Every application of the EM algorithm follows this die-to-coin
idea: you have a full random experiment for which MLE is
easy. But part of the outcome has been suppressed. In general, we
use the terms <M>\ellc(\cdot)</M> and <M>\ello(\cdot)</M>
instead of <M>\ldie(\cdot)</M> and <M>\ell_{coin}(\cdot),</M> respectively.

So we visualise the parallel corpus as a partly-suppressed
outcome of a random experiment.

<HEAD3>The random experiment</HEAD3>
Every random experiment starts with some specified numbers (like
number of tosses to be performed, probability of head of the cin
to be tossed). It ends with some random outcome. Some of the
fixed numbers may also be published (like number of tosses performed).

In our case the fixed things are:
<UL><LI>Complete vocabulary (a list of all possible words)
for <M>\calA.</M> (published)</LI>
<LI>Complete vocabulary for <M>\calB.</M> (published)</LI>
<LI>A
stochastic <M>\calA</M>-to-<M>\calB</M> dictionary (to be estimated).
</LI>
<LI>A list of sentences in <M>\calA</M> (published).</LI>
<LI>For each of these sentences, the number of
words in the corresponding sentence in <M>\calB</M> (published).
</LI></UL>
With these inputs the random experiment proceeds to translate
the <M>\calA</M> sentence to a <M>\calB</M> sentence. Each
sentence is translated independently of the rest. Each position
of the translated sentence is filled in an iid fashion as follows:
<OL>
<LI>One position of the <M>\calA</M> sentence or NULL is picked
uniformly. This will be called the <TERM>source</TERM> for that position.
</LI>
<LI>A <M>\calB</M> word is obtained according to the entry of the
stochastic dictionary of the <M>\calA</M> word in the chosen
position (or NULL).
</LI>
</OL>
Here is what is published:
<UL>
<LI>The generated <M>\calB</M> sentences.</LI>
<LI>The sources of all the words in them.</LI>
</UL>
This is the complete version (like the die in our toy
example). Now part of the output is suppressed. The part to be
suppressed are the sources.

<HEAD2>Notation</HEAD2>
Let our parallel corpus be denoted by
<D>
(A\t1,B\t1),...,(A\t K,B\t K).
</D>
Let <M>A\t k</M> be <M>(a\t k_1,...,a\t k_{m_k}).</M> Let <M>B\t
i</M> have length <M>n_i.</M> Let the vocabularies
for <M>\calA</M> and <M>\calB</M> be of length <M>M</M>
and <M>N,</M> respectively.

Let the stochastic dictionary entry for a word <M>a</M>
in <M>\calA</M> assign probability <M>\theta(a,b)</M> to a
word <M>b</M> in <M>\calB.</M>

<HEAD2>Writing the complete log-likelihood</HEAD2>
Recall that we are processing each position of the <M>\calB</M>
sentences independently. So each such position will contribute a
factor to the final likelihood. The contribution of the <M>j</M>-th position
in the <M>k</M>-th <M>\calB</M> sentence is:
<D>
[[1][m_k+1]] \theta(a\t k_{S\t k_j},b\t k_j),
</D>
where <M>S\t k_j</M> is the source for the <M>j</M>-th position
in the <M>k</M>-th <M>\calB</M> sentence.

So
<D>\ellc(\v \theta) = \sum_{k=1}^K\sum_{j=1}^{n_k}
[#[-\log(m_k+1)+\log \theta(a\t k_{S\t k_j},b\t k_j)]#].
</D>
Now the conditional expectation
of <M>\log \theta(a\t k_{S\t k_j},b\t k_j)</M>
is just
<D>
\sum_{i=1}^{m\t k}\log \theta(a\t k_{i},b\t k_j)P(S\t k_j=i|\mathrm{data}),
</D>
where
<D>
P(S\t k_j=i|\mathrm{data}) = [[ \theta({a\t k_i}, b\t k_j) ][
\sum_{r=0}^{m\t k}  \theta({a\t k_r}, b\t k_j)]]
\text{ for } i=0,1,...,m\t k.
</D>
This diagram will help you to understand the formula above:
<CIMG web="bayes.png"></CIMG>

So the conditional expectation of the log-likelihood is
<MULTILINE>
\sum_{i=1}^{m\t k}\log \theta(a\t k_{i},b\t k_j)P(S\t
k_j=i|\mathrm{data})
& = & \sum_{a\in\calA}\sum_{b\in\calB} \log( \theta(a\t k_i,b\t
k_j) t(a,b),
</MULTILINE>
where
<MULTILINE>
t(a,b)
& = &  \sum_{k=1}^K N_k(a,b),
</MULTILINE>
where
<D>
N_k(a,b) = <CASES>[[\theta_0(a,b)][\sum_{i=0}^{m_k} \theta_0(a\t k_i,b)]]<IF>a\in A\t k\text{ and } b\in B\t
k</IF>
0<ELSE/>
</CASES>
</D>
In the M-step we maximise this wrt <M>\theta(a,b)</M>'s subject
to <M>\forall a\in\calA~~\sum_{b\in\calB} \theta(a,b) = 1.</M>

Using Lagrange multiplier method, we get
<D>
\theta_1(a,b) = [[t(a,b)][\sum_{b'\in\calB} t(a,b')]].
</D>
<COMMENT>
Local variables:
  cust-comp-comm: "dobookpage"
End:
</COMMENT>
</NOTE>@}
