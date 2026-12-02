x = rnorm(1000,mean=1,sd=2)

write.table(x,file='measurements.txt')

mydat = read.table('measurements.txt')[,1]
pdf('image/hist1.pdf')
svg('image/fit1raw.svg')
hist(mydat,prob=T)
curve(dnorm((x-1)/2)/2,add=T)
dev.off()

try.it = function(mean=0,sd=1) {
    hist(x,prob=T)
    curve(dnorm((x-mean)/sd)/sd,add=T)
}
try.it(0,1)
try.it(1,2)
muhat = mean(x)
sigmahat = sd(x)
try.it(muhat,sigmahat)


pdf('image/iris1.pdf')
plot(iris[,-5],col=iris[,5])
dev.off()

library(MASS)
fitdistr(x,"normal")

x = rnorm(1000,mean=1,sd=0.5)
y = rnorm(1000,mean=-2)
toss = sample(2,1000,prob=c(0.6,0.4),rep=T)
table(toss)
mix = ifelse(toss==1, x,y)
cat(mix,sep='\n')
write.table(data.frame(mix,toss),file='complete.txt')

x = rnorm(1000,mean=1,sd=0.5)
y = rnorm(1000,mean=-2)
toss = sample(2,1000,prob=c(0.6,0.4),rep=T)
table(toss)
mix = ifelse(toss==1, x,y)
t1 = 0.6*dnorm(mix,mean=1,sd=0.5)
t2 = 0.4*dnorm(mix,mean=-2)
resp = t1/(t1+t2)

write.table(data.frame(mix,resp),file='soft.txt')

mix = read.table('actual.txt')[,1]

mydat = mix
pdf('image/hist2.pdf')
hist(mydat,prob=T)
dev.off()

hist(mix,prob=T)

try.it2 = function(m1,s1,m2,s2,p) {
    hist(mix,prob=T)
    curve(p*dnorm((x-m1)/s1)/s1 + (1-p)*dnorm((x-m2)/s2)/s2,add=T)
    curve(p*dnorm((x-m1)/s1)/s1,add=T,col='red',lwd=3)
    curve((1-p)*dnorm((x-m2)/s2)/s2,add=T,col='blue',lwd=3)
}

svg('image/mixfit1.svg')
try.it2(1,0.5,-2,1,0.6)
dev.off()

complete = read.table('complete.txt')
mix = complete[,1]
mem = complete[,2]
m1 = mean(mix[mem==1])
m2 = mean(mix[mem==2])
s1 = sd(mix[mem==1])
s2 = sd(mix[mem==2])
c(m1,m2,s1,s2)
p = mean(mem==1)

m1 = 0; m2 = 1; s1 = s2 = 1; p = 0.5

pdf('image/emstep%d.pdf',onefile=F)
for(i in 1:15) {
    print(c(m1,m2,s1,s2,p))
    try.it2(m1,m2,s1,s2,p)
    t1 = p*dnorm(mix,mean=m1,sd=s1)
    t2 = (1-p)*dnorm(mix,mean=m2,sd=s2)
    r = t1/(t1+t2)
    m1 = weighted.mean(mix,r)
    m2 = weighted.mean(mix,1-r)
    s1 = sqrt(weighted.mean((mix-m1)^2,r))
    s2 = sqrt(weighted.mean((mix-m2)^2,1-r))
    p = mean(r)
}
dev.off()

