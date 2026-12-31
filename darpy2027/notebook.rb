@{<NOTE>
<TITLE>Notebooks</TITLE>
<HEAD1>Notebooks</HEAD1>
<HEAD2>The concept</HEAD2>
Here is a program:
<PRE>
sum = 0
for(i in 1:100) {
   sum = sum + x[i];
}
avg = sum/100;
</PRE>
These lines are instructions for the computer. To a lay person this looks like gibberish.
In the very old days that was hardly a problem, as no lay person
back then ever wanted to <I>read</I>
a program.

But as computers became more popular,
even lay people  had to read programs. So codes needed to be  more human friendly. The
first step to achieve this was to add comments:
<PRE>
<RED># Compute average of 100 numbers x[1],...,x[100]</RED>
sum = 0
for(i in 1:100) {
   sum = sum + x[i];
}
avg = sum/100;
</PRE>
So now we have two descriptions: the comments for the human
readers, and the actual code
for the computer. Now there arose the question of their being compatible. For instance,
was the comment updated when after debugging a piece of code?

To keep an eye on what various parts of the code is actually
doing, people wanted local outputs to be embedded
in the comment:
<PRE>
<RED># Compute average of 100 numbers x[1],...,x[100]</RED>
sum = 0
for(i in 1:100) {
   sum = sum + x[i];
}
avg = sum/100;
print(avg)
<RED>#Output:</RED> <BLUE>238.98</BLUE>
</PRE>
This blue part of the comment is to be generated automatically by actually
running the code.

So now the  programmer has to write three things:
<UL>
<LI>Write the code in chunks.</LI>
<LI>Write human readable comments between the chunks.</LI>
<LI>Insert suitable output statements in each chunk.</LI>
</UL>
The file where these three things are done is called
the <TERM>source file</TERM>.

The process of turning this into a human-readable commented version, where
the program is run and the gaps in the comment are filled in
automatically, is called <TERM>rendering</TERM>. The outcome of
rendering is a html or pdf or MS Word document. The comments may
include formatted text (bold, italics etc), images, links etc.

Everytime you change the source file, you have to
render it afresh to update the human readable document.

Then people got more ambitious. They did not want to have two
different documents. They wanted the human readable document to
be dynamic. Of course, it is not possible with pdf or MS Word. But it is
possible with html. You open the document in a browser, and see
the comments, code snippets and the embedded automatic
outputs. But now you can edit the comments and the code snippets
and the embedded outputs automatically change without your having
to render. You even add fresh comments and/or code. Such a dynamic human readable document is called a
<TERM>notebook</TERM>. 

<HEAD2>Quarto</HEAD2>
Quarto is a publishing system that combines static elements
(e.g., text, images, links) and dynamic elements (generated
programmatically). Now the static aspect of Quarto is based on R,
and so if you want to use Python, you need to do some extra preparation.
The dynamic aspect of Quarto on the other hand is based on
Python, and so in order to use R there you need to some extra
work. 

<HEAD3>Static rendering with R</HEAD3>
This is the simplest case. Here is a typical source file:
<PRE>
---
title: "A simple Quarto example"
---
## A heading

Here is a little R code:
```{r}
cat("It works!")
```
This is a link: [Google](https://www.google.com).

And here is an image ![A picture](image/jup2.png)

And some graphics output:

```{r}
plot(1:90)
```
You can use evaluate R expressions like `{r} 2+sum(1:5)`. The
space after the `{r}` is important.
</PRE>
To render it you will need to install Quarto in your system. Also
you need to install the R package RMarkdown.


You render it to pdf like this:
<PRE>
quarto render myfile.qmd --to pdf
</PRE>
You render it to pdf like this:
<PRE>
quarto render myfile.qmd --to html
</PRE>

<HEAD3>Static rendering with Python</HEAD3>
If you want to use Python, then you shall also need to install
the R package <CODE>reticulate</CODE>. You can freely mix R and
Python in the source file.


Also IRkernel in R and
jupyter-client in pip. Then IRkernel::installspec() can let
jupyter know about R.

<HEAD3>Dynamic rendering with Python</HEAD3>
To turn a qmd file into a notebook, you have to specify
the <TERM>kernel</TERM>, i.e., the program which will run the
code chunks to produce output dynamically. We shall first show
the Python kernel case.

Here is a source file:

<PRE>
---
title: "A simple Quarto example"
jupyter: python3
---
## A heading

Here is a little Python  code:
```{python}
import matplotlib.pyplot as plt
print("It works!")
```
This is a link: [Google](https://www.google.com).

And here is an image ![A picture](image/jup2.png)

And some graphics output:

```{python}
plt.plot([1,4,5,2])
```
You can use evaluate Python  expressions like `{python} 2+sum(range(5))`. The
space after the `{python}` is important.
</PRE>
Now render it as
<PRE>
quarto render myfile.qmd --to ipynb
</PRE>
Finally open it locally as
<PRE>
jupyter notebook
</PRE>
and click on the generated ipynb file.

<HEAD3>Dynamic rendering with R</HEAD3>
As I have already mentioned, dynamic rendering works most easily
for Python. Do use R, you need to
install <CODE>jupyter-client</CODE> in your system and
the <CODE>IRkernel</CODE> package in R. Then inside R you run:
<CODE>
IRkernel::installspec()
</CODE>
This connects to <CODE>jupyter-client</CODE> and lets jupyter
know about the IRkernel. All this is to be done only once.

Here is a source file:
<PRE>
---
title: "A simple Quarto example"
jupyter: <RED>ir</RED>
---
## A heading

Here is a little R code:
```{r}
cat("It works!")
```
This is a link: [Google](https://www.google.com).

And here is an image ![A picture](image/jup2.png)

And some graphics output:

```{r}
plot(1:90)
```
You can use evaluate R expressions like `{r} 2+sum(1:5)`. The
space after the `{r}` is important.
</PRE>
Now proceed with the rendering as for Python.

<COMMENT>
Local variables:
  cust-comp-comm: "dobookpage"
End:
</COMMENT>
</NOTE>@}
