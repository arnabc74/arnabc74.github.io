
@{<NOTE>
<TITLE>Introduction to R</TITLE>
<HEAD1>Introduction to R</HEAD1>
<HEAD2> Hello, R!</HEAD2>
R is a free statistical software. It has many uses including
<OL>
  <LI>performing simple calculations (like a very powerful pocket calculator)</LI>
  <LI>making plots (graphs, diagrams etc),</LI>
  <LI>analyzing data using ready-made statistical tools (<EM>e.g.</EM>, regression),</LI>
  <LI>and above all it is a powerful programming language.</LI>
</OL>
We shall acquaint ourselves with the basics of R in this tutorial.

<HEAD2> Starting R</HEAD2>
First you must have R installed in your computer. Then you'll have to do one of a number of things depending on your computer set up. The simplest technique is to turn to the guy who has worked with R in your lab, and ask for help! If no such guy is at hand, then you may try one of these.
<UL>
  <LI><B>Windows:</B> If you see an icon like R then (double) clicking on it should work.</LI>
  <LI><B>Linux/Unix:</B> Open a command window (<CODE>xterm</CODE>, say) and try typing <CODE>R</CODE>.</LI>
  <LI>Search for the path where R is installed, and navigate to its <CODE>bin</CODE> folder. Then run the appropriate executible file in it.</LI>
</UL>
If everything goes well, you should see something like this.

<R>R version 2.13.0 (2011-04-13)
Copyright (C) 2011 The R Foundation for Statistical Computing
ISBN 3-900051-07-0
Platform: i386-pc-mingw32/i386 (32-bit)

R is free software and comes with ABSOLUTELY NO WARRANTY.
You are welcome to redistribute it under certain conditions.
Type 'license()' or 'licence()' for distribution details.

R is a collaborative project with many contributors.
Type 'contributors()' for more information and
'citation()' on how to cite R or R packages in publications.

Type 'demo()' for some demos, 'help()' for on-line help, or
'help.start()' for an HTML browser interface to help.
Type 'q()' to quit R.

></R>

The <CODE>></CODE> is the R <EM>prompt</EM>. You have to type commands in front of this prompt and press the <KBD>Enter</KBD> key on your keyboard.

<HEAD2> Simple mathematics</HEAD2>
R may be used like a simple calculator. Type the following command in front of the prompt and hit <KBD>Enter</KBD>

<R>2 + 3
[1] 5</R>

Ignore the <CODE>[1]</CODE> in the output for the time being. We shall learn its meaning later. Now try

<R>2 / 3</R>

What about the following? Wait! Don't type these all over again. Just hit the <KBD>[Up]</KBD> key of your keyboard to <EM>replay</EM> the last line. Now use the <KBD>[Left]</KBD> and <KBD>[Right]</KBD> cursor keys and the <KBD>Delete</KBD> key to make the necessary changes.

<R>2 * 3
2 - 3</R>

<EXR>
   What does R say to the following?
  <R>2/0</R>
  Guess the result of
  <R>2/Inf</R>
  and of
  <R>Inf/Inf</R>
</EXR>

So now you know about three different types of 'numbers' that R can handle: ordinary numbers, infinities, NaN (Not a Number).

<HEAD3> Variables</HEAD3>
R can work with variables. For example

<R>x = 4</R>

assigns the value 4 to the variable <EM>x</EM>. This assignment occurs silently, so you do not see any visible effect immediately. To see the value of <EM>x</EM> type

<R>x</R>

Here is an important thing to remember: To see the value of the variable just type its name and hit <KBD>Enter</KBD>. Let us create a new variable

<R>y = -4</R>

Try the following.

<R>x + y
x - 2*y
x^2 + 1/y</R>

The caret (<CODE>^</CODE>) in the last line denotes power.

<EXR>
   What happens if you type the following?
  <R>z-2*x</R>
  and what about the next line?
  <R>X + Y #oops!</R>
</EXR>

The part of a line after <CODE>#</CODE> is called a <B>comment</B>. It is meant for <EM>U</EM>, the UseR who use R! R does not care about comments.

<EXR>
   Can you explain the effect of this?
  <R>x = 2*x</R>
</EXR>

Unlike many other languages, R allows the dot character (<CODE>.</CODE>) as part of a variable name. Thus you can write

<R>speed.light = 3e8 # 3e8 means 3 times 10 to the power 8</R>

<HEAD3> Standard functions</HEAD3>
R knows most of the standard functions.

<EXR>
   Try
  <R>x=1
sin(x)
cos(0)
sin(pi) #pi is a built-in constant
tan(pi/2)</R>
</EXR>

<EXR>
   While you are in the mood of using R as a calculator you may also try
  <R>exp(1)
log(3)
log(-3)
log(0)
log(x-y)</R>
  Can you guess the base of the logarithm?
</EXR>

<HEAD2> Getting help</HEAD2>
R has many many features and it is impossible to keep all its nuances in one's head. So R has an efficient online help system. The next exercise introduces you to this.

<EXR>
   Suppose that you desperately need logarithm to the base 10. You want to know if R has a ready-made function to compute that. So type
  <R>?log</R>
  A new window (the help window) will pop up. Do you find what you need?
</EXR>

Always look up the help of anything that does not seem clear. The technique is to type a question mark followed by the name of the thing you are interested in. All words written like <U><CODE>this</CODE></U> in this tutorial have online help. Sometimes, you may not know the exact name of the function that you are interested in. Then you can try the <U><CODE>help.search</CODE></U> function.

<R>help.search("sin")</R>

It has a simple abbreviation:

<R>??sin</R>

<EXR>
   Can R compute the Gamma function? As your first effort try
  <R>Gamma(2) #oops!</R>
  Apparently this is not the Gamma function you are looking for. So try
  <R>help.search("Gamma")</R>
  This will list all the topics that involve Gamma. After some deliberation you can see that "Special Functions of Mathematics" matches your need most closely. So type
  <R>?Special</R>
  Got the information you needed?
</EXR>

Searching for functions with names known only approximately is often frustrating. Usually it is easier to google the internet than perform <U><CODE>help.search</CODE></U>!

<HEAD2> Vectors</HEAD2>
So far R appears to be little more than a sophisticated calculator. But unlike most calculators it can handle <B>vectors</B>, which are basically lists of numbers.

<R>x = c(1,2,4,56)
x</R>

The <U><CODE>c</CODE></U> function is for concatenating numbers (or variables) into vectors.

<EXR>
   Try
  <R>x = 1:3
y = c(x,c(-1,5),x)
length(x) #length is an inbuilt function
length(y)</R>
</EXR>

There are useful methods to create long vectors whose elements are in arithmetic progression:

<R>x = 1:20
4:-10</R>

<EXR>
   What do you think is the result of the following?
  <R>n = 10
1:n+1</R>
</EXR>

If the common difference is not 1 or -1 then we can use the <U><CODE>seq</CODE></U> function

<R>y=seq(2,5,0.3)
y</R>

<EXR>
   Try the following
  <R>1:100</R>
  Do you see the meaning of the numbers inside the square brackets?
</EXR>

<EXR>
   How to create the following vector in R without typing out the entire list?
  1, 1.1, 1.2, ... 1.9, 2, 2, 1.9, 1.8, ... 1.1, 1
</EXR>

The <U><CODE>rep</CODE></U> function is another useful thing to know:

<R>rep(1,10) #a vector of 1's having length 10
rep(1:3,10) #1,2,3, 1,2,3, 1,2,3,...ten times</R>

<HEAD3> Working with vectors</HEAD3>
Now that we know how to create vectors in R, it is time to use them. There are basically three different types of functions to handle vectors.
<OL>
  <LI>those that work entrywise</LI>
  <LI>those that summarize a vector into a few numbers (like summing all the numbers)</LI>
  <LI>others</LI>
</OL>

<HEAD4> Entrywise operation on vectors</HEAD4>
Most operations that work with numbers act entrywise when applied to vectors. Try these.

<R>x = 1:5
x^2
x+1
2*x
sin(x)
exp(sqrt(x))</R>

It is very easy to add/subtract/multiply/divide two vectors entry by entry.

<R>x = c(1,2,-3,0)
y = c(0,3,4,0)
x+y
x*y
x/y
2*x-3*y</R>

<HEAD4> Summarizing a vector</HEAD4>
Next we meet some functions that summarizes a vector into one or two numbers. Try the following.

<R>val = c(2,1,-4,4,56,-4,2)
sum(val)
mean(val)
min(val)
max(val)
range(val)
summary(val)</R>

<EXR>
   Guess the outcome of
  <R>val = c(2,3,2,2,4,5,2,5)
which.min(val)
which.max(val)</R>
  Check your guess with the online help.
</EXR>

<HEAD3> Extracting parts of a vector</HEAD3>
If <CODE>x</CODE> is a vector of length 3 then its entries may be accessed as <CODE>x[1]</CODE>, <CODE>x[2]</CODE> and <CODE>x[3]</CODE>. Note that the counting starts from 1 and proceeds left-to-right. The quantity inside the square brackets is called the <B>subscript</B> or <B>index</B>. <EM>C/C++ and Java users beware: indexing in R starts from 1, and not from 0.</EM>

<R>x = c(2,4,-1)
x[1]
x[2]+x[3]
i = 3
x[i]
x[i-1]
x[4]</R>

It is also possible to access multiple entries of a vector by using a subscript that is itself a vector.

<R>x = 3:10
x[1:4]
x[c(2,4,1)]</R>

What is the effect of the following?

<R>x = c(10,3,4,1)
ind = c(3,2,4,1) #a permutation of 1,2,3,4
x[ind]</R>

This technique is often useful to rearrange a vector.

<EXR>
   Try the following to find how R interprets <EM>negative</EM> subscripts.
  <R>x = 3:10
x
x[-1]
x[-c(1,3)]</R>
</EXR>

<EXR>
   Does R allow fractional subscripts? Find out using the following lines.
  <R>x = 10:20
x[3.9]</R>
</EXR>

Subscripting allows us to find one or more entries in a vector if we know the position(s) in the vector. There is a different (and very useful) form of subscripting that allows us to extract entries with some given property.

<R>x = c(100,2,200,4)
x[x>50]</R>

The second line extracts all the entries in <CODE>x</CODE> that exceed 50. There are some nifty things that we can achieve using this kind of subscripting. To find the sum of all entries exceeding 50 we can use

<R>sum(x[x>50])</R>

How does this work? If you type

<R>x>50</R>

you will get a vector of <U><CODE>TRUE</CODE></U>s and <U><CODE>FALSE</CODE></U>s. A <U><CODE>TRUE</CODE></U> stands for a case where the entry exceeds 50. When such a <U><CODE>TRUE</CODE></U>-<U><CODE>FALSE</CODE></U> vector is used as the subscript only the entries corresponding to the <U><CODE>TRUE</CODE></U>s are retained:

<R>x[c(T,T,F,T)] #T means TRUE, F means FALSE</R>

Even that is not all. Internally a <U><CODE>TRUE</CODE></U> is basically a 1, while a <U><CODE>FALSE</CODE></U> is a 0. So if you type

<R>sum(x>50)</R>

you will get the number of entries exceeding 50. The number of entries satisfying some given property (like "less than 4") may be found easily like

<R>sum(x<4)</R>

<EXR>
   If
  <R>val = c(1,30,10,24,24,30,10,45)</R>
  then what will be the result of the following?
  <R>sum(val >= 10 & val <= 40)
sum(val > 40 | val < 10) # | means "OR"
sum(val == 30) #we are using == and not =
sum(val != 24)</R>
  Be careful with <CODE>==</CODE>. It is different from <CODE>=</CODE>. The former means comparing for equality, while the latter means assignment of a value to a variable.
</EXR>

<EXR>
   What does
  <R>mean(x>50)</R>
  compute? No, it is not the mean of all the <EM>x</EM>'s exceeding 50.
</EXR>

<EXR>
   Try and interpret the results of the following.
  <R>x = c(100,2,200,4)
sum(x>=4)
mean(x!=2)
x==100
mean(x[x>500]) #Oops!</R>
</EXR>

<HEAD3> Sorting</HEAD3>

<R>x = c(2,3,4,5,3,1)
y = sort(x)
y #sorted
x #unchanged</R>

<EXR>
   Look up the help of the <U><CODE>sort</CODE></U> function to find out how to sort in <EM>decreasing</EM> order.
</EXR>

Sometimes we need to order one vector <EM>according to</EM> another vector.

<R>x = c(2,3,4,5,3,1)
y = c(3,4,1,3,8,9)
ord = order(x)
ord</R>

Notice that <CODE>ord[1]</CODE> is the <EM>position</EM> of the smallest number, <CODE>ord[2]</CODE> is the position of the next smallest number, and so on.

<R>x[ord] #same as sort(x)
y[ord] #y sorted according to x</R>

<HEAD2> Matrices</HEAD2>
R has no direct way to create an arbitrary matrix. You have to first list all the entries of the matrix as a single vector (an <EM>m</EM> by <EM>n</EM> matrix will need a vector of length <EM>mn</EM>) and then fold the vector into a matrix. To create
[ 1  2 ; 3  4 ]
we first list the entries <EM>column by column</EM> to get
1, 3, 2, 4.
To fold it into a matrix:

<R>A = matrix(c(1,3,2,4),nrow=2)
A</R>

The <CODE>nrow=2</CODE> command tells R that the matrix has 2 rows (then R can compute the number of columns by dividing the length of the vector by <CODE>nrow</CODE>.) You could have also typed the following.

<R>A <- matrix(c(1,3,2,4),ncol=2) #<- is same as =</R>

Some people prefer to use '<U><CODE><-</CODE></U>' instead of '<U><CODE>=</CODE></U>' to assign values to a variable. For most purposes they are equivalent, except that the former requires extra typing. Also be careful about the distinction between <CODE>x < -1</CODE> and <CODE>x<-1</CODE>.
Notice that R folds a vector into a matrix <EM>column by column</EM>. Sometimes, however, we may need to fold <EM>row by row</EM> :

<R>A = matrix(c(1,3,2,4),nrow=2,byrow=T)</R>

The <U><CODE>T</CODE></U> is same as <U><CODE>TRUE</CODE></U>.

<EXR>
   Matrix operations in R are more or less straight forward. Try the following.
  <R>A = matrix(c(1,3,2,4),ncol=2)
B = matrix(2:7,nrow=2)
C = matrix(5:2,ncol=2)
dim(B) #dimension
nrow(B)
ncol(B)
A+C
A-C
A%*%C #matrix multiplication
A*C   #entrywise multiplication
A%*%B
t(B)</R>
</EXR>

Subscripting a matrix is done much like subscripting a vector, except that for a matrix we need two subscripts. To see the (1,2)-th entry (<EM>i.e.</EM>, the entry in row 1 and column 2) of A type

<R>A[1,2]</R>

<EXR>
   Try out the following commands to find what they do.
  <R>A[1,]
B[1,c(2,3)]
B[,-1]</R>
</EXR>

<HEAD3> Working with rows and columns</HEAD3>
Consider the following.

<R>A = matrix(c(1,3,2,4),ncol=2)
sin(A)</R>

Here the <U><CODE>sin</CODE></U> function applies <EM>entrywise</EM>. Now suppose that we want to find the sum of each column. So we want to apply the sum function <EM>columnwise</EM>. We achieve this by using the <U><CODE>apply</CODE></U> function like this:

<R>apply(A,2,sum)</R>

The 2 above means <EM>columnwise</EM>. If we need to find the <EM>rowwise</EM> means we can use

<R>apply(A,1,mean)</R>

<HEAD3> Vectors are not matrices</HEAD3>
This is a jolt to Matlab users, and is the cause of many a trouble in R. Sometimes R treats a vector as a (row/column) matrix, sometimes not.

<R>x = 1:3              #a vector
A = matrix(1:9,3,3)  #a matrix
A %*% x #x is treated as a column vector
x %*% A #x is treated as a row vector</R>

Let's check the dimension using the <U><CODE>dim</CODE></U> function:

<R>dim(A)
dim(x)</R>

The <U><CODE>as.matrix</CODE></U> function converts a vector to a <EM>column</EM> matrix.

<R>x1 = as.matrix(x)
dim(x1)</R>

Here is an example to show how the confusion between vectors and matrices may lead to trouble. The <U><CODE>diag</CODE></U> function has two purposes:
<UL>
  <LI>when applied to matrices it extracts the diagonal entries</LI>
  <LI>when applied to vectors, it creates a diagonal matrix.</LI>
</UL>
Try out the following and see the difference.

<R>diag(A)
diag(x)
diag(x1)</R>

<EXR>
   Now try to guess the output of the following.
  <R>x = 1:2
A = matrix(1:4,2,2)
diag(A %*% x)</R>
</EXR>

<HEAD2> Lists</HEAD2>
Vectors and matrices in R are two ways to work with a collection of objects. <B>Lists</B> provide a third method. Unlike a vector or a matrix a list can hold different kinds of objects. Thus, one entry in a list may be a number, while the next is a matrix, while a third is a character string (like "Hello R!"). Lists are useful to store different pieces of information about some common entity. The following list, for example, stores details about a student.

<R>x = list(name="Chang", nationality="Chinese",
         height=5.5, grades=c(95,45,80))</R>

We can now extract the different fields of <CODE>x</CODE> as

<R>names(x)
x$name
x$hei #abbrevs are OK
x$grades
x$g[2]
x$na #oops!</R>

Lists are useful in R because they allow R functions (we shall learn about them soon) to return multiple values. Most statistical functions in R usually return their results in the form of lists. So we must know how to unpack a list using the <U><CODE>$</CODE></U> symbol as above. To see the online help about symbols like <U><CODE>$</CODE></U> type

<R>?"$"</R>

Notice the quotes surrounding the symbol.

<HEAD2> Meta information</HEAD2>
An interesting feature of R is that allows arbitrary <EM>meta</EM>-information to be associated with any variable. These are called <B>attributes</B>. For example, suppose that we have a vector <CODE>x</CODE>

<R>x = 1:10</R>

and we want to associate an attribute <CODE>date</CODE> with it. Then we shall use

<R>attr(x,'date') = "June 6, 2011"</R>

You may find the attributes associated with an object using the <U><CODE>attributes</CODE></U> function:

<R>attributes(x) #Looking up all attributes.
attr(x,'date') #Looking up a specific attribute.</R>

Certain attributes are special and are used internally by R. One such is the <U><CODE>dim</CODE></U> attribute that stores the dimension of an array. A 3 * 4 matrix in R is, for instance, nothing but a vector of length 12, along with an attribute <U><CODE>dim</CODE></U> equal to (3,4).

<HEAD2> Functions</HEAD2>
We can type

<R>sin(1)</R>

to get the value sin(1). Here <U><CODE>sin</CODE></U> is a standard built-in function. R allows us to create new functions of our own. For example, suppose that some computation requires you to find the value of
<EM>f</EM>(<EM>x</EM>) = <EM>x</EM>/(1 - <EM>x</EM>)
repeatedly. Then we can write function to do this as follows.

<R>f = function(x) x/(1-x)</R>

Here is an more elaborate but equivalent form:

<R>f = function(x) {
  x/(1-x)
}</R>

The braces are compulsory for functions with more than one line. By default a function returns the value of the very last line executed. So one does not <EM>have</EM> to mention <U><CODE>return</CODE></U> explicitly. But the following form is also allowed. In R <U><CODE>return</CODE></U> is a function, and so the parentheses after it are compulsory.

<R>f = function(x) {
  return( x/(1-x) )
}</R>

Once <CODE>f</CODE> is defined you may type things like

<R>f(2)
y = 4
f(y)
f(2*y)</R>

Here <CODE>f</CODE> is the name of the function. It can be any name of your choice (as long as it does not conflict with the keywords.

<EM>Anatomy of an R function:</EM> <CODE>f</CODE> (name of the function) <CODE>= function(</CODE> <CODE>x</CODE> (argument) <CODE>)</CODE> <CODE>x/(1-x)</CODE> (body of function)

A couple of points are in order here. First, the choice of the name depends completely on you. Second, the name of the argument is also a matter of personal choice. But you must use the same name also inside the body of the function. It is also possible to write functions of more than one variable.

<EXR>
   Try out the following.
  <R>g = function(x,y) (x+2*y)/3
g(1,2)
g(2,1)</R>
</EXR>

<EXR>
   Write a function with name <CODE>myfun</CODE> that computes <EM>x</EM> + 2<EM>y</EM>/3. Use it to compute 2 + 2 * 3/3.
</EXR>

<EXR>
   Consider the trivial function
  <R>f = function(x,y) x+2*y</R>
  Now try out the following and explain the output.
  <R>f(1:2,2:3)
f(1:4,2:3) #The two input vectors are of different lengths!
f(1:4,1:5) #Oops!</R>
</EXR>

<HEAD3> Peeping inside the body of a function</HEAD3>
Sometimes you may be curious as to how a certain function is implemented. A simple way to peep inside the definition of a function is to type the name of the function (sans any parentheses or arguments) at the command prompt, and hit <KBD>Enter</KBD>. The entire body of the function will be listed on screen. While the output will often be overwhelmingly long (and somewhat cryptic), it is nevertheless a great way to learn new R programming tricks. The function <U><CODE>cov</CODE></U> computes covariances. Type

<R>cov</R>

to get a feel for what goes inside its body!

<HEAD3> Functions returning multiple values</HEAD3>
An R function is allowed to return only a single R object. Sometimes we need functions computing more than one value. Then lists come in handy. Suppose that we want to write a function that finds the length, total and mean of a vector. Since the function is returning three different pieces of information we should use lists.

<R>f = function(x) list(len=length(x),total=sum(x),mean=mean(x))</R>

Now we can use it like this:

<R>dat = 1:10
result = f(dat)
names(result) #a sneak peek into the returned list
result$len
result$tot
result$mean</R>

<HEAD3> Named arguments</HEAD3>
It is not uncommon for an R function to have a large number of parameters. It is difficult to remember the order of the parameters of such functions. Then one can use named arguments. Consider, for example,

<R>f = function(x,y,z) {
  cat("x = ",x," y = ",y," z = ",z,"
")
}</R>

See the difference in the effects of the following two lines.

<R>f(1,2,3)
f(y=1,x=2,z=3)</R>

The name of an argument may be abbreviated as long as there is no ambiguity. Consider the following function.

<R>f = function(maxval, minval, mintol)
  cat("maxval = ",maxval," minval = ",minval," mintol = ",mintol,"
")</R>

The <U><CODE>cat</CODE></U> function is a output function that can print a sequence objects in an unformatted way (unlike <U><CODE>print</CODE></U> that prints a single object in a formatted way). Now try

<R>f(max=10, minv=1, mint = 5)
f(max=10, min=1, mint = 5) #oops!</R>

<HEAD3> Defaults</HEAD3>
Like many other softwares, R tries to be <EM>scalable</EM>. This means that it tries to allow simple things to be done simply and yet keep the provision open for adding complexity for more detailed output. One mechanism to achieve this is by allowing function parameters to have default values. Most sophisticated R functions have a long list of parameters with default values. These parameters remain transparent to a novice user, and yet allow advanced users to fine tune the computation. Here is an example.

<R>f = function(x,y,z=3) {
  cat("x = ",x," y = ",y," z = ",z,"
")
}</R>

Now try

<R>f(1,2,3)
f(1,2)
f(y=5,x=2)
f(x=4) #oops!</R>

<EXR>
   Consider
  <R>g = function(x,y=2,z) {
  cat("x = ",x," y = ",y," z = ",z,"
")
}</R>
  What will the command
  <R>g(1,3)</R>
  produce? How can you call the function with <CODE>x</CODE> and <CODE>z</CODE> equal to 1 and 3, respectively, and using the default value for <CODE>y</CODE>?
</EXR>

A default value can be an expression also as shown next.

<R>f = function(x, y=x+2*z, z) {
  cat("x = ",x," y = ",y," z = ",z,"
")
}</R>

Try

<R>f(1,z=2)</R>

To see it in action.

<HEAD3> Optional arguments</HEAD3>
An R function can call other R functions. A common situation is where a statistical function needs to call the <U><CODE>plot</CODE></U> function to plot something. As may be guessed, the <U><CODE>plot</CODE></U> function has a large number of parameters (with default values for most) to provide fine control over the plot. Now the user of the statistical function may want to play with these plotting parameters. In such a scenario the statistical function provides direct access to the plotting parameters by using <EM>optional parameters</EM>. In order to understand the following example, just remember that the two variants of the <U><CODE>plot</CODE></U> command<SUP>1</SUP>.

<R>plot(x,y) #makes a scatterplot of (xi,yi)'s
plot(x,y,col='red') #same thing, but red in color</R>

Now consider an example with optional parameters (denoted by the ellipsis symbol).

<R>statFun = function(x,y,...) {
  #Do whatever analysis you want, eg, compute
  #the following two new variables, say.
  newX = 2*x
  newY = x+y
  plot(newX,newY,...)
}</R>

Now try the following.

<R>statFun(1:10,3:13)
statFun(1:10,3:13,col='red')</R>

<HEAD3> Object-orientedness</HEAD3>
R has a simple object-oriented structure, that allows the "same" function to behave differently for different <U><CODE>class</CODE></U>es of the <EM>first</EM> argument. One example is the <U><CODE>summary</CODE></U> function.

<R>x = 1:12
summary(x)
y = matrix(x,3,4)
summary(y)</R>

To see the reason behind the difference in behavior let's look at the <U><CODE>class</CODE></U>es of <CODE>x</CODE> and <CODE>y</CODE>.

<R>class(x)
class(y)</R>

By the way, <U><CODE>class</CODE></U> is just an attribute. So the last line could also be written as

<R>attr(y,'class')</R>

Now, the <U><CODE>summary</CODE></U> function is just a wrapper. Behind the screen there are two<SUP>2</SUP> functions called <CODE>summary.matrix</CODE> and <CODE>summary.default</CODE>. For an object of class <U><CODE>matrix</CODE></U> the function that actually gets invoked is <U><CODE>summary.matrix</CODE></U>. Notice the structure of the name:
name of wrapper . name of class
Now there is no function called <CODE>summary.numeric</CODE>, so the call <CODE>summary(x)</CODE> expands into <CODE>summary.default(x)</CODE>. Throughout this course we shall encounter many different classes, and such "overloaded" functions. So it will help to familiarize ourselves with this mechanism.

Suppose that we want to have a function <CODE>area</CODE> that will compute area of both a rectangle as well as a circle. We shall specify a rectangle in terms of the coordinates of a pair of diagonally opposite corners (<EM>x</EM><SUB>1</SUB>, <EM>y</EM><SUB>1</SUB>), (<EM>x</EM><SUB>2</SUB>, <EM>y</EM><SUB>2</SUB>). A circle will be represented by the center (<EM>x</EM>, <EM>y</EM>) and the radius <EM>r</EM>. First we create the wrapper.

<R>area = function(shape) {
  UseMethod("area")
}</R>

Now let us create two work horse functions.

<R>area.circle = function(shape) pi * shape$r^2
area.rect = function(shape) abs((shape$x1-shape$x2) * (shape$y1-shape$y2))</R>

It is a good idea to create a default function, which in our case does nothing but produce an error message.

<R>area.default = function(shape) stop("Not a known shape")</R>

Now let us put these to use.

<R>x = list(x1=3,y1=5,x2=4,y2=10)
class(x) = "rect"
y = list(x=3,y=5,r=4)
class(y) = "circle"
area(x)
area(y)
area(1:10) #oops!</R>

By the way you can also use the "expanded" form

<R>area.circle(y)
area.rect(x)
area.rect(y) #oops!</R>

Thus the same function name may correspond to multiple definitions, one for each class (plus one default). One may be interested in knowing a list of all the definitions corresponding to the same function name. The function <U><CODE>methods</CODE></U> allows us to query just that!

<R>methods(area)
methods(summary)</R>

Sometimes we want to make the opposite query: How many functions are there for a given class? Again the <U><CODE>methods</CODE></U> function comes to the rescue.

<R>methods(class="matrix")</R>

<HEAD2> Control structures</HEAD2>
R is a powerful programming language, and has the standard control structures like loops and conditional jumps. In this course, we shall make only sparing use of the advanced programming features of R, but here are some simple examples for the interested readers.

<R>for(i in 1:10) {
  if(i < 5) {
    print("Small")
  }
  else {
    print("Large")
  }
}</R>

Incidentally, loops like the above are pretty slow in R, and are often avoided by nifty tricks. The above code for example can be reduced to the more efficient line using the <U><CODE>ifelse</CODE></U> function:

<R>ifelse((1:10)<5, "Small", "Large")</R>

Another nifty trick for avoiding explicit loops is the <U><CODE>sapply</CODE></U> function, which we shall learn to use once we later. It applies a function to the elements of a vector:

<R>f = function(x) print("Hello")
x = sapply(1:5, f)</R>

We can even abbreviate to

<R>x = sapply(1:5, function(x) print("Hello"))</R>

Here we see an example of an <EM>anonymous function</EM>. We shall learn more about these tricks as and when we shall use them.

<HEAD2> Packages</HEAD2>
The R software may be considered as made of two parts. The core and the extra packages. The core is what you install when you install R<SUP>3</SUP>. The extra packages (and there are many, the count increasing by the day) may be added as and when needed. This package mechanism gives R its true power.
A package is nothing but a collection of R functions and data sets, along with some documentation, neatly arranged in a standardized format. Any one can create a package and make it available to fellow users over the internet. Indeed, there is a h..u..g..e web repository of R packages called the <B>The Comprehensive R Archive Network (CRAN)</B> at <CODE>http://cran.r-project.org/</CODE>
As we shall be spending a large amount to time working with downloaded packages, let us familiarize ourselves with the usage. There are four steps to use a package:
<OL>
  <LI>find the name of the package (Google is a great help here!)</LI>
  <LI>download it (typically as a <CODE>.tar.gz</CODE> file)</LI>
  <LI>install it</LI>
  <LI>load it into an R session.</LI>
</OL>
The first three steps are to be done only once. The last step needs to be done for each R session using that package. Once you learn the name of a package (say <CODE>zyp</CODE>) with some functionality you want, you type the following at the R prompt.

<R>install.packages('zyp') #Quotes (single/double) are must!</R>

Assuming that you have an active internet connection, this will prompt you to choose a mirror (the CRAN is spread over mirror sites all throughout the globe). Once you choose a mirror, the download will start, and the package will get installed automatically. If the package requires some other package not already installed in your system then those will also be downloaded and installed. In order to load the installed package you use the <U><CODE>library</CODE></U> function.

<R>library(zyp) #You may or may not use quotes.</R>

If you use <CODE>install.packages</CODE> for a package that is
already installed, it gets downloaded and installed again causing
unnecessary clutter. One way to check if a package is already
installed is
<R>if(!requireNamespace("the package name"))
   install.packages("the package name")</R>
<HEAD2> Troubleshooting</HEAD2>
Any software is prone to bugs, and a software like R that relies on textual input from the user (as opposed to point-n-click), typos can wreak havoc. Unfortunately, the default error mechanism of R is rather crude and produces cryptic error messages. Let's see an example

<R>f = function(day,tempInC) {
  tempInF = 32+1.8*tempInC
  plot(day,tempInF)
}</R>

Consider using it as

<R>f(1:10,1:11) #oops!</R>

R complains:

<R>Error in xy.coords(x, y, xlabel, ylabel, log) :
  'x' and 'y' lengths differ</R>

You'll get a rather cryptic error message involving names that you have possibly never heard of! Fortunately R has a smarter debugging facility that we show next.

<R>options(error=quote(dump.frames("testdump"))) #preparing to trap bugs

#code to be debugged
f(1:10,1:11) #oops!

options(error=NULL) #close the trap
debugger(testdump) #inspect</R>

<HEAD2> The working directory/folder of R</HEAD2>
During its course of action R has to often handle files (e.g., reading data/commands, writing output). In any operating system files are stored hierarchically in directories/folders. R treats one of these folders as its working directory. You can see it by the command

<R>getwd() #get working directory</R>

By default R will read files from this folder, and files created by R will reside in this folder. We can of course change the default folder using the <U><CODE>setwd</CODE></U> function:

<R>#You may use '/' in any operating system
setwd("c:/whatever/path/you/want")
#'' only for Windows
setwd("c:\whatever\path\you\want")</R>

It is also possible to use relative paths like

<R>setwd("..") #parent directory</R>

In a Windows machine the default folder may be selected via the File menu as well. When you run R in a Penn State lab machine, the initial default directory is somewhere that you do not have write access to. So you will need the following command:

<R>setwd('v:/Desktop')</R>

<HEAD2> File handling</HEAD2>
There are two aspects to file handling in R: writing and reading. The highest level output function is <U><CODE>print</CODE></U>. It prints any R output in a formatted way on the screen. We can redirect the output to a file using the <U><CODE>sink</CODE></U> command.

<R>x = matrix(1:12,3,4) # Some R object
sink('myfile.txt') # redirecting the output
summary(x) #Nothing is printed on screen
sink() #redirecting output back to screen</R>

If we want finer control on what we want to print then we can use the low level function <U><CODE>cat</CODE></U>:

<R>y = 20
cat("The answer is",y,"
",file="myfile.txt")
cat("This is a second line
",file="myfile.txt",append=T)</R>

If we want to dump the value of an R object in a human readable way then the <U><CODE>write</CODE></U> function comes handy.

<R>x = matrix(1:12,3,4)
write(x,ncol=4,file='myfile.txt')</R>

<EXR>
   What is difference between the following two lines? Read the online help to find out.
  <R>write(x)
write(x,file='')</R>
</EXR>

But if our sole aim is to dump the value of an R object to be read back in a future session then the simplest way is to use the <U><CODE>save</CODE></U> and <U><CODE>load</CODE></U> functions.

<R>save(x,file='abc')</R>

Now let's delete the object <CODE>x</CODE>:

<R>rm(x)
x #Oops!</R>

Now we shall reload it from the file:

<R>load('abc')
x #It's back!</R>

R allows reading data in many different formats. We shall discuss them in the next tutorial.

<HEAD2> Different ways of running R</HEAD2>

<HEAD3> Script files</HEAD3>
So far we are using R <EM>interactively</EM> where we type commands at the prompt and the R executes a line before we type the next line. But sometimes we may want to submit many lines of commands to R at a single go. Then we need to use <B>scripts</B>. Use script files to save frequently used command sequences. Script files are also useful for replaying an analysis at a later date. A script file in R is a text file containing R commands (much as you would type them at the prompt). As an example, open a text editor (<EM>e.g.</EM>, notepad in Windows, or gedit in Linux). Avoid fancy editors like MSWord. Create a file called, say, <CODE>test.r</CODE> containing the following lines.

<R>x = seq(0,10,0.1)
y = sin(x)
plot(x,y,ty="l")</R>

Save the file in some folder (say <CODE>abc</CODE>). In order to make R execute this script type

<R>source("abc/test.r") #We are specifying the entire path.
                         #So no need to care about default
                         #folder.</R>

In this as well as other examples involving files, you must use the actual path on <EM>your</EM> system for things to work. The examples give the paths that work in my machine. If your script has any mistake in it then R will produce error messages at this point. Otherwise, it will execute your script. The variables <CODE>x</CODE> and <CODE>y</CODE> created inside the command file are available for use from the prompt now. For example, you can check the value of <CODE>x</CODE> by simply typing its name at the prompt.

<R>x</R>

Commands inside a script file are executed pretty much like commands typed at the prompt. One important difference is that in order to <U><CODE>print</CODE></U> the value of a variable <CODE>x</CODE> on the screen you have to write

<R>print(x)</R>

Merely writing

<R>x</R>

on a line by itself will not do inside a script file. Printing results of the intermediate steps using <U><CODE>print</CODE></U> from inside a script file is a good way to debug R scripts.

<HEAD2> Running R in batch mode</HEAD2>
Let us first create a script file called <CODE>test.r</CODE> containing the following lines. Keep the file on your desktop.

<R>cat("It works!
") #cat simply prints its arguments without
                  #any embellishment.
x = 1:100
print(x)</R>

Now open a command prompt, navigate to your desktop folder and type

<R>path	o\R -q --slave -f test.r</R>

<UL>
  <LI><CODE>-q</CODE>: Suppresses printing of introductory message and prompts.</LI>
  <LI><CODE>--slave</CODE>: Suppresses echoing of commands.</LI>
  <LI><CODE>-f</CODE>: Asks R to read the input from a file.</LI>
</UL>

<HEAD2> Hints for selected exercises</HEAD2>
<OL start="2">
  <LI>Well, I should have told you already: R is case sensitive!</LI>
  <LI value="3">The value of <CODE>x</CODE> gets doubled.</LI>
  <LI value="4">tan pi/2 is actually undefined. But R cannot store pi/2 exactly. R's representation of pi/2 happens to be a bit less than pi/2. So <CODE>tan(pi/2)</CODE> becomes a very large number.</LI>
  <LI value="5">Natural logarithm.</LI>
  <LI value="8"><CODE>length(x)</CODE> is 3, and <CODE>length(y)</CODE> is 8.</LI>
  <LI value="9">Same as <CODE>2:11</CODE>. So use <CODE>1:(n+1)</CODE> if we want to have <CODE>1:11</CODE>.</LI>
  <LI value="10">They are actually the indices of the first numbers in each line.</LI>
  <LI value="11">We may use <CODE>c(10:20,20:10)/10</CODE> or use the <U><CODE>rev</CODE></U> function <CODE>x=seq(1,2,0.1); c(x,rev(x))</CODE></LI>
  <LI value="12">The position of the <EM>first</EM> occurrence of minimum or maximum.</LI>
  <LI value="13">The corresponding entries are suppressed. They are not deleted from the original vector, by the way!</LI>
  <LI value="14"><CODE>x[3.9]</CODE> is the same as <CODE>x[3]</CODE>. Thus <CODE>x[a]</CODE> is the same as <CODE>x[floor(a)]</CODE>.</LI>
  <LI value="16">The <EM>proportion</EM> of elements greater than 50. To find the mean of all the <EM>x</EM>'s greater than 50, you need <CODE>mean(x[x>50])</CODE>.</LI>
  <LI value="18"><CODE>sort(x,decreasing=T)</CODE></LI>
  <LI value="20"><CODE>B[,-1]</CODE> means <EM>B</EM> without its first column.</LI>
  <LI value="21">R treats <CODE>A %*% x</CODE> as a matrix, and so <U><CODE>diag</CODE></U> extracts its diagonal element, which happens to be 7. If, instead, we wanted to have a 2 * 2 diagonal matrix with diagonal given by the vector <CODE>A %*% x</CODE>, we should use
    <R>diag(as.vector(A %*% x))</R>
  </LI>
  <LI value="23"><CODE>f = function(x,y) x+2*y/3</CODE>. Don't forget the <CODE>*</CODE>!</LI>
  <LI value="24">A function automatically applied entrywise on vectors. Shorter vectors are recycled to match the longer one. Warning is issued if fractional number of recycling is required.</LI>
  <LI value="25">Error, since the value 1 goes to <CODE>x</CODE>, 2 goes to <CODE>y</CODE>, but <CODE>z</CODE> gets no value, and has no default! <CODE>g(x=1,z=3)</CODE> or <CODE>g(1,z=3)</CODE> will both work.</LI>
  <LI value="26"><CODE>write(x)</CODE> writes <CODE>x</CODE> to a file called <CODE>data</CODE> in the default folder. The other line dumps <CODE>x</CODE> on the screen.</LI>
</OL>

<SUP>1</SUP> We shall talk more about plotting later.
<SUP>2</SUP> In fact, many more.
<SUP>3</SUP> Actually, a few standard packages also get installed by default.

<HEAD2>dplyr and native pipe</HEAD2>

<COMMENT>
Local variables:
cust-comp-comm: "dobookpage"
End:
</COMMENT>
</NOTE>@}
