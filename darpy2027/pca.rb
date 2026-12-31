
@{<NOTE>
<TITLE>Project 2: Face recognition by Principal component analysis</TITLE>
<HEAD1>Project 2: Face recognition by Principal component analysis</HEAD1>
Face recognition (or recognition of any class of objects from
images) is a popular application of AI. We are not talking about
recognising <I>whether</I> an image contains faces. Rather we
want to identify a person given a photo of their face. Our
training set will consist of a number of photos of faces of
certain people, and we shall be shown another photo of one of
them, and the system is supposed to recognise the person. 

Modern implementations will use techniques calling for an
enourmous amount of training data and a lot of computing
resource. Here we shall aim for something less ambitious,
requiring only 5 face photos (greylevel) of 10 persons each. This
computation will be over in a matter of seconds in any
laptop. Indeed, the system we are about to describe was the first
face recognition system to be developed.

<HEAD2>The basic idea</HEAD2>
<HEAD3>Directions of scatter</HEAD3>
<COMMENT>
png('image/pca%d.png')
g = function(a,b,theta) {
     deg = theta*pi/180
     cs = cos(theta); sn = sin(theta)
     diag(c(a,b)) %*% matrix(c(cs,sn,-sn,cs),2,2)
}
arr = function(theta,mag=2) {
     deg = theta*pi/180
     cs = cos(theta); sn = sin(theta)
     arrows(-mag*cs,-mag*sn,mag*cs,mag*sn,code=3,col='red')
     arrows(mag*sn,-mag*cs,-mag*sn,mag*cs,code=3,col='blue')
}
x = matrix(rnorm(200),100,2) %*% g(1,3,40)
plot(x,pch=20,asp=1)
plot(x,pch=20,asp=1)
arr(40)
dev.off()
</COMMENT>
<EXM>Consider the scatterplot shown below.
<CIMG web="pca1.png"></CIMG>
Identify the
direction along which the points are scattered the most. Also
identify the direction corresponding to the minimum
scatter.<SOLN/>
<CIMG web="pca2.png">Red for maximum, blue for minimum</CIMG>
</EXM>

<HEAD3>Direction as "aspect"</HEAD3>
The arrows show directions in a space of points. But when we
consider points as individuals, the directions are  more
appropriately considered as "aspects". 

<EXM>Consider the 12 girls shown below.
<CIMG web="girlscat.png"></CIMG>
The scatterplot shows maximum scatter along the vertical
direction. But most people will like to say "The girls differ
most in their hair lengths". 
</EXM>
In this example, the "aspect" happened to be one of the original
variables. But often it is a combination of the different
variables. For example if the variables are marks obtained in
Math, Physics, Statistics and English and Hindi, then a direction
like <M>(0.01, 0.02, 0.04, 0.48, 0.45)</M> may be called
"language skill".

<HEAD2>Computationally</HEAD2>
The human eye is quite adept at detecting the directions of maximum
scatter from a 2D scatterplot (and also to some extent from a 3D
one, if we can rotate it). But for higher dimensions (i.e., when
the number of variables exceeds 3), the human eye just gives up.
Then we use a data analysis technique called the <TERM>principal
component analysis</TERM>.

Simply put, it is a blackbox which takes the data set as its
input, and produces directions in the order of
decreasing  amounts of scatter.

Let's feed a 2D data set into this blackbox, and compare its
output with the what our eye says.

<COMMENT>
png('image/princomp%d.png')
g = function(a,b,theta) {
     deg = theta*pi/180
     cs = cos(theta); sn = sin(theta)
     diag(c(a,b)) %*% matrix(c(cs,sn,-sn,cs),2,2)
}
arr = function(theta,mag=2) {
     deg = theta*pi/180
     cs = cos(theta); sn = sin(theta)
     arrows(-mag*cs,-mag*sn,mag*cs,mag*sn,code=3,col='red')
     arrows(mag*sn,-mag*cs,-mag*sn,mag*cs,code=3,col='blue')
}
set.seed(446361)
x = matrix(rnorm(200),100,2) %*% g(1,3,40)
colnames(x) = c('V1', 'V2')
write.csv(x,file="pca2d.csv",row.names=F)
x[,1] = x[,1]+10
res = prcomp(x)
pca = res$rot
cen = res$cen
pc1 = pca[,1]
pc2 = pca[,2]
plot(x,pch=20,asp=1)
arrows(cen[1],cen[2],cen[1]+2*pc1[1],cen[2]+2*pc1[2],col='red')
arrows(cen[1],cen[2],cen[1]+2*pc2[1],cen[2]+2*pc2[2],col='blue')
points(cen[1],cen[2],cex=3,pch=20)

dev.off()
</COMMENT>
<EXM>Download the data from <FILE>pca2d.csv</FILE> and perform
principal component analysis on it using R.<SOLN/>
<R>
x = read.csv('pca2d.csv')
prcomp(x)
</R>
This produces output:
<ROUT>
Standard deviations (1, .., p=2):
[1] 2.7855368 0.9730446

Rotation (n x k) = (2 x 2):
          PC1        PC2
v1 -0.7403228 -0.6722516
v2  0.6722516 -0.7403228
</ROUT>
The directions are given by the two <CODE>PC</CODE> columns:
<M>(-0.7403228, 0.6722516)</M> and <M>(-0.6722516,
-0.7403228).</M>

If you overlay these as arrows you get the following.
<CIMG web="princomp1.png"></CIMG>
To reconstruct the <M>k</M>-th case use
<R>
cen + (res$x %*% t(pca))[k,]
</R>
</EXM>

<HEAD2>Face recognition</HEAD2>
To understand how principal component analysis can help in face
recognition, let us see how <I>we</I> human being recognise
faces.

<EXM>Consider the following faces.
<CIMG web="famous.png"></CIMG>
We recognise them all, even though these are just cartoon
pictures.
We do this by extracting features, like hair, moustache, beard.
Here is a typical mental picture that helps us recognise these
personalities:
<TABLE>
<TR><TH></TH><TH>Hair</TH><TH>Moustache</TH><TH>Beard</TH><TH>Glasses</TH><TH>No.of eyes</TH></TR>
<TR><TH>Einstein</TH><TD>Shaggy</TD><TD>Thick</TD><TD>None</TD><TD>None</TD><TD>2</TD></TR>
<TR><TH>Rabindranath</TH><TD>Long</TD><TD>Connects to beard</TD><TD>Flowing</TD><TD>None</TD><TD>2</TD></TR>
<TR><TH>Gandhi</TH><TD>Bald</TD><TD>Thick</TD><TD>None</TD><TD>Round</TD><TD>2</TD></TR>
<TR><TH>Kohli</TH><TD>Stylish</TD><TD>Connects to beard</TD><TD>Pointed</TD><TD>None</TD><TD>2</TD></TR>
<TR><TH>Netaji</TH><TD>Bald</TD><TD>None</TD><TD>None</TD><TD>Round</TD><TD>2</TD></TR>
<TR><TH>Shahrukh</TH><TD>Stylish</TD><TD>None</TD><TD>None</TD><TD>None</TD><TD>2</TD></TR>
</TABLE>

Using these features we may express Gandhi as
<Q>Gandhi <M>\approx</M> <RED>No</RED> <BLUE>hair</BLUE>+<RED>Thick</RED>
<BLUE>moustache</BLUE> + <RED>No</RED> <BLUE>beard</BLUE> + <RED>round</RED>
<BLUE>glasses</BLUE>+<M>2</M> <BLUE>eyes</BLUE>. </Q>

Useful features are those that  differ much from person to
person. Number of eyes, for example, is a pretty useless feature
here. Our brain chooses the features based on experience.

Any recognition system works with a set of all possible features,
and picks good features based on their discriminatory power. 
</EXM>

Modern AI can handle an enormous types of possible
features. The
version we are going to construct uses only a single type: linear
combination of the pixel values.
Thus, each of the blue features can be expressed by a vector of
coefficients. The red adjectves will become nunbers (indicating
the strengh with which that particular feature is present in an individual).

And it will judge the
discriminatory power of a feature by the amount of scatter. The
data nalysis tool used for this  purpose is the principal
component analysis.


<COMMENT>
library(rgl)
library(htmlwidgets)

dat = matrix(rnorm(300),100) %*%  diag(c(0.3,1,3))
plot3d(dat)
widget = rglwidget()
saveWidget(widget,file="pca3d.html", selfc=T)
</COMMENT>


<HEAD3>Using R</HEAD3>
We start with a bunch of facial photographs, 5 photos of 10 persons each. 
All the images are 200x180 in size. So they are 36000 dimensional 
vectors. Our aim is to reduce the dimension as much as possible without 
losing our ability to recognise the faces.

We start with loading the images.

<R>
library(jpeg)
#------
loadImages = function() {
  name = c("male.pacole","male.pspliu","male.sjbeck","male.skumar","male.rsanti",
    "female.anpage","female.asamma","female.klclar","female.ekavaz","female.drbost")
#------  
  x = matrix(0,nrow=10*5,ncol=200*180)
#------
  k = 0
  
  for(i in 1:10) {
    for(j in 1:5) {
      k = k + 1
      #The first argument below should be the location of the face folder.
      filename = paste("/home/asu/na/s/othernotes/isi/isijrfmult/grayfaces/",name[i],".",j,".jpg",sep="")
      x[k,] = as.vector(readJPEG(filename))
    }
  }
#------
  return(x)
}
#---------------
</R>
Let us load the image data:
<R>
x = loadImages()
dim(x)
</R>
Next, we perform PCA.
<R>
res = prcomp(x)
names(res)
meanFace = res$center
pc = res$rot
cf = res$x
scatter = res$sdev
barplot(scatter)
</R>
Each principal component is again a 200*180 dimensional vector, and hence may
be considered as an image. It might be instructive to take a look at these.
The following function helps you to just that.
<R>
showVec = function(v) {
  bareplot(1:2,ty='n',asp=1,cex.main=3)
  y = abs(v)
  minY = min(y); maxY = max(y)
  y = (y-minY)/(maxY-minY)
  dim(y) = c(200,180)
  rasterImage(as.raster(y),1,1,2,2)
}
</R>
<CIMG web="features1.png"></CIMG>
<CIMG web="features20.png"></CIMG>
Let's use it:
<R>
showVec(x[20,])
showVec(meanFace)
</R>
The next function reconstucts the faces from the principal components.
It starts with the "mean face" and then gradually adds the details.
You'll need to hit "enter" to step through the process.
<R>
for(k in 1:10) {
  showVec(meanFace + (cf[20,1:k] %*% t(pc[,1:k])))
  title(k)
  readline()
}
</R>

<COMMENT>
showParts = function(whicFace) {
  fname = paste('image/features',whicFace,'.png',sep='')
  png(fname, width=1200, height=200)
  opar = par(mfrow=c(1,12),mar=c(0,0.1,0.3,0.1))
  showVec(x[whicFace,])
  bareplot(1:2,ty='n')
  text(1.5,1.5,"is",cex=5)
  for(i in 1:10) { 
    showVec(pc[,i])
    title(main=sprintf("%.2f",cf[whicFace,i]),line=-2,cex.main=2)
  }

  par(opar)
  dev.off()
}

showParts(1)
showParts(20)
</COMMENT>
<COMMENT>
Local variables:
  cust-comp-comm: "dobookpage"
End:
</COMMENT>
</NOTE>@}
