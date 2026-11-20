data()
women   # this is the data set of women
iris
mtcars

# install.packages('ggplot2')
library(ggplot2)
data()

head(iris)  # default is 6 rows   head(iris , n=10) mean show 10 rows
tail(iris)
str(iris)   #structure (it shows colm name, data type, dimensions)
summary(iris)
dim(iris)

nrow(iris)
ncol(iris)
names(iris)
colnames(iris)

View(iris)

getwd()  # checking your woeking directory
setwd()   # setting yoru working directory es me ap working directory be set kar sakte jab data external se edar lana ho

# for reading csv read.csv()    and for saving csv use   write.csv()

#for reading excel file you have to install readxl package
#for reading json you have to install jsonlite


install.packages('tidyverse')
library(readr)
readr
readr(readr_example('mtcars'))

# install tidyverse  (it have alot of packages like readr etc)